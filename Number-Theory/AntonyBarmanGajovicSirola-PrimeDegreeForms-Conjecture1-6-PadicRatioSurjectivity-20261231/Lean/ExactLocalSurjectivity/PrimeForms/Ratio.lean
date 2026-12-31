import PrimeForms.Multiplicity
namespace PrimeForms
open MvPolynomial
set_option linter.unusedSectionVars false
variable {K : Type*} [Field K] [CharZero K] {n q : ℕ}

def Ratio (F : Form K n) (R : Subring K) (z : K) : Prop :=
  ∃ x y : Fin n→K,(∀ i,x i∈R) ∧ (∀ i,y i∈R) ∧ eval y F≠0 ∧ z=eval x F/eval y F

theorem source_ratio_invariant (F : Form K n) (hF : F.IsHomogeneous q) (R : Subring K)
    (hFrac : ∀ z : K,z≠0 → ∃ a b : K,a∈R ∧ b∈R ∧ a≠0 ∧ b≠0 ∧ z=a/b)
    (z r : K) (hz : z≠0) (hr : Ratio F R r) : Ratio F R (z^q*r) := by
  obtain ⟨a,b,ha,hb,ha0,hb0,rfl⟩ := hFrac z hz
  obtain ⟨x,y,hx,hy,hy0,rfl⟩ := hr
  refine ⟨fun i=>a*x i,fun i=>b*y i,fun i=>R.mul_mem ha (hx i),fun i=>R.mul_mem hb (hy i),?_,?_⟩
  · rw [source_homogeneous_scale F hF]
    exact mul_ne_zero (pow_ne_zero _ hb0) hy0
  · rw [source_homogeneous_scale F hF,source_homogeneous_scale F hF,div_pow]
    field_simp

theorem source_coprime_power_decomposition (q m : ℕ) (hqm : m.Coprime q) (z : K) (hz : z≠0) :
    ∃ a b : K,a≠0 ∧ b≠0 ∧ z=a^m*b^q := by
  let A := Nat.gcdA m q
  let B := Nat.gcdB m q
  have hab := Nat.gcd_eq_gcd_ab m q
  rw [hqm.gcd_eq_one,Nat.cast_one] at hab
  refine ⟨z^A,z^B,zpow_ne_zero _ hz,zpow_ne_zero _ hz,?_⟩
  rw [←zpow_natCast,←zpow_natCast,←zpow_mul,←zpow_mul,←zpow_add₀ hz]
  rw [mul_comm A,mul_comm B,←hab,zpow_one]

theorem source_coprime_ratio (F : Form K n) (hF : F.IsHomogeneous q) (R : Subring K)
    (hFrac : ∀ z : K,z≠0 → ∃ a b : K,a∈R ∧ b∈R ∧ a≠0 ∧ b≠0 ∧ z=a/b)
    (m : ℕ) (hqm : m.Coprime q) (hpow : ∀ z : K,z≠0 → Ratio F R (z^m))
    (hzero : Ratio F R 0) : ∀ z : K,Ratio F R z := by
  intro z
  by_cases hz : z=0
  · subst z; exact hzero
  · obtain ⟨a,b,ha,hb,rfl⟩ := source_coprime_power_decomposition q m hqm z hz
    rw [mul_comm]
    exact source_ratio_invariant F hF R hFrac b (a^m) hb (hpow a ha)

theorem prime_coprime (q m : ℕ) (hq : Nat.Prime q) (hm : 0<m) (hlt : m<q) : m.Coprime q := by
  apply Nat.Coprime.symm
  apply hq.coprime_iff_not_dvd.mpr
  intro h; exact (not_lt_of_ge (Nat.le_of_dvd hm h)) hlt

end PrimeForms

#print axioms PrimeForms.source_ratio_invariant
#print axioms PrimeForms.source_coprime_power_decomposition
#print axioms PrimeForms.source_coprime_ratio
#print axioms PrimeForms.prime_coprime
