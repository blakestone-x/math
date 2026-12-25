import FPTExpMoments
import FPTSignedDensity
import Mathlib.NumberTheory.Harmonic.GammaDeriv
import Mathlib.Analysis.SpecialFunctions.Pow.Real

open MeasureTheory ProbabilityTheory Set Filter
open scoped ENNReal Topology

namespace FPT

set_option maxHeartbeats 500000
set_option synthInstance.maxHeartbeats 100000

/-- A genuine elementary domination of log² by two integrable Mellin powers. -/
theorem log_sq_gamma_domination (x : ℝ) (hx : 0<x) :
    (Real.log x)^2≤16*x^(-1/2:ℝ)+x^2 := by
  by_cases hsmall : x≤1
  · have hxlog := Real.log_nonpos hx.le hsmall
    have hu : 0<x^(-1/4:ℝ) := Real.rpow_pos_of_pos hx _
    have hlog := Real.log_le_sub_one_of_pos hu
    rw [Real.log_rpow hx] at hlog
    have hbound : |Real.log x|≤4*x^(-1/4:ℝ) := by
      rw [abs_of_nonpos hxlog]
      linarith
    have hsq : (Real.log x)^2≤(4*x^(-1/4:ℝ))^2 := by
      simpa only [sq_abs] using (sq_le_sq₀ (abs_nonneg (Real.log x)) (by positivity : 0≤4*x^(-1/4:ℝ))).mpr hbound
    have he : (4*x^(-1/4:ℝ))^2=16*x^(-1/2:ℝ) := by
      rw [mul_pow,←Real.rpow_mul_natCast hx.le]
      norm_num
    rw [he] at hsq
    linarith [sq_nonneg x]
  · have hge : 1≤x := le_of_lt (lt_of_not_ge hsmall)
    have hlog : 0≤Real.log x := Real.log_nonneg hge
    have hbound := Real.log_le_sub_one_of_pos hx
    have hsq : (Real.log x)^2≤x^2 := (sq_le_sq₀ hlog hx.le).mpr (hbound.trans (by linarith))
    exact hsq.trans (le_add_of_nonneg_left (mul_nonneg (by norm_num) (Real.rpow_nonneg hx.le _)))

