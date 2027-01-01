import Grid
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
open MeasureTheory
open Set
namespace Nobili
noncomputable section
theorem student_radial_convex {E H : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [NormedAddCommGroup H] [NormedSpace ℝ H] (L : E →ₗ[ℝ] H) :
    ConvexOn ℝ Set.univ (fun y => Real.sqrt (1+‖L y‖^2)) := by
  let A : E → WithLp 2 (ℝ × H) := fun y => WithLp.toLp 2 (1,L y)
  have he : ∀ y, ‖A y‖ = Real.sqrt (1+‖L y‖^2) := by
    intro y
    rw [WithLp.prod_norm_eq_of_L2]
    simp [A]
  refine ⟨convex_univ,?_⟩
  intro x hx y hy a b ha hb hab
  change Real.sqrt (1+‖L (a • x+b • y)‖^2) ≤ a • Real.sqrt (1+‖L x‖^2)+b • Real.sqrt (1+‖L y‖^2)
  rw [←he,←he,←he]
  have hA : A (a • x+b • y)=a • A x+b • A y := by
    apply WithLp.ofLp_injective
    ext
    · change (1:ℝ)=a*1+b*1
      simpa using hab.symm
    · change L (a • x+b • y)=a • L x+b • L y
      simp
  rw [hA]
  exact (norm_add_le _ _).trans (by simp only [norm_smul,Real.norm_eq_abs,abs_of_nonneg ha,abs_of_nonneg hb,smul_eq_mul]; rfl)
def studentDensity {E H : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [NormedAddCommGroup H] [NormedSpace ℝ H] (L : E →ₗ[ℝ] H) (d : ℕ) (a : ℝ) (y : E) : ℝ :=
    a*(1+‖L y‖^2)^(-((d:ℝ)+2)/2)
theorem student_inverse_power {E H : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [NormedAddCommGroup H] [NormedSpace ℝ H] (L : E →ₗ[ℝ] H) (d : ℕ) (a : ℝ) (ha : 0<a) (y : E) :
    (studentDensity L d a y)^(-1/((d:ℝ)+2)) =
      a^(-1/((d:ℝ)+2))*Real.sqrt (1+‖L y‖^2) := by
  unfold studentDensity
  rw [Real.mul_rpow ha.le (by positivity),←Real.rpow_mul (by positivity)]
  have he : (-((d:ℝ)+2)/2)*(-1/((d:ℝ)+2))=(1:ℝ)/2 := by
    field_simp
  rw [he,Real.sqrt_eq_rpow]
theorem student_s_concavity {E H : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [NormedAddCommGroup H] [NormedSpace ℝ H] (L : E →ₗ[ℝ] H) (d : ℕ) (a : ℝ) (ha : 0<a) :
    ConvexOn ℝ Set.univ (fun y => (studentDensity L d a y)^(-1/((d:ℝ)+2))) := by
  have h := (student_radial_convex L).smul (show 0≤a^(-1/((d:ℝ)+2)) by positivity)
  convert h using 1
  funext y
  exact student_inverse_power L d a ha y
theorem BBL_exponent_dimension_independent (d : ℕ) (hd : 0<d) :
    let s : ℝ := -1/((d:ℝ)+2)
    (-1)/(d:ℝ) < s ∧ s < 0 ∧ s/(1+(d:ℝ)*s) = (-1)/2 := by
  dsimp
  have hd' : 0<(d:ℝ) := by exact_mod_cast hd
  have h2 : 0<(d:ℝ)+2 := by positivity
  refine ⟨?_,div_neg_of_neg_of_pos (by norm_num) h2,?_⟩
  · have hd2 : (d:ℝ) < (d:ℝ)+2 := by linarith
    have h := one_div_lt_one_div_of_lt hd' hd2
    simpa only [neg_div] using neg_lt_neg h
  · have hpos : 0 < 1+(d:ℝ)*(-1/((d:ℝ)+2)) := by
      have he : 1+(d:ℝ)*(-1/((d:ℝ)+2))=2/((d:ℝ)+2) := by field_simp; ring
      rw [he]; positivity
    field_simp
    ring
theorem student_mixture_integral (d : ℕ) (q : ℝ) (hq : 0≤q) :
    (∫ t : ℝ in Set.Ioi 0, t^((d:ℝ)/2)*Real.exp (-((1+q)*t))) =
      Real.Gamma ((d:ℝ)/2+1)*(1+q)^(-((d:ℝ)+2)/2) := by
  have ha : 0<(d:ℝ)/2+1 := by positivity
  have hr : 0<1+q := by positivity
  have h := Real.integral_rpow_mul_exp_neg_mul_Ioi ha hr
  have he : ((d:ℝ)/2+1)-1=(d:ℝ)/2 := by ring
  rw [he] at h
  rw [h,one_div,Real.inv_rpow hr.le,←Real.rpow_neg hr.le,mul_comm]
  have hExp : -((d:ℝ)/2+1)= -((d:ℝ)+2)/2 := by ring
  rw [hExp]
end
end Nobili

#print axioms Nobili.student_radial_convex
#print axioms Nobili.studentDensity
#print axioms Nobili.student_inverse_power
#print axioms Nobili.student_s_concavity
#print axioms Nobili.BBL_exponent_dimension_independent
#print axioms Nobili.student_mixture_integral
