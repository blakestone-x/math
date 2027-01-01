import AnglesVal
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Arctan
noncomputable section
namespace Orthoscheme
open Complex
theorem angleExp_arctan (t : ℝ) :
    angleExp (Real.arctan t) = (I-(t:ℂ))/(I+(t:ℂ)) := by
  have hI : I+(t:ℂ)≠0 := by
    intro h
    have hh := congrArg Complex.im h
    norm_num at hh
  have hroot : (0:ℝ)<Real.sqrt (1+t^2) := Real.sqrt_pos.mpr (by positivity)
  have hrootC : ((Real.sqrt (1+t^2):ℝ):ℂ) ≠ 0 := by exact_mod_cast hroot.ne'
  have hsquare : (((Real.sqrt (1+t^2):ℝ):ℂ))^2=1+(t:ℂ)^2 := by exact_mod_cast Real.sq_sqrt (show 0≤1+t^2 by positivity)
  rw [angleExp,Complex.exp_mul_I,Complex.cos_two_mul,Complex.sin_two_mul]
  rw [← Complex.ofReal_cos,← Complex.ofReal_sin,Real.cos_arctan,Real.sin_arctan]
  push_cast
  field_simp
  linear_combination (norm := ring_nf) (2*(t:ℂ))*Complex.I_sq - 2*I*hsquare
theorem angleExp_outer_ratio {a b : ℝ} (hb : 0<b) :
    angleExp (Real.arctan (a/b)) = ((b:ℂ)*I-(a:ℂ))/((b:ℂ)*I+(a:ℂ)) := by
  rw [angleExp_arctan]
  push_cast
  have h : ((b:ℂ)*I+(a:ℂ))≠0 := by intro h; have hh := congrArg Complex.im h; simp [Complex.mul_im] at hh; linarith
  have hb' : (b:ℂ)≠0 := by exact_mod_cast hb.ne'
  field_simp
theorem angleExp_arctan_alt (t : ℝ) :
    angleExp (Real.arctan t) = (1+(t:ℂ)*I)/(1-(t:ℂ)*I) := by
  rw [angleExp_arctan]
  have h1 : I+(t:ℂ)≠0 := by
    intro h
    have hh := congrArg Complex.im h
    norm_num at hh
  have h2 : 1-(t:ℂ)*I≠0 := by
    intro h
    have hh := congrArg Complex.re h
    norm_num [Complex.mul_re] at hh
  apply (div_eq_div_iff h1 h2).mpr
  linear_combination (norm := ring_nf) (-2*(t:ℂ))*Complex.I_sq
theorem angleExp_diagonal_ratio {a b c d : ℝ} (ha : 0<a) (hc : 0<c) :
    angleExp (Real.arctan (b*d/(a*c))) =
      ((a:ℂ)*(c:ℂ)+(d:ℂ)*((b:ℂ)*I))/((a:ℂ)*(c:ℂ)-(d:ℂ)*((b:ℂ)*I)) := by
  rw [angleExp_arctan_alt]
  push_cast
  have hac : (a:ℂ)*(c:ℂ)≠0 := mul_ne_zero (by exact_mod_cast ha.ne') (by exact_mod_cast hc.ne')
  rw [div_mul_eq_mul_div]
  have hplus : (1:ℂ)+((b:ℂ)*(d:ℂ)*I)/((a:ℂ)*(c:ℂ)) =
      ((a:ℂ)*(c:ℂ)+(b:ℂ)*(d:ℂ)*I)/((a:ℂ)*(c:ℂ)) := by
    rw [add_div,div_self hac]
  have hminus : (1:ℂ)-((b:ℂ)*(d:ℂ)*I)/((a:ℂ)*(c:ℂ)) =
      ((a:ℂ)*(c:ℂ)-(b:ℂ)*(d:ℂ)*I)/((a:ℂ)*(c:ℂ)) := by
    rw [sub_div,div_self hac]
  rw [hplus,hminus,div_div_div_cancel_right₀ hac]
  congr 2 <;> ring
theorem norm_identities {K : Type*} [Field K] {a c d u : K}
    (hu : u^2 = -(d^2-a^2-c^2)) :
    (u-c)*(-u-c)=d^2-a^2 ∧ (u-a)*(-u-a)=d^2-c^2 ∧
      (a*c+d*u)*(a*c-d*u)=(d^2-a^2)*(d^2-c^2) := by
  constructor
  · linear_combination -hu
  constructor
  · linear_combination -hu
  · linear_combination -d^2*hu
end Orthoscheme

#print axioms Orthoscheme.angleExp_arctan
#print axioms Orthoscheme.angleExp_outer_ratio
#print axioms Orthoscheme.angleExp_arctan_alt
#print axioms Orthoscheme.angleExp_diagonal_ratio
#print axioms Orthoscheme.norm_identities
