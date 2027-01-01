import Main
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
noncomputable section
namespace Orthoscheme
open Real Complex
theorem cos_re (z : ℂ) : (Complex.cos z).re = Real.cos z.re * Real.cosh z.im := by
  rw [Complex.cos_eq]
  simp [← Complex.ofReal_cos, ← Complex.ofReal_sin, ← Complex.ofReal_cosh, ← Complex.ofReal_sinh]
theorem cos_im (z : ℂ) : (Complex.cos z).im = -Real.sin z.re * Real.sinh z.im := by
  rw [Complex.cos_eq]
  simp [← Complex.ofReal_cos, ← Complex.ofReal_sin, ← Complex.ofReal_cosh, ← Complex.ofReal_sinh,neg_mul]
theorem sin_re (z : ℂ) : (Complex.sin z).re = Real.sin z.re * Real.cosh z.im := by
  rw [Complex.sin_eq]
  simp [← Complex.ofReal_cos, ← Complex.ofReal_sin, ← Complex.ofReal_cosh, ← Complex.ofReal_sinh]
theorem sin_im (z : ℂ) : (Complex.sin z).im = Real.cos z.re * Real.sinh z.im := by
  rw [Complex.sin_eq]
  simp [← Complex.ofReal_cos, ← Complex.ofReal_sin, ← Complex.ofReal_cosh, ← Complex.ofReal_sinh]
theorem positive_cosine_critical {t s : ℝ} {U V D : ℂ}
    (hv : 0 < D.im) (ht : 0 ≤ t) (hts : t < s) (hs : 1 < s)
    (hU : U.im = -(t*D.im)) (hV : V.im = -(s*D.im))
    (hcos : 2 * Complex.cos D = Complex.cos U - Complex.cos V)
    (hsin : 2 * Complex.sin D = (s:ℂ)*Complex.sin V - (t:ℂ)*Complex.sin U) : False := by
  have hr1 := congrArg Complex.re hcos
  have hi1 := congrArg Complex.im hcos
  have hr2 := congrArg Complex.re hsin
  have hi2 := congrArg Complex.im hsin
  simp only [Complex.mul_re,Complex.mul_im,Complex.ofReal_re,
    Complex.ofReal_im,Complex.sub_re,Complex.sub_im,zero_mul,add_zero,sub_zero,
    cos_re,cos_im,sin_re,sin_im,hU,hV,Real.cosh_neg,Real.sinh_neg] at hr1 hi1 hr2 hi2
  norm_num at hr1 hi1 hr2 hi2
  have ha : Real.cos U.re ^2 + (-Real.sin U.re)^2 = 1 := by nlinarith [Real.sin_sq_add_cos_sq U.re]
  have hb : (-Real.cos V.re)^2 + Real.sin V.re ^2 = 1 := by nlinarith [Real.sin_sq_add_cos_sq V.re]
  have hxy : (2*Real.cos D.re)^2+(2*Real.sin D.re)^2=4 := by nlinarith [Real.sin_sq_add_cos_sq D.re]
  have hcosh := (Real.cosh_pos D.im).ne'
  have hsinh := (Real.sinh_pos_iff.mpr hv).ne'
  apply no_scalar_critical hv ht hts hs ha hb hxy
  · simp only [F,phi,Bool.false_eq_true,if_false]
    field_simp
    simp only [mul_comm D.im s]
    linarith
  · simp only [F,phi,if_true]
    field_simp
    simp only [mul_comm D.im s]
    linarith
  · simp only [G,phi,psi,Bool.not_false,Bool.false_eq_true,if_true,if_false]
    field_simp
    simp only [mul_comm D.im s]
    nlinarith [congrArg (fun x : ℝ => x*Real.sinh D.im) hr1,
      congrArg (fun x : ℝ => x*Real.cosh D.im) hi2]
  · simp only [G,phi,psi,Bool.not_true,Bool.false_eq_true,if_true,if_false]
    field_simp
    simp only [mul_comm D.im s]
    nlinarith [congrArg (fun x : ℝ => x*Real.cosh D.im) hi1,
      congrArg (fun x : ℝ => x*Real.sinh D.im) hr2]
end Orthoscheme

#print axioms Orthoscheme.cos_re
#print axioms Orthoscheme.cos_im
#print axioms Orthoscheme.sin_re
#print axioms Orthoscheme.sin_im
#print axioms Orthoscheme.positive_cosine_critical
