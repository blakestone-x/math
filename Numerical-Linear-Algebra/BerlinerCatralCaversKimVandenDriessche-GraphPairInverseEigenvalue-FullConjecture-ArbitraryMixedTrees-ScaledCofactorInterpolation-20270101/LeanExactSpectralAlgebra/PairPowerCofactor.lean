import PairCharpoly
open Matrix
open scoped BigOperators

namespace GraphPair
open PowerSeries
variable {ι : Type*} [Fintype ι] [DecidableEq ι]
theorem cofactor_power_factor (D P C γ h : PowerSeries ℝ) (s : ℕ)
    (hD : 0 < coeff 0 D) (hγ : (X : PowerSeries ℝ)^s ∣ γ)
    (hγ0 : coeff s γ ≠ 0) (hC : C=D*γ^2+P*h) :
    ∃ c : PowerSeries ℝ, C=X^(2*s)*c+P*h ∧ 0 < coeff 0 c := by
  obtain ⟨g,hg⟩ := hγ
  have hg0 : coeff 0 g ≠ 0 := by
    rw [hg] at hγ0
    have hh := coeff_X_pow_mul g s 0
    simp only [zero_add] at hh
    rwa [hh] at hγ0
  refine ⟨D*g^2,?_,?_⟩
  · rw [hC,hg,mul_pow,← pow_mul]
    rw [Nat.mul_comm s 2]
    ring
  · simp only [coeff_zero_eq_constantCoeff_apply, map_mul, map_pow] at hD hg0 ⊢
    exact mul_pos hD (sq_pos_of_ne_zero hg0)
end GraphPair

#print axioms GraphPair.cofactor_power_factor
