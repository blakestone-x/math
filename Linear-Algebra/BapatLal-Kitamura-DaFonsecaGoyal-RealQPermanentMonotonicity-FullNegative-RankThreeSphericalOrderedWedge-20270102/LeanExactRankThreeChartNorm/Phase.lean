import Mathlib.Analysis.Fourier.AddCircle
import Mathlib.Tactic
open scoped BigOperators
open MeasureTheory AddCircle
namespace BapatSphere
local instance : Fact (0 < (1:ℝ)) := ⟨by norm_num⟩
theorem fourier_integral (n : ℤ) :
    (∫ θ : AddCircle (1:ℝ),fourier n θ ∂haarAddCircle)=if n=0 then 1 else 0 := by
  by_cases h : n=0
  · subst n
    simp
  · rw [if_neg h]
    exact integral_eq_zero_of_add_right_eq_neg (μ := haarAddCircle) (fourier_add_half_inv_index h (by norm_num))
theorem fourier_pow (n : ℕ) (θ : AddCircle (1:ℝ)) : fourier 1 θ ^ n=fourier (n:ℤ) θ := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [pow_succ,ih,←fourier_add]
    push_cast
    rfl
theorem phase_pair (a b : ℕ) (θ : AddCircle (1:ℝ)) :
    fourier 1 θ ^ a * star (fourier 1 θ ^ b)=fourier ((a:ℤ)-(b:ℤ)) θ := by
  rw [fourier_pow,fourier_pow]
  change fourier (a:ℤ) θ * (starRingEnd ℂ) (fourier (b:ℤ) θ)=_
  rw [←fourier_neg,←fourier_add,sub_eq_add_neg]
theorem phase_pair_integral (a b : ℕ) :
    (∫ θ : AddCircle (1:ℝ),fourier 1 θ ^ a * star (fourier 1 θ ^ b) ∂haarAddCircle)=
      if a=b then 1 else 0 := by
  simp_rw [phase_pair,fourier_integral,sub_eq_zero]
  norm_cast
end BapatSphere

#print axioms BapatSphere.fourier_integral
#print axioms BapatSphere.fourier_pow
#print axioms BapatSphere.phase_pair
#print axioms BapatSphere.phase_pair_integral
