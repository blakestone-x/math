import Dickson.Small
namespace Dickson
set_option linter.unusedSectionVars false
variable {F E : Type*} [Field F] [Fintype F] [Field E] [Fintype E]

noncomputable def exactPeriod (p : ℕ) (a k : F) : ℕ := by
  classical
  exact if Fintype.card F=3 ∧ a=1 ∧ k=2 then 6 else
    if Fintype.card F=5 ∧ a=1 ∧ k=2 then 30 else regularPeriod p a k

theorem global_map (f : F ≃+* E) (a k : F) (t : ℕ) :
    GlobalPeriod a k t ↔ GlobalPeriod (f a) (f k) t := by
  letI : Algebra F E := f.toRingHom.toAlgebra
  constructor
  · intro h x
    obtain ⟨y,rfl⟩ := f.surjective x
    exact (map_period f.toRingHom a k y t).mp (h y)
  · intro h x
    exact (map_period f.toRingHom a k x t).mpr (h (f x))

theorem square_map (f : F ≃+* E) (a : F) :
    (∃ x : E,x*x=f a) ↔ (∃ x : F,x*x=a) := by
  constructor
  · rintro ⟨x,hx⟩
    obtain ⟨y,rfl⟩ := f.surjective x
    exact ⟨y,f.injective (by rw [map_mul,hx])⟩
  · rintro ⟨x,hx⟩
    exact ⟨f x,by rw [←map_mul,hx]⟩

theorem exactPeriod_map (f : F ≃+* E) (p : ℕ) (a k : F) :
    exactPeriod p (f a) (f k)=exactPeriod p a k := by
  classical
  have hc : Fintype.card E=Fintype.card F := (Fintype.card_congr f.toEquiv).symm
  have ha : f a=1 ↔ a=1 := by rw [←f.map_one,f.injective.eq_iff]
  have hk : f k=2 ↔ k=2 := by rw [←map_ofNat f 2,f.injective.eq_iff]
  have h0 : f k≠0 ↔ k≠0 := by simp only [←f.map_zero,f.injective.ne_iff]
  unfold exactPeriod regularPeriod pi
  simp only [hc,ha,hk,h0,square_map]

local instance : Fact (Nat.Prime 5) := ⟨by decide⟩

theorem square2 : ∀ a : ZMod 2,∃ x : ZMod 2,x*x=a := by decide
theorem square3 : ∀ a : ZMod 3,(∃ x : ZMod 3,x*x=a) ↔ a=0 ∨ a=1 := by decide
theorem square5 : ∀ a : ZMod 5,(∃ x : ZMod 5,x*x=a) ↔ a=0 ∨ a=1 ∨ a=4 := by decide

theorem exact_small2 (a k : ZMod 2) (_ha : a≠0) : exactPeriod 2 a k=small2 a k := by
  classical
  simp [exactPeriod,regularPeriod,pi,small2,ZMod.card,square2]

theorem exact_small3 (a k : ZMod 3) (ha : a≠0) : exactPeriod 3 a k=small3 a k := by
  classical
  simp only [exactPeriod,regularPeriod,pi,small3,ZMod.card,square3,ha,false_or]
  norm_num
  by_cases h : a=1 <;> by_cases h2 : k=2 <;> by_cases h0 : k=0 <;> simp [h,h2,h0]

theorem exact_small5 (a k : ZMod 5) (ha : a≠0) : exactPeriod 5 a k=small5 a k := by
  classical
  simp only [exactPeriod,regularPeriod,pi,small5,ZMod.card,square5,ha,false_or]
  norm_num
  by_cases h : a=1 <;> by_cases h4 : a=4 <;> by_cases h2 : k=2 <;> by_cases h0 : k=0 <;> simp [h,h4,h2,h0]

