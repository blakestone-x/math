module

public import FPTExponentialUnimodality
public import FPTExpMoments
public import Mathlib.MeasureTheory.Group.Convolution
public import Mathlib.MeasureTheory.Group.LIntegral
public import Mathlib.MeasureTheory.Measure.WithDensity
public import Mathlib.MeasureTheory.Measure.Lebesgue.Basic

@[expose] public section

open MeasureTheory Set ProbabilityTheory
open scoped ENNReal

namespace FPT

noncomputable def ennConvDensity (f g : ℝ → ℝ≥0∞) (z : ℝ) : ℝ≥0∞ :=
  ∫⁻ x, f x * g (z-x)

theorem ennConvDensity_measurable (f g : ℝ → ℝ≥0∞)
    (hf : Measurable f) (hg : Measurable g) : Measurable (ennConvDensity f g) := by
  unfold ennConvDensity
  apply Measurable.lintegral_prod_right
  exact (hf.comp measurable_snd).mul (hg.comp (measurable_fst.sub measurable_snd))

/-- Exact additive convolution measure density on the real line.
Proved by actual nonnegative Fubini and translation invariance. -/
theorem conv_withDensity_real (f g : ℝ → ℝ≥0∞) (hf : Measurable f) (hg : Measurable g)
    [SFinite (volume.withDensity g)] :
    (volume.withDensity f).conv (volume.withDensity g) =
      volume.withDensity (ennConvDensity f g) := by
  refine Measure.ext_of_lintegral _ ?_ 
  intro h hh
  rw [Measure.lintegral_conv hh]
  have hm : Measurable (fun x : ℝ => ∫⁻ y, h (x+y) ∂volume.withDensity g) := by
    apply Measurable.lintegral_prod_right
    exact hh.comp (measurable_fst.add measurable_snd)
  rw [lintegral_withDensity_eq_lintegral_mul volume hf hm,
    lintegral_withDensity_eq_lintegral_mul volume (ennConvDensity_measurable f g hf hg) hh]
  simp only [Pi.mul_apply]
  have hinner (x : ℝ) :
      (∫⁻ y, h (x+y) ∂volume.withDensity g) = ∫⁻ z, g (z-x)*h z := by
    have hhx : Measurable (fun y : ℝ => h (x+y)) := hh.comp (measurable_const.add measurable_id)
    rw [lintegral_withDensity_eq_lintegral_mul volume hg hhx]
    let H : ℝ → ℝ≥0∞ := fun z => g (z-x)*h z
    have ht := lintegral_add_left_eq_self (μ := (volume : Measure ℝ)) H x
    simpa only [H, add_sub_cancel_left, Pi.mul_apply] using ht
  calc
    _ = ∫⁻ x, ∫⁻ z, f x * g (z-x) * h z := by
      apply lintegral_congr
      intro x
      have hgx : Measurable (fun z : ℝ => g (z-x)*h z) :=
        (hg.comp (measurable_id.sub measurable_const)).mul hh
      rw [hinner x, ← lintegral_const_mul _ hgx]
      exact lintegral_congr fun z => (mul_assoc _ _ _).symm
    _ = ∫⁻ z, ∫⁻ x, f x * g (z-x) * h z := by
      apply lintegral_lintegral_swap
      exact (((hf.comp measurable_fst).mul (hg.comp (measurable_snd.sub measurable_fst))).mul
        (hh.comp measurable_snd)).aemeasurable
    _ = _ := by
      apply lintegral_congr
      intro z
      unfold ennConvDensity
      have hgz : Measurable (fun x : ℝ => f x*g (z-x)) :=
        hf.mul (hg.comp (measurable_const.sub measurable_id))
      rw [lintegral_mul_const _ hgz]

theorem expSmooth_nonnegative (r : ℝ) (hr : 0 < r) (f : ℝ → ℝ) (hfn : ∀ x, 0 ≤ f x)
    (z : ℝ) : 0 ≤ expSmooth r f z := by
  unfold expSmooth
  exact mul_nonneg (mul_nonneg hr.le (Real.exp_nonneg _))
    (integral_nonneg (fun x => mul_nonneg (Real.exp_nonneg _) (hfn x)))

