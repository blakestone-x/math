module

public import FPTGaussianBarrier430V3
public import Mathlib.Probability.Distributions.Exponential
public import Mathlib.Probability.Independence.InfinitePi
public import Mathlib.NumberTheory.Harmonic.GammaDeriv
import Mathlib.MeasureTheory.Integral.Bochner.ContinuousLinearMap
import Mathlib.MeasureTheory.Function.L2Space
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FunProp

@[expose] public section

open MeasureTheory Measure ProbabilityTheory Set Filter
open scoped ENNReal Topology

namespace FPTGaussian

set_option maxHeartbeats 500000
set_option synthInstance.maxHeartbeats 100000

lemma exponential_density_identity (r : ℝ) (hr : 0 < r) (n : ℕ) :
    (fun x => (exponentialPDF r x).toReal * x^n) =
      (Ici (0:ℝ)).indicator (fun x => r * (x^n * Real.exp (-(r*x)))) := by
  ext x
  by_cases hx : 0 ≤ x
  · rw [exponentialPDF_of_nonneg hx, ENNReal.toReal_ofReal (mul_nonneg hr.le (Real.exp_nonneg _)),
      indicator_of_mem (show x ∈ Ici (0:ℝ) from hx)]
    ring
  · rw [exponentialPDF_of_neg (lt_of_not_ge hx), ENNReal.toReal_zero, zero_mul,
      indicator_of_notMem (show x ∉ Ici (0:ℝ) from hx)]

/-- Exact nth raw moment of the actual exponential probability law. -/
theorem exponential_raw_moment (r : ℝ) (hr : 0 < r) (n : ℕ) :
    ∫ x, x^n ∂expMeasure r = (n.factorial : ℝ) / r^n := by
  change ∫ x, x^n ∂volume.withDensity (exponentialPDF r) = _
  have hmeas : Measurable (exponentialPDF r) := (measurable_exponentialPDFReal r).ennreal_ofReal
  have hfinite : ∀ᵐ x ∂volume, exponentialPDF r x < ∞ := ae_of_all _ (fun x => ENNReal.ofReal_lt_top)
  rw [integral_withDensity_eq_integral_toReal_smul hmeas hfinite]
  simp only [smul_eq_mul]
  rw [exponential_density_identity r hr n, integral_indicator measurableSet_Ici,
    integral_Ici_eq_integral_Ioi, integral_const_mul]
  have ha : 0 < (n : ℝ)+1 := by positivity
  have he := Real.integral_rpow_mul_exp_neg_mul_Ioi ha hr
  simp only [add_sub_cancel_right, Real.rpow_natCast] at he
  rw [Real.Gamma_nat_eq_factorial] at he
  have hpow : (1/r) ^ ((n:ℝ)+1) = (1/r)^(n+1) := by
    rw [← Nat.cast_one, ← Nat.cast_add, Real.rpow_natCast]
  rw [hpow] at he
  rw [he, pow_succ, one_div, inv_pow]
  field_simp [ne_of_gt hr]

/-- All nonnegative integer powers are genuinely Bochner integrable under the
actual rate-r exponential distribution. -/
theorem exponential_pow_integrable (r : ℝ) (hr : 0 < r) (n : ℕ) :
    Integrable (fun x => x^n) (expMeasure r) := by
  change Integrable (fun x => x^n) (volume.withDensity (exponentialPDF r))
  have hmeas : Measurable (exponentialPDF r) := (measurable_exponentialPDFReal r).ennreal_ofReal
  have hfinite : ∀ᵐ x ∂volume, exponentialPDF r x < ∞ := ae_of_all _ (fun x => ENNReal.ofReal_lt_top)
  rw [integrable_withDensity_iff_integrable_smul' hmeas hfinite]
  simp only [smul_eq_mul]
  rw [exponential_density_identity r hr n, integrable_indicator_iff measurableSet_Ici,
    integrableOn_Ici_iff_integrableOn_Ioi]
  have ha : 0 < (n : ℝ)+1 := by positivity
  have hG := Real.GammaIntegral_convergent ha
  rw [add_sub_cancel_right] at hG
  simp only [Real.rpow_natCast] at hG
  have hcomp : IntegrableOn (fun x : ℝ => Real.exp (-(r*x)) * (r*x)^n) (Ioi 0) := by
    apply (integrableOn_Ioi_comp_mul_left_iff (fun x : ℝ => Real.exp (-x) * x^n) 0 hr).mpr
    simpa using hG
  have hscale := hcomp.const_mul (r / r^n)
  change Integrable (fun x => r * (x^n * Real.exp (-(r*x)))) (volume.restrict (Ioi 0))
  refine hscale.congr ?_
  filter_upwards [] with x
  rw [mul_pow]
  field_simp [ne_of_gt hr]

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
        indicator_of_notMem (show x∉Ici (0:ℝ) from hp)]
  rw [hEq,integrable_indicator_iff measurableSet_Ici,integrableOn_Ici_iff_integrableOn_Ioi]
  exact log_sq_exp_integrableOn

theorem unit_exp_log_integrable : Integrable Real.log (expMeasure 1) := by
  letI : IsProbabilityMeasure (expMeasure 1) := isProbabilityMeasure_expMeasure zero_lt_one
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
        indicator_of_notMem (show x∉Ici (0:ℝ) from hp)]
  rw [hEq,integral_indicator measurableSet_Ici,integral_Ici_eq_integral_Ioi]
  exact euler_gamma_log_integral