theorem source_exact_period (p : ℕ) [Fact p.Prime] [CharP F p] (a k : F) (ha : a≠0) (t : ℕ) :
    GlobalPeriod a k t ↔ exactPeriod p a k∣t := by
  classical
  let q := Fintype.card F
  have hq : 1<q := Fintype.one_lt_card
  have hp : Nat.Prime p := Fact.out
  have hd : p∣q := card_char_dvd (F := F) p
  by_cases hl : 6≤q
  · rw [source_global_large_exact p a k ha t (Or.inl hl)]
    unfold exactPeriod
    change regularPeriod p a k∣t ↔ (if q=3 ∧ a=1 ∧ k=2 then 6 else if q=5 ∧ a=1 ∧ k=2 then 30 else regularPeriod p a k)∣t
    simp [show q≠3 by omega,show q≠5 by omega]
  · have hcases : q=2 ∨ q=3 ∨ q=4 ∨ q=5 := by omega
    rcases hcases with h|h|h|h
    · have hp2 : p=2 := ((Nat.dvd_prime Nat.prime_two).mp (h ▸ hd)).resolve_left hp.ne_one
      subst p
      let f := ZMod.ringEquivOfPrime F Nat.prime_two h
      have h1 : f (f.symm a)=a := f.apply_symm_apply a
      have h2 : f (f.symm k)=k := f.apply_symm_apply k
      have ha' : f.symm a≠0 := by intro he; apply ha; rw [←h1,he,map_zero]
      rw [←h1,←h2,←global_map f,exactPeriod_map f,exact_small2 _ _ ha']
      exact source_small2 _ _ ha' t
    · have hp3 : p=3 := ((Nat.dvd_prime Nat.prime_three).mp (h ▸ hd)).resolve_left hp.ne_one
      subst p
      let f := ZMod.ringEquivOfPrime F Nat.prime_three h
      have h1 : f (f.symm a)=a := f.apply_symm_apply a
      have h2 : f (f.symm k)=k := f.apply_symm_apply k
      have ha' : f.symm a≠0 := by intro he; apply ha; rw [←h1,he,map_zero]
      rw [←h1,←h2,←global_map f,exactPeriod_map f,exact_small3 _ _ ha']
      exact source_small3 _ _ ha' t
    · have hd' : p∣2*2 := by change p∣4; rwa [h] at hd
      have hp2 : p=2 := ((Nat.dvd_prime Nat.prime_two).mp ((hp.dvd_mul.mp hd').elim id id)).resolve_left hp.ne_one
      rw [source_global_large_exact p a k ha t (Or.inr ⟨by omega,hp2⟩)]
      unfold exactPeriod
      change regularPeriod p a k∣t ↔ (if q=3 ∧ a=1 ∧ k=2 then 6 else if q=5 ∧ a=1 ∧ k=2 then 30 else regularPeriod p a k)∣t
      simp [h]
    · have hp5 : p=5 := ((Nat.dvd_prime (by decide : Nat.Prime 5)).mp (h ▸ hd)).resolve_left hp.ne_one
      subst p
      let f := ZMod.ringEquivOfPrime F (by decide : Nat.Prime 5) h
      have h1 : f (f.symm a)=a := f.apply_symm_apply a
      have h2 : f (f.symm k)=k := f.apply_symm_apply k
      have ha' : f.symm a≠0 := by intro he; apply ha; rw [←h1,he,map_zero]
      rw [←h1,←h2,←global_map f,exactPeriod_map f,exact_small5 _ _ ha']
      exact source_small5 _ _ ha' t

theorem source_exact_period_positive_index (p : ℕ) [Fact p.Prime] [CharP F p]
    (a k : F) (ha : a≠0) (t : ℕ) :
    (∀ x : F,∀ n≥1,D a k x (n+t)=D a k x n) ↔ exactPeriod p a k∣t := by
  rw [←source_exact_period p a k ha t]
  unfold GlobalPeriod
  simp only [period_positive_iff a k _ ha]

theorem exact_period_pos (p : ℕ) [Fact p.Prime] (a k : F) : 0<exactPeriod p a k := by
  classical
  have hq : 1<Fintype.card F := Fintype.one_lt_card
  have hq' : 4≤Fintype.card F^2 := by nlinarith
  have hp : 0<p := (Fact.out : Nat.Prime p).pos
  unfold exactPeriod regularPeriod pi
  have h1 : 0<Fintype.card F^2-1 := by omega
  have h2 : 0<(Fintype.card F^2-1)/2 := Nat.div_pos (by omega) (by omega)
  split <;> (try split) <;> (try split) <;> (try split) <;> first | omega | exact Nat.mul_pos hp h1 | exact Nat.mul_pos hp h2

theorem source_least_period (p : ℕ) [Fact p.Prime] [CharP F p] (a k : F) (ha : a≠0) :
    0<exactPeriod p a k ∧ GlobalPeriod a k (exactPeriod p a k) ∧
      ∀ t,0<t → GlobalPeriod a k t → exactPeriod p a k≤t := by
  refine ⟨exact_period_pos p a k,(source_exact_period p a k ha _).mpr dvd_rfl,?_⟩
  exact fun t ht h => Nat.le_of_dvd ht ((source_exact_period p a k ha t).mp h)

theorem source_wang_counterexample : D (2:ZMod 3) 1 1 1≠D 2 1 1 5 := by decide


#print axioms Dickson.global_map
#print axioms Dickson.square_map
#print axioms Dickson.exactPeriod_map
#print axioms Dickson.square2
#print axioms Dickson.square3
#print axioms Dickson.square5
#print axioms Dickson.exact_small2
#print axioms Dickson.exact_small3
#print axioms Dickson.exact_small5
#print axioms Dickson.source_exact_period
#print axioms Dickson.source_exact_period_positive_index
#print axioms Dickson.exact_period_pos
#print axioms Dickson.source_least_period
#print axioms Dickson.source_wang_counterexample

end Dickson