/-- Exact real and ENNReal convolution density identification for the positive
exponential kernel and the weighted cumulative integral already checked. -/
theorem expSmooth_ennConvDensity (r : ℝ) (hr : 0 < r) (f : ℝ → ℝ)
    (hf : Integrable f volume) (hfm : Measurable f) (hfn : ∀ x, 0 ≤ f x) (z : ℝ) :
    ENNReal.ofReal (expSmooth r f z) =
      ennConvDensity (fun x => ENNReal.ofReal (f x)) (exponentialPDF r) z := by
  let F : ℝ → ℝ := fun t => r * Real.exp (-r*z) *
    (Iic z).indicator (fun x => Real.exp (r*x)*f x) t
  have hI := expWeight_integrable_Iic r hr f hf hfm hfn z
  have hFi : Integrable F volume := (hI.integrable_indicator measurableSet_Iic).const_mul _
  have hFn : ∀ t, 0 ≤ F t := by
    intro t
    unfold F
    have h : 0 ≤ (Iic z).indicator (fun x => Real.exp (r*x)*f x) t := by
      by_cases ht : t ∈ Iic z
      · rw [indicator_of_mem ht]; exact mul_nonneg (Real.exp_nonneg _) (hfn t)
      · rw [indicator_of_notMem ht]
    exact mul_nonneg (mul_nonneg hr.le (Real.exp_nonneg _)) h
  have hEq : expSmooth r f z = ∫ t, F t := by
    unfold F expSmooth
    rw [integral_const_mul, integral_indicator measurableSet_Iic]
  rw [hEq, ofReal_integral_eq_lintegral_ofReal hFi (ae_of_all _ hFn)]
  unfold ennConvDensity
  apply lintegral_congr
  intro t
  unfold F
  by_cases ht : t ≤ z
  · rw [indicator_of_mem (show t ∈ Iic z from ht), exponentialPDF_of_nonneg (sub_nonneg.mpr ht)]
    rw [← ENNReal.ofReal_mul (hfn t)]
    congr 1
    have he : Real.exp (-r*z)*Real.exp (r*t) = Real.exp (-(r*(z-t))) := by
      rw [← Real.exp_add]
      congr 1
      ring
    calc
      _ = r * (Real.exp (-r*z)*Real.exp (r*t))*f t := by ring
      _ = _ := by rw [he]; ring
  · rw [indicator_of_notMem (show t ∉ Iic z from ht),
      exponentialPDF_of_neg (sub_neg.mpr (lt_of_not_ge ht)), mul_zero, mul_zero, ENNReal.ofReal_zero]

theorem expSmooth_measurable (r : ℝ) (hr : 0 < r) (f : ℝ → ℝ)
    (hf : Integrable f volume) (hfm : Measurable f) (hfn : ∀ x, 0 ≤ f x) :
    Measurable (expSmooth r f) := by
  have hmeas : Measurable (ennConvDensity (fun x => ENNReal.ofReal (f x)) (exponentialPDF r)) :=
    ennConvDensity_measurable _ _ hfm.ennreal_ofReal (measurable_exponentialPDFReal r).ennreal_ofReal
  have heq : (fun x => (ennConvDensity (fun x => ENNReal.ofReal (f x)) (exponentialPDF r) x).toReal) =
      expSmooth r f := by
    ext x
    rw [← expSmooth_ennConvDensity r hr f hf hfm hfn x,
      ENNReal.toReal_ofReal (expSmooth_nonnegative r hr f hfn x)]
  rw [← heq]
  exact hmeas.ennreal_toReal

/-- Actual measure convolution with an independent positive exponential has the
explicit density expSmooth. -/
theorem expSmooth_conv_measure (r : ℝ) (hr : 0 < r) (f : ℝ → ℝ)
    (hf : Integrable f volume) (hfm : Measurable f) (hfn : ∀ x, 0 ≤ f x) :
    (volume.withDensity (fun x => ENNReal.ofReal (f x))).conv (expMeasure r) =
      volume.withDensity (fun x => ENNReal.ofReal (expSmooth r f x)) := by
  letI : IsProbabilityMeasure (expMeasure r) := isProbabilityMeasure_expMeasure hr
  change (volume.withDensity (fun x => ENNReal.ofReal (f x))).conv
    (volume.withDensity (exponentialPDF r)) = _
  letI : SFinite (volume.withDensity (exponentialPDF r)) := inferInstanceAs (SFinite (expMeasure r))
  have hPDF : Measurable (exponentialPDF r) := (measurable_exponentialPDFReal r).ennreal_ofReal
  rw [conv_withDensity_real _ _ hfm.ennreal_ofReal hPDF]
  congr 1
  funext x
  exact (expSmooth_ennConvDensity r hr f hf hfm hfn x).symm

/-- Integrability is preserved, allowing the density and quasiconcavity
theorems to iterate on any finite independent family. -/
theorem expSmooth_integrable (r : ℝ) (hr : 0 < r) (f : ℝ → ℝ)
    (hf : Integrable f volume) (hfm : Measurable f) (hfn : ∀ x, 0 ≤ f x)
    [IsProbabilityMeasure (volume.withDensity (fun x => ENNReal.ofReal (f x)))] :
    Integrable (expSmooth r f) volume := by
  refine ⟨(expSmooth_measurable r hr f hf hfm hfn).aestronglyMeasurable, ?_⟩
  rw [hasFiniteIntegral_iff_norm]
  have he : (fun x => ENNReal.ofReal ‖expSmooth r f x‖) =
      (fun x => ENNReal.ofReal (expSmooth r f x)) := by
    ext x
    rw [Real.norm_eq_abs, abs_of_nonneg (expSmooth_nonnegative r hr f hfn x)]
  rw [he, ← setLIntegral_univ,
    ← withDensity_apply _ MeasurableSet.univ,
    ← expSmooth_conv_measure r hr f hf hfm hfn]
  letI : IsProbabilityMeasure (expMeasure r) := isProbabilityMeasure_expMeasure hr
  exact IsFiniteMeasure.measure_univ_lt_top

#print axioms FPT.conv_withDensity_real
#print axioms FPT.expSmooth_ennConvDensity
#print axioms FPT.expSmooth_conv_measure
#print axioms FPT.expSmooth_integrable
end FPT
