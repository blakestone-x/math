import Dickson.Large
namespace Dickson
set_option linter.unusedSectionVars false
variable {F E : Type*} [Field F] [Fintype F] [Field E] [Finite E] [Algebra F E]

theorem square_even_exponent (a : F) (ha : a≠0) (z : Eˣ)
    (hz : ∀ u : Eˣ,∃ n : ℕ,u=z^n)
    (hord : orderOf z=(Fintype.card F-1)*(Fintype.card F+1))
    (b : ℕ) (hrEven : 2∣Fintype.card F-1)
    (hα : Units.mk0 (algebraMap F E a) ((map_ne_zero (algebraMap F E)).mpr ha)=z^((Fintype.card F+1)*b)) :
    (∃ x : F,x*x=a) ↔ 2∣b := by
  let r := Fintype.card F-1
  let s := Fintype.card F+1
  have hq : 1<Fintype.card F := Fintype.one_lt_card
  have hr : 0<r := by dsimp [r]; omega
  have hs : 0<s := by dsimp [s]; omega
  have hg : orderOf (z^s)=r := order_pow_factor z s r hs (by rwa [mul_comm])
  constructor
  · rintro ⟨x,hx⟩
    have hx0 : x≠0 := by intro he; simp [he] at hx; exact ha hx.symm
    let u := Units.mk0 (algebraMap F E x) ((map_ne_zero (algebraMap F E)).mpr hx0)
    obtain ⟨n,hn⟩ := hz u
    have hp : u^r=1 := by
      apply Units.ext
      change (algebraMap F E x)^r=1
      rw [←map_pow,FiniteField.pow_card_sub_one_eq_one x hx0,map_one]
    rw [hn] at hp
    obtain ⟨c,hc⟩ := (source_cyclic_P r s n hr hs hord).mp hp
    have he : u^2=Units.mk0 (algebraMap F E a) ((map_ne_zero (algebraMap F E)).mpr ha) := by
      apply Units.ext
      change (algebraMap F E x)^2=algebraMap F E a
      rw [←map_pow,pow_two,hx]
    rw [hn,hc,hα,pow_mul,pow_mul,←pow_mul] at he
    have hm := pow_eq_pow_iff_modEq.mp he
    rw [hg] at hm
    have hm2 : c*2≡b [MOD 2] := hm.of_dvd hrEven
    have hd : b%2=0 := by
      change c*2%2=b%2 at hm2
      simpa using hm2.symm
    exact Nat.dvd_iff_mod_eq_zero.mpr hd
  · rintro ⟨c,rfl⟩
    let u := (z^s)^c
    have hp : u^r=1 := by
      change ((z^s)^c)^r=1
      rw [←pow_mul,Nat.mul_comm c r,pow_mul,←hg,pow_orderOf_eq_one,one_pow]
    have hfixed : (u:E)^Fintype.card F=(u:E) := by
      have he : r+1=Fintype.card F := by dsimp [r]; omega
      rw [←he,pow_succ,←Units.val_pow_eq_pow_val,hp,Units.val_one,one_mul]
    obtain ⟨x,hx⟩ := (fixed_iff (u:E)).mp hfixed
    refine ⟨x,(algebraMap F E).injective ?_⟩
    rw [map_mul,hx,←Units.val_mul]
    have he : u*u=Units.mk0 (algebraMap F E a) ((map_ne_zero (algebraMap F E)).mpr ha) := by
      change (z^s)^c*(z^s)^c=_
      rw [←pow_add,hα,pow_mul]
      congr 1; omega
    exact congrArg Units.val he

theorem gcd_two (r b : ℕ) :
    Nat.gcd (Nat.gcd r (r+2)) b=if 2∣r ∧ 2∣b then 2 else 1 := by
  rw [Nat.add_comm r 2,Nat.gcd_add_self_right]
  by_cases hr : 2∣r
  · rw [Nat.gcd_eq_right_iff_dvd.mpr hr]
    by_cases hb : 2∣b
    · rw [if_pos ⟨hr,hb⟩,Nat.gcd_eq_left_iff_dvd.mpr hb]
    · rw [if_neg (fun h=>hb h.2)]
      rcases (Nat.dvd_prime Nat.prime_two).mp (Nat.gcd_dvd_left 2 b) with h|h
      · exact h
      · exact False.elim (hb (h ▸ Nat.gcd_dvd_right 2 b))
  · rw [if_neg (fun h=>hr h.1)]
    rcases (Nat.dvd_prime Nat.prime_two).mp (Nat.gcd_dvd_right r 2) with h|h
    · rw [h,Nat.gcd_one_left]
    · exact False.elim (hr (h ▸ Nat.gcd_dvd_left r 2))

noncomputable def pi (a : F) : ℕ := by
  classical
  exact if 2∣Fintype.card F-1 ∧ (∃ x : F,x*x=a) then (Fintype.card F^2-1)/2 else Fintype.card F^2-1

theorem source_large_pi [DecidableEq E] (a k : F) (ha : a≠0) (t : ℕ)
    (z : Eˣ) (hz : ∀ u : Eˣ,∃ n : ℕ,u=z^n)
    (hord : orderOf z=(Fintype.card F-1)*(Fintype.card F+1))
    (hsize : 2*(if (2:E)=0 then 1 else 2)<Fintype.card F-1) :
    (∀ u : E,RootPossible a u → RootActive (algebraMap F E a) (algebraMap F E k) u → u^t=1) ↔ pi a∣t := by
  obtain ⟨b,hb,hα⟩ := generator_alpha a ha z hz hord
  rw [source_large_root_period a k ha t z hz hord hsize b hb hα]
  let q := Fintype.card F
  have hq : 1<q := Fintype.one_lt_card
  have he : q+1=q-1+2 := by omega
  have hm : (q-1)*(q+1)=q^2-1 := by
    have h1 : q=(q-1)+1 := by omega
    conv_rhs => rw [h1]
    rw [he]
    have h2 : ((q-1)+1)^2=(q-1)*(q-1+2)+1 := by ring
    rw [h2,Nat.add_sub_cancel]
  change ((q-1)*(q+1)/Nat.gcd (Nat.gcd (q-1) (q+1)) b)∣t ↔ _
  rw [hm,he,gcd_two]
  unfold pi
  by_cases h : 2∣q-1
  · have hs := square_even_exponent a ha z hz hord b h hα
    by_cases h2 : 2∣b
    · rw [if_pos ⟨h,h2⟩,if_pos ⟨h,hs.mpr h2⟩]
    · rw [if_neg (fun hh=>h2 hh.2),if_neg (fun hh=>h2 (hs.mp hh.2)),Nat.div_one]
  · rw [if_neg (fun hh=>h hh.1),if_neg (fun hh=>h hh.1),Nat.div_one]


#print axioms Dickson.square_even_exponent
#print axioms Dickson.gcd_two
#print axioms Dickson.source_large_pi

end Dickson
