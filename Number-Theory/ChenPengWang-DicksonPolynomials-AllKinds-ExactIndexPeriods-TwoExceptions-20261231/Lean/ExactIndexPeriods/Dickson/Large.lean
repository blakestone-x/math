import Dickson.Cyclic
namespace Dickson
set_option linter.unusedSectionVars false
variable {F E : Type*} [Field F] [Fintype F] [Field E] [Finite E] [Algebra F E]

theorem unit_possible (a : F) (ha : a≠0) (u : Eˣ) :
    RootPossible a (u:E) ↔ u^(Fintype.card F-1)=1 ∨
      u^(Fintype.card F+1)=Units.mk0 (algebraMap F E a) ((map_ne_zero (algebraMap F E)).mpr ha) := by
  have hq : 0<Fintype.card F := Fintype.card_pos
  have h1 : (u:E)^Fintype.card F=(u:E) ↔ u^(Fintype.card F-1)=1 := by
    have he : Fintype.card F-1+1=Fintype.card F := by omega
    constructor
    · intro h
      apply Units.ext
      rw [Units.val_pow_eq_pow_val,Units.val_one]
      apply mul_right_cancel₀ u.ne_zero
      rw [←pow_succ,he,h,one_mul]
    · intro h
      have h' := congrArg Units.val h
      change (u:E)^(Fintype.card F-1)=1 at h'
      rw [←he,pow_succ,h',one_mul]
  have h2 : (u:E)^(Fintype.card F+1)=algebraMap F E a ↔
    u^(Fintype.card F+1)=Units.mk0 (algebraMap F E a) ((map_ne_zero (algebraMap F E)).mpr ha) :=
    ⟨fun h => Units.ext h,fun h => congrArg Units.val h⟩
  simp [RootPossible,u.ne_zero,h1,h2]

theorem generator_alpha (a : F) (ha : a≠0) (z : Eˣ)
    (hz : ∀ u : Eˣ,∃ n : ℕ,u=z^n)
    (hord : orderOf z=(Fintype.card F-1)*(Fintype.card F+1)) :
    ∃ b<Fintype.card F-1,
      Units.mk0 (algebraMap F E a) ((map_ne_zero (algebraMap F E)).mpr ha)=z^((Fintype.card F+1)*b) := by
  let r := Fintype.card F-1
  let s := Fintype.card F+1
  have hq : 1<Fintype.card F := Fintype.one_lt_card
  have hr : 0<r := by dsimp [r]; omega
  have hs : 0<s := by dsimp [s]; omega
  let u := Units.mk0 (algebraMap F E a) ((map_ne_zero (algebraMap F E)).mpr ha)
  obtain ⟨n,hn⟩ := hz u
  have hp : u^r=1 := by
    apply Units.ext
    change (algebraMap F E a)^r=1
    rw [←map_pow,FiniteField.pow_card_sub_one_eq_one a ha,map_one]
  rw [hn] at hp
  obtain ⟨b,hb⟩ := (source_cyclic_P r s n hr hs hord).mp hp
  have horder := order_pow_factor z s r hs (by rwa [mul_comm])
  refine ⟨b%r,Nat.mod_lt _ hr,?_⟩
  change u=z^(s*(b%r))
  rw [hn,hb,pow_mul,pow_mul,←horder,pow_mod_orderOf]

theorem source_large_root_period [DecidableEq E] (a k : F) (ha : a≠0) (t : ℕ)
    (z : Eˣ) (hz : ∀ u : Eˣ,∃ n : ℕ,u=z^n)
    (hord : orderOf z=(Fintype.card F-1)*(Fintype.card F+1))
    (hsize : 2*(if (2:E)=0 then 1 else 2)<Fintype.card F-1)
    (b : ℕ) (hb : b<Fintype.card F-1)
    (hα : Units.mk0 (algebraMap F E a) ((map_ne_zero (algebraMap F E)).mpr ha)=z^((Fintype.card F+1)*b)) :
    (∀ u : E,RootPossible a u → RootActive (algebraMap F E a) (algebraMap F E k) u → u^t=1) ↔
      ((Fintype.card F-1)*(Fintype.card F+1)/Nat.gcd (Nat.gcd (Fintype.card F-1) (Fintype.card F+1)) b)∣t := by
  let r := Fintype.card F-1
  let s := Fintype.card F+1
  have hq : 1<Fintype.card F := Fintype.one_lt_card
  have hr : 0<r := by dsimp [r]; omega
  have hs : 0<s := by dsimp [s]; omega
  have hsize' : 2*(if (2:E)=0 then 1 else 2)<s := by dsimp [s,r] at *; omega
  have hα' : Units.mk0 (algebraMap F E a) ((map_ne_zero (algebraMap F E)).mpr ha)= (z^b)^s := by
    rw [hα,←pow_mul,mul_comm]
  change _ ↔ (r*s/Nat.gcd (Nat.gcd r s) b)∣t
  rw [←source_cyclic_period_value z r s b t hr hs hord]
  constructor
  · intro hp
    have hP : orderOf (z^s)=r := order_pow_factor z s r hs (by rwa [mul_comm])
    have hQ : orderOf (z^r)=s := order_pow_factor z r s hr hord
    have hnr : r-1+1=r := by omega
    have hns : s-1+1=s := by omega
    have hpord := hP.trans hnr.symm
    have hqord := hQ.trans hns.symm
    have hP' := (source_active_coset (algebraMap F E a) (algebraMap F E k) 1 (z^s) hpord (by rw [hnr]; exact hsize) t).mp
    have hQ' := (source_active_coset (algebraMap F E a) (algebraMap F E k) (z^b) (z^r) hqord (by rw [hns]; exact hsize') t).mp
    have hPpow : ∀ i : Fin (r-1+1),RootActive (algebraMap F E a) (algebraMap F E k) (↑(1*(z^s)^i.val : Eˣ)) →
        (1*(z^s)^i.val)^t=1 := by
      intro i hi
      let u : Eˣ := 1*(z^s)^i.val
      have hposs : RootPossible a (u:E) := by
        apply (unit_possible a ha u).mpr
        apply Or.inl
        change (1*(z^s)^i.val)^r=1
        have he : (z^s)^r=1 := hP ▸ pow_orderOf_eq_one (z^s)
        rw [one_mul,←pow_mul,Nat.mul_comm i.val r,pow_mul,he,one_pow]
      exact Units.ext (hp _ hposs hi)
    have hQpow : ∀ i : Fin (s-1+1),RootActive (algebraMap F E a) (algebraMap F E k) (↑((z^b)*(z^r)^i.val : Eˣ)) →
        ((z^b)*(z^r)^i.val)^t=1 := by
      intro i hi
      let u := (z^b)*(z^r)^i.val
      have hposs : RootPossible a (u:E) := by
        apply (unit_possible a ha u).mpr
        apply Or.inr
        rw [hα']
        change ((z^b)*(z^r)^i.val)^s=(z^b)^s
        have he : (z^r)^s=1 := hQ ▸ pow_orderOf_eq_one (z^r)
        have he' : ((z^r)^i.val)^s=1 := by rw [←pow_mul,Nat.mul_comm i.val s,pow_mul,he,one_pow]
        rw [mul_pow,he',mul_one]
      exact Units.ext (hp _ hposs hi)
    exact ⟨(hP' hPpow).2,(hQ' hQpow).2,(hQ' hQpow).1⟩
  · rintro ⟨hp,hq',ha'⟩ u hu _
    let w := Units.mk0 u hu.1
    obtain ⟨n,hn⟩ := hz w
    have hposs := (unit_possible a ha w).mp hu
    rw [hn,hα'] at hposs
    have hw : w^t=1 := by
      rw [hn]
      rcases hposs with h|h
      · exact coset_period_all_P z r s t hr hs hord hp n h
      · exact coset_period_all_Q z r s b t hr hs hord hb hq' ha' n h
    exact congrArg Units.val hw


#print axioms Dickson.unit_possible
#print axioms Dickson.generator_alpha
#print axioms Dickson.source_large_root_period

end Dickson