theorem log_sq_exp_integrableOn : IntegrableOn (fun x : ℝ=>Real.exp (-x)*(Real.log x)^2) (Ioi 0) := by
  have h1 : IntegrableOn (fun x : ℝ=>Real.exp (-x)*x^(-1/2:ℝ)) (Ioi 0) := by
    simpa only [show (1/2:ℝ)-1= -1/2 by norm_num] using
      (Real.GammaIntegral_convergent (s:=1/2) (by norm_num))
  have h2 : IntegrableOn (fun x : ℝ=>Real.exp (-x)*x^2) (Ioi 0) := by
    simpa only [show (3:ℝ)-1=((2:ℕ):ℝ) by norm_num,Real.rpow_natCast] using
      (Real.GammaIntegral_convergent (s:=3) (by norm_num))
  have hdom : IntegrableOn (fun x : ℝ=>16*(Real.exp (-x)*x^(-1/2:ℝ))+Real.exp (-x)*x^2) (Ioi 0) :=
    (h1.const_mul 16).add h2
  apply Integrable.mono' hdom
  · exact ((Real.continuous_exp.comp continuous_neg).measurable.mul (Real.measurable_log.pow_const 2)).aestronglyMeasurable
  · filter_upwards [ae_restrict_mem measurableSet_Ioi] with x hx
    have hx' : 0<x:=hx
    rw [Real.norm_eq_abs,abs_of_nonneg (by positivity)]
    change Real.exp (-x)*(Real.log x)^2 ≤ 16*(Real.exp (-x)*x^(-1/2:ℝ))+Real.exp (-x)*x^2
    calc
      _≤Real.exp (-x)*(16*x^(-1/2:ℝ)+x^2) := mul_le_mul_of_nonneg_left (log_sq_gamma_domination x hx') (Real.exp_nonneg _)
      _=_ := by ring

/-- Actual log² is integrable under the unit exponential law. -/
theorem unit_exp_log_sq_integrable : Integrable (fun x : ℝ=>(Real.log x)^2) (expMeasure 1) := by
  change Integrable (fun x : ℝ=>(Real.log x)^2) (volume.withDensity (exponentialPDF 1))
  have hPDF : Measurable (exponentialPDF 1) := (measurable_exponentialPDFReal 1).ennreal_ofReal
  have hfinite : ∀ᵐ x ∂volume, exponentialPDF 1 x<∞ := ae_of_all _ (fun _=>ENNReal.ofReal_lt_top)
  rw [integrable_withDensity_iff_integrable_smul' hPDF hfinite]
  simp only [smul_eq_mul]
  have hEq : (fun x : ℝ=>(exponentialPDF 1 x).toReal*(Real.log x)^2)=
      (Ici (0:ℝ)).indicator (fun x=>Real.exp (-x)*(Real.log x)^2) := by
    funext x
    by_cases hp : 0≤x
    · rw [exponentialPDF_of_nonneg hp,ENNReal.toReal_ofReal (by positivity),
        indicator_of_mem (show x∈Ici (0:ℝ) from hp)]
      simp only [one_mul]
    · rw [exponentialPDF_of_neg (lt_of_not_ge hp),ENNReal.toReal_zero,zero_mul,
        indicator_of_not_mem (show x∉Ici (0:ℝ) from hp)]
  rw [hEq,integrable_indicator_iff measurableSet_Ici,integrableOn_Ici_iff_integrableOn_Ioi]
  exact log_sq_exp_integrableOn

theorem unit_exp_log_integrable : Integrable Real.log (expMeasure 1) := by
  letI : IsProbabilityMeasure (expMeasure 1) := isProbabilityMeasureExponential zero_lt_one
  have h := (integrable_const (1:ℝ)).add unit_exp_log_sq_integrable
  apply h.mono' Real.measurable_log.aestronglyMeasurable
  exact ae_of_all _ (fun x=>by
    rw [Real.norm_eq_abs]
    change |Real.log x|≤1+(Real.log x)^2
    nlinarith [sq_nonneg (|Real.log x|-1),sq_abs (Real.log x)])

theorem euler_gamma_log_integral :
    ∫ x : ℝ in Ioi 0,Real.exp (-x)*Real.log x=-Real.eulerMascheroniConstant := by
  have hD := Complex.hasDerivAt_GammaIntegral (s:=1) (by norm_num)
  have he : Complex.GammaIntegral =ᶠ[𝓝 (1:ℂ)] Complex.Gamma := by
    have hmem : {s : ℂ | 0<s.re} ∈ 𝓝 (1:ℂ) :=
      ((isOpen_lt continuous_const Complex.continuous_re).mem_nhds (by norm_num))
    filter_upwards [hmem] with s hs
    exact (Complex.Gamma_eq_integral hs).symm
  have h := hD.congr_of_eventuallyEq he.symm
  have hEq := h.unique Complex.hasDerivAt_Gamma_one
  simp only [sub_self,Complex.cpow_zero,one_mul] at hEq
  have hcast : (∫ x : ℝ in Ioi 0, ((Real.exp (-x)*Real.log x:ℝ):ℂ)) =
      ((∫ x : ℝ in Ioi 0,Real.exp (-x)*Real.log x:ℝ):ℂ) := integral_ofReal
  apply Complex.ofReal_injective
  rw [←hcast]
  simpa only [Complex.ofReal_mul,Complex.ofReal_exp,Complex.ofReal_neg,mul_comm] using hEq

theorem unit_exp_log_mean :
    ∫ x,Real.log x ∂expMeasure 1 = -Real.eulerMascheroniConstant := by
  change ∫ x,Real.log x ∂volume.withDensity (exponentialPDF 1)=_
  have hPDF : Measurable (exponentialPDF 1) := (measurable_exponentialPDFReal 1).ennreal_ofReal
  have hfinite : ∀ᵐ x ∂volume, exponentialPDF 1 x<∞ := ae_of_all _ (fun _=>ENNReal.ofReal_lt_top)
  rw [integral_withDensity_eq_integral_toReal_smul hPDF hfinite]
  simp only [smul_eq_mul]
  have hEq : (fun x : ℝ=>(exponentialPDF 1 x).toReal*Real.log x)=
      (Ici (0:ℝ)).indicator (fun x=>Real.exp (-x)*Real.log x) := by
    funext x
    by_cases hp : 0≤x
    · rw [exponentialPDF_of_nonneg hp,ENNReal.toReal_ofReal (by positivity),
        indicator_of_mem (show x∈Ici (0:ℝ) from hp)]
      simp
    · rw [exponentialPDF_of_neg (lt_of_not_ge hp),ENNReal.toReal_zero,zero_mul,
        indicator_of_not_mem (show x∉Ici (0:ℝ) from hp)]
  rw [hEq,integral_indicator measurableSet_Ici,integral_Ici_eq_integral_Ioi]
  exact euler_gamma_log_integral

#print axioms FPT.unit_exp_log_sq_integrable
#print axioms FPT.unit_exp_log_mean
end FPT
