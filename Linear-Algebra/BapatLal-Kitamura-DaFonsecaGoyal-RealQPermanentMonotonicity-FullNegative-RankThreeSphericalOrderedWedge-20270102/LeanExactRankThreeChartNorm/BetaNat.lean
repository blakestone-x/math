import Mathlib.Analysis.SpecialFunctions.Gamma.Beta
import Mathlib.Tactic
open scoped BigOperators
open MeasureTheory
namespace BapatSphere
theorem beta_nat (a b : ℕ) :
  (∫ x : ℝ in 0..1, (x : ℂ)^a*(1-(x : ℂ))^b) =
    (a.factorial : ℂ)*(b.factorial : ℂ)/((a+b+1).factorial : ℂ) := by
  have h := Complex.Gamma_mul_Gamma_eq_betaIntegral (s:=(a:ℂ)+1) (t:=(b:ℂ)+1) (by simp; positivity) (by simp; positivity)
  rw [Complex.Gamma_nat_eq_factorial,Complex.Gamma_nat_eq_factorial] at h
  have he : (a:ℂ)+1+((b:ℂ)+1)=((a+b+1:ℕ):ℂ)+1 := by push_cast; ring
  rw [he,Complex.Gamma_nat_eq_factorial] at h
  unfold Complex.betaIntegral at h
  simp only [add_sub_cancel_right,Complex.cpow_natCast] at h
  have hn : ((a+b+1).factorial : ℂ)≠0 := by exact_mod_cast Nat.factorial_ne_zero _
  apply (eq_div_iff hn).2
  linear_combination -h
end BapatSphere

#print axioms BapatSphere.beta_nat