/-- Actual mean of the exponential barrier's single-coordinate cost. -/
theorem unit_exp_barrier_cost_mean :
    ∫ x : ℝ,x-1-Real.log x ∂expMeasure 1 = Real.eulerMascheroniConstant := by
  letI : IsProbabilityMeasure (expMeasure 1) := isProbabilityMeasure_expMeasure zero_lt_one
  have hX : Integrable (id : ℝ→ℝ) (expMeasure 1) := by
    simpa using exponential_pow_integrable 1 zero_lt_one 1
  have hμ : ∫ x : ℝ,x ∂expMeasure 1 = 1 := by
    simpa using exponential_raw_moment 1 zero_lt_one 1
  have h1 : Integrable (fun x : ℝ=>x-1) (expMeasure 1) := hX.sub (integrable_const 1)
  calc
    _ = (∫ x : ℝ,x-1 ∂expMeasure 1) - (∫ x : ℝ,Real.log x ∂expMeasure 1) :=
      integral_sub h1 unit_exp_log_integrable
    _ = _ := by
      have hX' : Integrable (fun x : ℝ=>x) (expMeasure 1) := hX
      rw [integral_sub hX' (integrable_const 1),hμ,unit_exp_log_mean]
      simp

noncomputable def unitExpCostVariance : ℝ :=
  variance (fun x : ℝ=>x-1-Real.log x) (expMeasure 1)

/-- CLT for the actual iid unit exponential normalized-simplex barrier,
centered at Euler's constant per coordinate. The variance is expressed as
the actual one-coordinate variance (its elementary π²/6−1 evaluation
is not part of this draft). -/
theorem iid_unit_exp_barrier_clt
    {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P]
    (X : ℕ→Ω→ℝ) (hLaw : ∀ i,HasLaw (X i) (expMeasure 1) P)
    (hI : iIndepFun X P) :
    TendstoInDistribution (fun n : ℕ=>fun ω=> (Real.sqrt (n:ℝ))⁻¹*
      (barrierX X n ω-(n:ℝ)*Real.eulerMascheroniConstant))
      atTop (id : ℝ→ℝ) (fun _=>P) (gaussianReal 0 unitExpCostVariance.toNNReal) := by
  have hId : IdentDistrib (X 0) (id : ℝ→ℝ) P (expMeasure 1) := (hLaw 0).identDistrib .id
  have hLpId : MemLp (id : ℝ→ℝ) 2 (expMeasure 1) :=
    (memLp_two_iff_integrable_sq (by fun_prop)).mpr (by simpa using exponential_pow_integrable 1 zero_lt_one 2)
  have hLp : MemLp (X 0) 2 P := hId.memLp_iff.mpr hLpId
  have hlogId : MemLp Real.log 2 (expMeasure 1) :=
    (memLp_two_iff_integrable_sq Real.measurable_log.aestronglyMeasurable).mpr unit_exp_log_sq_integrable
  have hlog : MemLp (fun ω=>Real.log (X 0 ω)) 2 P :=
    (hId.comp Real.measurable_log).memLp_iff.mpr hlogId
  have hμ : ∫ ω,X 0 ω ∂P=1 := by
    rw [(hLaw 0).integral_eq]
    simpa using exponential_raw_moment 1 zero_lt_one 1
  have hIdent (i : ℕ) : IdentDistrib (X i) (X 0) P P := (hLaw i).identDistrib (hLaw 0)
  have hCM : Measurable (fun z : ℝ=>z-1-Real.log z) := by fun_prop
  have hCost : IdentDistrib (costX X 0) (fun z : ℝ=>z-1-Real.log z) P (expMeasure 1) := hId.comp hCM
  have hCostMean := hCost.integral_eq.trans unit_exp_barrier_cost_mean
  have hCostVar : variance (costX X 0) P=unitExpCostVariance := hCost.variance_eq
  simpa only [hCostMean,hCostVar] using iid_log_barrier_clt P X hLp hlog hμ hI hIdent

noncomputable def unitExpSequenceLaw : Measure (ℕ→ℝ) :=
  infinitePi (fun _ : ℕ=>expMeasure 1)

instance : IsProbabilityMeasure (unitExpSequenceLaw) := by
  letI : IsProbabilityMeasure (expMeasure 1) := isProbabilityMeasure_expMeasure zero_lt_one
  unfold unitExpSequenceLaw
  infer_instance

/-- Product-space version, rather than assumed existence of iid coordinates. -/
theorem actual_unit_exp_sequence_barrier_clt :
    TendstoInDistribution
      (fun n : ℕ=>fun ω : ℕ→ℝ=>(Real.sqrt (n:ℝ))⁻¹*
        (barrierX (fun i z=>z i) n ω-(n:ℝ)*Real.eulerMascheroniConstant))
      atTop (id : ℝ→ℝ) (fun _=>unitExpSequenceLaw) (gaussianReal 0 unitExpCostVariance.toNNReal) := by
  letI : IsProbabilityMeasure (expMeasure 1) := isProbabilityMeasure_expMeasure zero_lt_one
  apply iid_unit_exp_barrier_clt
  · intro i
    exact (measurePreserving_eval_infinitePi (fun _ : ℕ=>expMeasure 1) i).hasLaw
  · exact iIndepFun_infinitePi (P:=fun _ : ℕ=>expMeasure 1) (X:=fun _ : ℕ=>(id : ℝ→ℝ)) (fun _=>measurable_id)

#print axioms unit_exp_barrier_cost_mean
#print axioms iid_unit_exp_barrier_clt
#print axioms actual_unit_exp_sequence_barrier_clt
end FPTGaussian
