import PowerBiasUL
import Mathlib.MeasureTheory.Group.Convolution
import Mathlib.MeasureTheory.Measure.Decomposition.RadonNikodym
import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.Tactic
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals

open MeasureTheory Measure Set Filter
open scoped Topology BigOperators ENNReal
noncomputable section
namespace PowerBiasFixed
open PowerBiasUnique PowerBiasRealization PowerBiasUL
set_option maxHeartbeats 1500000

def expLeft (w : ℝ) (x : ℝ) : ℝ :=
  (Iio (0:ℝ)).indicator (fun y => w * Real.exp (w*y)) x

def shiftedDensityENN (w : ℝ) (ν : Measure ℝ) (y : ℝ) : ℝ≥0∞ :=
  ∫⁻ z, ENNReal.ofReal (expLeft w (y-z)) ∂ν

def shiftedDensity (w : ℝ) (ν : Measure ℝ) (y : ℝ) : ℝ :=
  (shiftedDensityENN w ν y).toReal

theorem expLeft_measurable (w : ℝ) : Measurable (expLeft w) :=
  (measurable_const.mul (Real.continuous_exp.measurable.comp
    (measurable_const.mul measurable_id))).indicator measurableSet_Iio

theorem expLeft_nonneg {w : ℝ} (hw : 0 < w) (x : ℝ) : 0 ≤ expLeft w x := by
  by_cases hx : x ∈ Iio (0:ℝ)
  · rw [expLeft,indicator_of_mem hx]; positivity
  · rw [expLeft,indicator_of_notMem hx]

theorem expLeft_bound {w : ℝ} (hw : 0 < w) (x : ℝ) : expLeft w x ≤ w := by
  by_cases hx : x ∈ Iio (0:ℝ)
  · rw [expLeft,indicator_of_mem hx]
    have he : Real.exp (w*x) ≤ 1 := Real.exp_le_one_iff.mpr (mul_nonpos_of_nonneg_of_nonpos hw.le hx.le)
    nlinarith
  · rw [expLeft,indicator_of_notMem hx]
    exact hw.le

theorem shiftedDensity_measurable (w : ℝ) (ν : Measure ℝ) [SFinite ν] :
    Measurable (shiftedDensity w ν) := by
  have h : Measurable (fun p : ℝ×ℝ => ENNReal.ofReal (expLeft w (p.1-p.2))) :=
    ((expLeft_measurable w).comp (measurable_fst.sub measurable_snd)).ennreal_ofReal
  exact h.lintegral_prod_right.ennreal_toReal

theorem shiftedDensityENN_le {w : ℝ} (hw : 0 < w) (ν : Measure ℝ) [IsProbabilityMeasure ν]
    (y : ℝ) : shiftedDensityENN w ν y ≤ ENNReal.ofReal w := by
  unfold shiftedDensityENN
  calc
    _ ≤ ∫⁻ _z, ENNReal.ofReal w ∂ν := lintegral_mono fun z =>
      ENNReal.ofReal_le_ofReal (expLeft_bound hw (y-z))
    _ = _ := by simp

theorem shiftedDensity_nonneg (w : ℝ) (ν : Measure ℝ) (y : ℝ) :
    0 ≤ shiftedDensity w ν y := ENNReal.toReal_nonneg

theorem shiftedDensity_ofReal {w : ℝ} (hw : 0 < w) (ν : Measure ℝ) [IsProbabilityMeasure ν]
    (y : ℝ) : ENNReal.ofReal (shiftedDensity w ν y) = shiftedDensityENN w ν y :=
  ENNReal.ofReal_toReal (ne_top_of_le_ne_top ENNReal.ofReal_ne_top (shiftedDensityENN_le hw ν y))

/-- One-sided exponential smoothing of an arbitrary law, even a singular one.
Actual convolution has the explicit translated-kernel density. -/
theorem convolution_density {w : ℝ} (hw : 0 < w) (ν : Measure ℝ) [IsProbabilityMeasure ν] :
    densityLaw (expLeft w) ∗ ν = densityLaw (shiftedDensity w ν) := by
  refine Measure.ext_of_lintegral _ fun φ hφ => ?_
  rw [lintegral_conv hφ]
  simp only [densityLaw]
  have hF : Measurable (fun p : ℝ×ℝ => φ (p.1+p.2)) := hφ.comp (measurable_fst.add measurable_snd)
  rw [lintegral_withDensity_eq_lintegral_mul volume (expLeft_measurable w).ennreal_ofReal hF.lintegral_prod_right]
  rw [lintegral_withDensity_eq_lintegral_mul volume (shiftedDensity_measurable w ν).ennreal_ofReal hφ]
  simp only [Pi.mul_apply,shiftedDensity_ofReal hw]
  have hm : Measurable (fun p : ℝ×ℝ => ENNReal.ofReal (expLeft w p.1) * φ (p.1+p.2)) :=
    ((expLeft_measurable w).comp measurable_fst).ennreal_ofReal.mul
      (hφ.comp (measurable_fst.add measurable_snd))
  calc
    _ = ∫⁻ x, ∫⁻ z, ENNReal.ofReal (expLeft w x) * φ (x+z) ∂ν := by
      apply lintegral_congr fun x => ?_
      exact (lintegral_const_mul (μ := ν) _ (show Measurable (fun z : ℝ => φ (x+z)) from
        hφ.comp (measurable_const.add measurable_id))).symm
    _ = ∫⁻ z, (∫⁻ x, ENNReal.ofReal (expLeft w x) * φ (x+z) ∂volume) ∂ν := by
      exact lintegral_lintegral_swap hm.aemeasurable
    _ = ∫⁻ z, (∫⁻ y, ENNReal.ofReal (expLeft w (y-z)) * φ y ∂volume) ∂ν := by
      apply lintegral_congr fun z => ?_
      have hh := lintegral_add_right_eq_self
        (μ := volume) (fun y : ℝ => ENNReal.ofReal (expLeft w (y-z)) * φ y) z
      simpa only [add_sub_cancel_right] using hh
    _ = ∫⁻ y, ∫⁻ z, ENNReal.ofReal (expLeft w (y-z)) * φ y ∂ν := by
      have hh : Measurable (fun p : ℝ×ℝ => ENNReal.ofReal (expLeft w (p.2-p.1))*φ p.2) :=
        ((expLeft_measurable w).comp (measurable_snd.sub measurable_fst)).ennreal_ofReal.mul
          (hφ.comp measurable_snd)
      exact lintegral_lintegral_swap hh.aemeasurable
    _ = _ := by
      apply lintegral_congr fun y => ?_
      unfold shiftedDensityENN
      exact lintegral_mul_const _ (show Measurable (fun z : ℝ => ENNReal.ofReal (expLeft w (y-z))) from
        ((expLeft_measurable w).comp (measurable_const.sub measurable_id)).ennreal_ofReal)

theorem expLeft_integrable {w : ℝ} (hw : 0 < w) : Integrable (expLeft w) := by
  apply (integrable_indicator_iff measurableSet_Iio).2
  exact ((integrableOn_exp_mul_Iic hw (0:ℝ)).mono_set Iio_subset_Iic_self).const_mul w

theorem expLeft_total {w : ℝ} (hw : 0 < w) : ∫ x, expLeft w x = 1 := by
  unfold expLeft
  rw [integral_indicator measurableSet_Iio,integral_const_mul,← integral_Iic_eq_integral_Iio,
    integral_exp_mul_Iic hw]
  simp [hw.ne']

theorem expLeft_probability {w : ℝ} (hw : 0 < w) :
    IsProbabilityMeasure (densityLaw (expLeft w)) :=
  densityLaw_probability (expLeft_integrable hw) (expLeft_nonneg hw) (expLeft_total hw)

theorem shiftedDensity_eq_integral {w : ℝ} (hw : 0 < w) (ν : Measure ℝ)
    (y : ℝ) :
    shiftedDensity w ν y = ∫ z, expLeft w (y-z) ∂ν := by
  symm
  exact integral_eq_lintegral_of_nonneg_ae (Filter.Eventually.of_forall fun z => expLeft_nonneg hw (y-z))
    (((expLeft_measurable w).comp (measurable_const.sub measurable_id)).aestronglyMeasurable)

theorem shiftedDensity_normalized {w : ℝ} (hw : 0 < w) (ν : Measure ℝ)
    [IsProbabilityMeasure ν] :
    Integrable (shiftedDensity w ν) ∧ ∫ y, shiftedDensity w ν y = 1 := by
  letI := expLeft_probability hw
  have hprob : IsProbabilityMeasure (densityLaw (shiftedDensity w ν)) := by
    rw [← convolution_density hw ν]
    infer_instance
  have hmass : densityLaw (shiftedDensity w ν) univ = 1 := hprob.measure_univ
  unfold densityLaw at hmass
  rw [withDensity_apply _ MeasurableSet.univ,Measure.restrict_univ] at hmass
  have hi : Integrable (shiftedDensity w ν) := by
    refine ⟨(shiftedDensity_measurable _ _).aestronglyMeasurable,?_⟩
    rw [hasFiniteIntegral_iff_ofReal (Filter.Eventually.of_forall (shiftedDensity_nonneg w ν)),hmass]
    exact ENNReal.one_lt_top
  refine ⟨hi,?_⟩
  rw [integral_eq_lintegral_of_nonneg_ae (Filter.Eventually.of_forall (shiftedDensity_nonneg w ν))
    (shiftedDensity_measurable _ _).aestronglyMeasurable,hmass]
  simp

def tailSupport (ν : Measure ℝ) : Set ℝ := {y | 0 < ν (Ioi y)}

theorem shiftedDensity_pos_iff {w : ℝ} (hw : 0 < w) (ν : Measure ℝ) [IsProbabilityMeasure ν]
    (y : ℝ) : 0 < shiftedDensity w ν y ↔ y ∈ tailSupport ν := by
  rw [shiftedDensity_eq_integral hw]
  have hi : Integrable (fun z => expLeft w (y-z)) ν := by
    apply Integrable.mono' (integrable_const w)
    · exact ((expLeft_measurable w).comp (measurable_const.sub measurable_id)).aestronglyMeasurable
    · exact Filter.Eventually.of_forall fun z => by
        rw [Real.norm_eq_abs,abs_of_nonneg (expLeft_nonneg hw _)]
        exact expLeft_bound hw _
  rw [integral_pos_iff_support_of_nonneg (fun z => expLeft_nonneg hw _) hi]
  have hset : Function.support (fun z => expLeft w (y-z)) = Ioi y := by
    ext z
    change expLeft w (y-z) ≠ 0 ↔ y < z
    by_cases hz : y < z
    · have hmem : y-z ∈ Iio (0:ℝ) := sub_neg.mpr (show y<z from hz)
      simp [expLeft,hmem,hw.ne',hz]
    · have hmem : y-z ∉ Iio (0:ℝ) := by
        exact fun h => hz (sub_neg.mp h)
      simp [expLeft,hmem,hz]
  rw [hset]
  rfl

theorem tailSupport_downward (ν : Measure ℝ) {x y : ℝ} (hxy : x ≤ y)
    (hy : y ∈ tailSupport ν) : x ∈ tailSupport ν :=
  (show 0 < ν (Ioi y) from hy).trans_le (measure_mono (Ioi_subset_Ioi hxy))

theorem tailSupport_open (ν : Measure ℝ) : IsOpen (tailSupport ν) := by
  rw [isOpen_iff_mem_nhds]
  intro y hy
  have hh : ∃ z > y, 0 < ν (Ioi z) := by
    let T := fun q : ℚ => if y < (q:ℝ) then Ioi (q:ℝ) else ∅
    have hset : Ioi y = ⋃ q : ℚ, T q := by
      ext x
      simp only [mem_Ioi,mem_iUnion,T]
      constructor
      · intro h
        obtain ⟨q,hq,hqx⟩ := exists_rat_btwn h
        exact ⟨q,by simpa [hq] using hqx⟩
      · rintro ⟨q,hq⟩
        by_cases h : y < (q:ℝ)
        · exact h.trans (by simpa [h] using hq)
        · simp [h] at hq
    have hpos : ν (⋃ q : ℚ,T q) ≠ 0 := by
      rw [← hset]
      exact (show 0 < ν (Ioi y) from hy).ne'
    obtain ⟨q,hq⟩ := exists_measure_pos_of_not_measure_iUnion_null hpos
    by_cases h : y < (q:ℝ)
    · exact ⟨q,h,by simpa [T,h] using hq⟩
    · simp [T,h] at hq
  obtain ⟨z,hyz,hz⟩ := hh
  exact mem_of_superset (isOpen_Iio.mem_nhds hyz) (fun x hx => tailSupport_downward ν hx.le hz)

theorem tailSupport_convex (ν : Measure ℝ) : Convex ℝ (tailSupport ν) := by
  apply convex_iff_ordConnected.mpr
  exact ⟨fun x hx y hy z hz => tailSupport_downward ν hz.2 hy⟩

theorem shiftedDensity_continuous {w : ℝ} (hw : 0 < w) (ν : Measure ℝ)
    [IsProbabilityMeasure ν] [NoAtoms ν] : Continuous (shiftedDensity w ν) := by
  simp_rw [show shiftedDensity w ν = fun y => ∫ z, expLeft w (y-z) ∂ν from
    funext (shiftedDensity_eq_integral hw ν)]
  rw [continuous_iff_continuousAt]
  intro y
  apply continuousAt_of_dominated (bound := fun _ => w)
  · exact Filter.Eventually.of_forall fun x =>
      ((expLeft_measurable w).comp (measurable_const.sub measurable_id)).aestronglyMeasurable
  · exact Filter.Eventually.of_forall fun x => Filter.Eventually.of_forall fun z => by
      rw [Real.norm_eq_abs,abs_of_nonneg (expLeft_nonneg hw _)]
      exact expLeft_bound hw _
  · exact integrable_const w
  · filter_upwards [ν.ae_ne y] with z hz
    rcases lt_or_gt_of_ne hz with h | h
    · have he : (fun x => expLeft w (x-z)) =ᶠ[𝓝 y] fun _ => (0:ℝ) := by
        filter_upwards [isOpen_Ioi.mem_nhds h] with x hx
        have hn : x-z ∉ Iio (0:ℝ) := by exact fun h' => (not_lt_of_ge hx.le) (sub_neg.mp (show x-z<0 from h'))
        simp [expLeft,hn]
      exact continuousAt_const.congr he.symm
    · have he : (fun x => expLeft w (x-z)) =ᶠ[𝓝 y] fun x => w*Real.exp (w*(x-z)) := by
        filter_upwards [isOpen_Iio.mem_nhds h] with x hx
        have hm : x-z ∈ Iio (0:ℝ) := sub_neg.mpr (show x<z from hx)
        simp [expLeft,hm]
      exact (continuous_const.mul (Real.continuous_exp.comp
        (continuous_const.mul (continuous_id.sub continuous_const)) )).continuousAt.congr he.symm

def scoreENN {ι : Type*} (a k : ι → ℝ) (y : ℝ) : ℝ≥0∞ :=
  ∑' i, ENNReal.ofReal (powerTerm (a i) (k i) id y)

def biasLaw {ι : Type*} (a k : ι → ℝ) (μ : Measure ℝ) : Measure ℝ :=
  μ.withDensity (scoreENN a k)

theorem scoreENN_measurable {ι : Type*} [Countable ι] (a k : ι → ℝ) :
    Measurable (scoreENN a k) :=
  Measurable.ennreal_tsum fun i => (powerTerm_measurable measurable_id (a i) (k i)).ennreal_ofReal

theorem biasLaw_probability {ι : Type*} [Countable ι] {a k m : ι → ℝ} {μ : Measure ℝ}
    (ha : ∀ i, 0 ≤ a i)
    (hAi : ∀ i, Integrable (powerTerm (a i) (k i) id) μ)
    (hmA : ∀ i, (∫ y, powerTerm (a i) (k i) id y ∂μ) = m i)
    (hms : Summable m) (hm1 : ∑' i,m i = 1) :
    IsProbabilityMeasure (biasLaw a k μ) := by
  constructor
  rw [biasLaw,withDensity_apply _ MeasurableSet.univ,Measure.restrict_univ]
  unfold scoreENN
  rw [lintegral_tsum (fun i => (powerTerm_measurable measurable_id _ _).ennreal_ofReal.aemeasurable)]
  have he (i : ι) : (∫⁻ y, ENNReal.ofReal (powerTerm (a i) (k i) id y) ∂μ) = ENNReal.ofReal (m i) := by
    rw [← hmA i,ofReal_integral_eq_lintegral_ofReal (hAi i)
      (Filter.Eventually.of_forall (power_nonneg (ha i) id))]
  simp_rw [he]
  rw [← ENNReal.ofReal_tsum_of_nonneg
    (fun i => by rw [← hmA i]; exact integral_nonneg (power_nonneg (ha i) id)) hms,hm1,ENNReal.ofReal_one]

theorem biasLaw_density {ι : Type*} [Countable ι] {a k : ι → ℝ}
    {g : ℝ → ℝ} {s : Set ℝ} (hg : Measurable g) (ha : ∀ i, 0 ≤ a i)
    (hn : ∀ y, 0 ≤ g y) (hzero : ∀ y ∉ s, g y = 0)
    (hS : ∀ y ∈ s, Summable fun i => powerTerm (a i) (k i) id y) :
    biasLaw a k (densityLaw g) = densityLaw (fun y => score a k id y * g y) := by
  unfold biasLaw densityLaw
  rw [← withDensity_mul _ hg.ennreal_ofReal (scoreENN_measurable a k)]
  apply withDensity_congr_ae
  exact Filter.Eventually.of_forall fun y => by
    change ENNReal.ofReal (g y) * scoreENN a k y = ENNReal.ofReal (score a k id y * g y)
    by_cases hy : y ∈ s
    · rw [scoreENN,← ENNReal.ofReal_tsum_of_nonneg (fun i => power_nonneg (ha i) id y) (hS y hy)]
      change ENNReal.ofReal (g y) * ENNReal.ofReal (score a k id y) = _
      rw [← ENNReal.ofReal_mul (hn y),mul_comm]
    · simp [hzero y hy]

theorem weighted_density_integrable {g : ℝ → ℝ} (hgm : Measurable g) (hn : ∀ y, 0 ≤ g y)
    [IsProbabilityMeasure (densityLaw g)] : Integrable g := by
  have hmass : densityLaw g univ = 1 := measure_univ
  unfold densityLaw at hmass
  rw [withDensity_apply _ MeasurableSet.univ,Measure.restrict_univ] at hmass
  refine ⟨hgm.aestronglyMeasurable,?_⟩
  rw [hasFiniteIntegral_iff_ofReal (Filter.Eventually.of_forall hn),hmass]
  exact ENNReal.one_lt_top

theorem shiftedDensity_tail_formula {w : ℝ} (hw : 0 < w) (ν : Measure ℝ) (y : ℝ) :
    shiftedDensity w ν y = w*Real.exp (w*y) * ∫ z in Ioi y, Real.exp (-(w*z)) ∂ν := by
  rw [shiftedDensity_eq_integral hw]
  have he : (fun z => expLeft w (y-z)) =
      (Ioi y).indicator (fun z => w*Real.exp (w*y)*Real.exp (-(w*z))) := by
    funext z
    by_cases hz : z ∈ Ioi y
    · have hmem : y-z ∈ Iio (0:ℝ) := sub_neg.mpr (show y<z from hz)
      rw [expLeft,indicator_of_mem hmem,indicator_of_mem hz,
        show w*(y-z) = w*y+ -(w*z) by ring,Real.exp_add,mul_assoc]
    · have hmem : y-z ∉ Iio (0:ℝ) := by
        intro hh
        exact hz (sub_neg.mp (show y-z<0 from hh))
      rw [expLeft,indicator_of_notMem hmem,indicator_of_notMem hz]
  rw [he,integral_indicator measurableSet_Ioi,integral_const_mul]

theorem shiftedDensity_tail_formula_density {w : ℝ} (hw : 0 < w) {h : ℝ → ℝ}
    (hm : Measurable h) (hn : ∀ y, 0 ≤ h y) (y : ℝ) :
    shiftedDensity w (densityLaw h) y =
      w*Real.exp (w*y) * ∫ z in Ioi y, Real.exp (-(w*z))*h z := by
  rw [shiftedDensity_tail_formula hw]
  unfold densityLaw
  rw [setIntegral_withDensity_eq_setIntegral_toReal_smul hm.ennreal_ofReal
    (Filter.Eventually.of_forall fun _ => ENNReal.ofReal_lt_top) _ measurableSet_Ioi]
  congr 1
  apply setIntegral_congr_fun measurableSet_Ioi
  intro z hz
  dsimp
  rw [ENNReal.toReal_ofReal (hn z),mul_comm]

theorem tail_integrable {w : ℝ} (hw : 0 < w) {h : ℝ → ℝ} (hi : Integrable h)
    (hn : ∀ y, 0 ≤ h y) (a : ℝ) :
    IntegrableOn (fun z => Real.exp (-(w*z))*h z) (Ioi a) := by
  change Integrable _ (volume.restrict (Ioi a))
  apply Integrable.mono' ((hi.integrableOn : Integrable h (volume.restrict (Ioi a))).const_mul
    (Real.exp (-(w*a))))
  · exact (Real.continuous_exp.measurable.comp ((measurable_const.mul measurable_id).neg)).aestronglyMeasurable.mul
      hi.aestronglyMeasurable.restrict
  · filter_upwards [ae_restrict_mem (μ := volume) (s := Ioi a) measurableSet_Ioi] with z hz
    rw [Real.norm_eq_abs,abs_of_nonneg (mul_nonneg (Real.exp_pos _).le (hn z))]
    exact mul_le_mul_of_nonneg_right (Real.exp_le_exp.mpr (by nlinarith [mul_le_mul_of_nonneg_left hz.le hw.le])) (hn z)

theorem tail_primitive_derivative {w : ℝ} (hw : 0 < w) {h : ℝ → ℝ} (hi : Integrable h)
    (hn : ∀ y, 0 ≤ h y) {y : ℝ} (hc : ContinuousAt h y) :
    HasDerivAt (fun x => ∫ z in Ioi x, Real.exp (-(w*z))*h z)
      (-(Real.exp (-(w*y))*h y)) y := by
  let F := fun z => Real.exp (-(w*z))*h z
  let a := y-1
  have ha : a<y := by dsimp[a]; linarith
  have he : (fun x => ∫ z in Ioi x,F z) =ᶠ[𝓝 y]
      fun x => (∫ z in Ioi a,F z) - ∫ z in a..x,F z := by
    filter_upwards [isOpen_Ioi.mem_nhds ha] with x hx
    have heq := intervalIntegral.integral_interval_add_Ioi (tail_integrable hw hi hn a)
      (tail_integrable hw hi hn x)
    linarith
  have hFi : IntervalIntegrable F volume a y :=
    (intervalIntegrable_iff_integrableOn_Ioc_of_le ha.le).2
      ((tail_integrable hw hi hn a).mono_set Ioc_subset_Ioi_self)
  have hFc : ContinuousAt F y :=
    (Real.continuous_exp.continuousAt.comp
      ((continuous_const.mul continuous_id).neg.continuousAt)).mul hc
  have hh := (intervalIntegral.integral_hasDerivAt_right hFi
    ((Real.continuous_exp.measurable.comp ((measurable_const.mul measurable_id).neg)).aestronglyMeasurable.mul hi.aestronglyMeasurable).stronglyMeasurableAtFilter hFc).const_sub (∫ z in Ioi a,F z)
  exact hh.congr_of_eventuallyEq he

theorem shiftedDensity_derivative {w : ℝ} (hw : 0 < w) {h : ℝ → ℝ}
    (hgm : Measurable h) (hi : Integrable h) (hn : ∀ y, 0 ≤ h y)
    {y : ℝ} (hc : ContinuousAt h y) :
    HasDerivAt (shiftedDensity w (densityLaw h))
      (w*(shiftedDensity w (densityLaw h) y-h y)) y := by
  have hT := tail_primitive_derivative hw hi hn hc
  have hE := ((Real.hasDerivAt_exp (w*y)).comp y ((hasDerivAt_id y).const_mul w)).const_mul w
  have hh := hE.mul hT
  have he : shiftedDensity w (densityLaw h) = fun x =>
      w*Real.exp (w*x)*(∫ z in Ioi x, Real.exp (-(w*z))*h z) :=
    funext (shiftedDensity_tail_formula_density hw hgm hn)
  rw [he]
  convert hh using 1
  simp only [Function.comp_apply,mul_one]
  rw [show w*Real.exp (w*y)* -(Real.exp (-(w*y))*h y) =
      -(w*h y)*(Real.exp (w*y)*Real.exp (-(w*y))) by ring,
    show Real.exp (w*y)*Real.exp (-(w*y)) = 1 by rw [← Real.exp_add,add_neg_cancel,Real.exp_zero]]
  ring

structure LogPowerFixed {ι : Type*} [Countable ι] (a k m : ι → ℝ) (w : ℝ) where
  μ : Measure ℝ
  probability : IsProbabilityMeasure μ
  termIntegrable : ∀ i, Integrable (powerTerm (a i) (k i) id) μ
  moment : ∀ i, (∫ y, powerTerm (a i) (k i) id y ∂μ) = m i
  fixed : μ = densityLaw (expLeft w) ∗ biasLaw a k μ

/-- From an arbitrary actual probability law satisfying the log power-bias
convolution equation derive a normalized positive log-density and its exact
score differential equation. No atomlessness or density is assumed. -/
theorem fixedpoint_positiveLogDensity {ι : Type*} [Countable ι] {a k m : ι → ℝ}
    {w : ℝ} (d : LogPowerFixed a k m w)
    (ha : ∀ i, 0 ≤ a i) (hk : ∀ i, 0 ≤ k i) (hw : 0 < w)
    (hms : Summable m) (hm1 : ∑' i,m i = 1) :
    ∃ p : PositiveLogDensity a k m w, d.μ = densityLaw p.g := by
  letI := d.probability
  let ν := biasLaw a k d.μ
  letI : IsProbabilityMeasure ν := biasLaw_probability ha d.termIntegrable d.moment hms hm1
  let g := shiftedDensity w ν
  let s := tailSupport ν
  have hmap : d.μ = densityLaw g := d.fixed.trans (convolution_density hw ν)
  have hνac : ν ≪ volume := by
    have hh : d.μ ≪ volume := by rw [hmap]; exact withDensity_absolutelyContinuous _ _
    exact (withDensity_absolutelyContinuous d.μ _).trans hh
  letI : NoAtoms ν := ⟨fun x => hνac (measure_singleton x)⟩
  obtain ⟨hgi,hgt⟩ := shiftedDensity_normalized hw ν
  have hgm : Measurable g := shiftedDensity_measurable w ν
  have hgc : Continuous g := shiftedDensity_continuous hw ν
  have hgn : ∀ y, 0 ≤ g y := shiftedDensity_nonneg w ν
  have hpos : ∀ y ∈ s, 0 < g y := fun y hy => (shiftedDensity_pos_iff hw ν y).2 hy
  have hzero : ∀ y ∉ s, g y = 0 := by
    intro y hy
    exact le_antisymm (le_of_not_gt (fun h => hy ((shiftedDensity_pos_iff hw ν y).1 h))) (hgn y)
  have hopen := tailSupport_open ν
  have hconv := tailSupport_convex ν
  have hdown : ∀ ⦃x y : ℝ⦄, x ≤ y → y ∈ s → x ∈ s := fun _ _ => tailSupport_downward ν
  have hAi : ∀ i, Integrable (powerTerm (a i) (k i) id) (densityLaw g) := by
    rw [← hmap]; exact d.termIntegrable
  have hmA : ∀ i, (∫ y, powerTerm (a i) (k i) id y ∂(densityLaw g))=m i := by
    rw [← hmap]; exact d.moment
  have hS := score_summable_from_moments_no_continuity hgi hgn hgt hopen hpos hzero
    ha hk hAi hmA hms
  let h := fun y => score a k id y*g y
  have hνden : ν = densityLaw h := by
    change biasLaw a k d.μ = _
    rw [hmap]
    exact biasLaw_density hgm ha hgn hzero hS
  letI : IsProbabilityMeasure (densityLaw h) := by rw [← hνden]; infer_instance
  have hhm : Measurable h := (score_measurable a k measurable_id ha).mul hgm
  have hhn : ∀ y, 0 ≤ h y := fun y => mul_nonneg
    (tsum_nonneg (fun i => power_nonneg (ha i) id y)) (hgn y)
  have hhi := weighted_density_integrable hhm hhn
  have hhc : ContinuousOn h s :=
    (score_continuousOn_support hopen ha hk hS).mul hgc.continuousOn
  have hODE (y : ℝ) (hy : y ∈ s) : HasDerivAt g
      (w*(1-score a k id y)*g y) y := by
    have hh := shiftedDensity_derivative hw hhm hhi hhn (hhc.continuousAt (hopen.mem_nhds hy))
    rw [← hνden] at hh
    convert hh using 1
    dsimp [g,h]
    ring
  exact ⟨⟨g,s,hgi,hgn,hgt,hopen,hconv,@hdown,hpos,hzero,hODE,hAi,hmA⟩,hmap⟩

/-- Actual complete log-convolution power-bias fixed-point uniqueness,
for arbitrary countable positive real powers and common mixture mass one. -/
theorem fixedpoint_scale_unique {ι : Type*} [Countable ι] {a b k m : ι → ℝ} {w : ℝ}
    (da : LogPowerFixed a k m w) (db : LogPowerFixed b k m w)
    (ha : ∀ i, 0 < a i) (hb : ∀ i, 0 < b i) (hk : ∀ i, 0 < k i)
    (hw : 0 < w) (hms : Summable m) (hm1 : ∑' i,m i = 1) :
    ∃ c > (0:ℝ), Measure.map Real.exp db.μ =
      Measure.map (fun x => c*x) (Measure.map Real.exp da.μ) := by
  obtain ⟨p,hp⟩ := fixedpoint_positiveLogDensity da (fun i => (ha i).le)
    (fun i => (hk i).le) hw hms hm1
  obtain ⟨q,hq⟩ := fixedpoint_positiveLogDensity db (fun i => (hb i).le)
    (fun i => (hk i).le) hw hms hm1
  rw [hp,hq]
  exact densityLaw_scale_unique p q ha hb hk hw hms

theorem biasLaw_sum {ι : Type*} [Countable ι] {a k : ι → ℝ} (μ : Measure ℝ) :
    biasLaw a k μ = Measure.sum (fun i => μ.withDensity
      (fun y => ENNReal.ofReal (powerTerm (a i) (k i) id y))) := by
  ext s hs
  rw [biasLaw,withDensity_apply _ hs,Measure.sum_apply _ hs]
  unfold scoreENN
  rw [lintegral_tsum (fun i => (powerTerm_measurable measurable_id _ _).ennreal_ofReal.aemeasurable)]
  congr 1
  funext i
  rw [withDensity_apply _ hs]

def betaLaw (w : ℝ) : Measure ℝ := Measure.map Real.exp (densityLaw (expLeft w))

theorem betaLaw_probability {w : ℝ} (hw : 0 < w) : IsProbabilityMeasure (betaLaw w) := by
  letI := expLeft_probability hw
  exact isProbabilityMeasure_map Real.continuous_exp.measurable.aemeasurable

/-- The one-sided offset becomes exactly Beta(w,1) by exponentiation,
in the ordinary real power CDF convention. -/
theorem betaLaw_CDF {w x : ℝ} (hw : 0 < w) (hx : 0 < x) (hx1 : x ≤ 1) :
    betaLaw w (Iic x) = ENNReal.ofReal (x^w) := by
  rw [betaLaw,Measure.map_apply Real.continuous_exp.measurable measurableSet_Iic]
  have he : Real.exp ⁻¹' Iic x = Iic (Real.log x) := by
    ext y
    change Real.exp y ≤ x ↔ y ≤ Real.log x
    simpa only [Real.exp_log hx] using (Real.exp_le_exp : Real.exp y ≤ Real.exp (Real.log x) ↔ y ≤ Real.log x)
  rw [he,densityLaw_apply (expLeft_integrable hw) (expLeft_nonneg hw) measurableSet_Iic]
  congr 1
  have hl := Real.log_nonpos hx.le hx1
  rw [integral_Iic_eq_integral_Iio]
  have hInt : (∫ y in Iio (Real.log x), expLeft w y) =
      ∫ y in Iio (Real.log x), w*Real.exp (w*y) := by
    apply setIntegral_congr_fun measurableSet_Iio
    intro y hy
    exact indicator_of_mem (show y ∈ Iio (0:ℝ) from hy.trans_le hl) _
  rw [hInt,integral_const_mul,← integral_Iic_eq_integral_Iio,integral_exp_mul_Iic hw]
  rw [Real.rpow_def_of_pos hx,mul_comm (Real.log x) w]
  field_simp

def ordinaryBiasLaw {ι : Type*} (a k : ι → ℝ) (P : Measure ℝ) : Measure ℝ :=
  P.withDensity (fun x => scoreENN a k (Real.log x))

theorem ordinaryBias_weight {ι : Type*} {a k : ι → ℝ} {x : ℝ} (hx : 0 < x) :
    scoreENN a k (Real.log x) = ∑' i, ENNReal.ofReal (a i*x^(k i)) := by
  unfold scoreENN
  apply tsum_congr
  intro i
  congr 1
  unfold powerTerm
  rw [id_eq,Real.rpow_def_of_pos hx,mul_comm (Real.log x) (k i)]

theorem map_exp_biasLaw {ι : Type*} [Countable ι] (a k : ι → ℝ) (μ : Measure ℝ) :
    Measure.map Real.exp (biasLaw a k μ) = ordinaryBiasLaw a k (Measure.map Real.exp μ) := by
  apply Measure.ext_of_lintegral
  intro φ hφ
  have hExp := Real.continuous_exp.measurable
  have hScore := scoreENN_measurable a k
  have hComp : Measurable (fun x => scoreENN a k (Real.log x)) :=
    hScore.comp Real.measurable_log
  have hφExp : Measurable (fun y => φ (Real.exp y)) := hφ.comp hExp
  rw [lintegral_map hφ hExp,biasLaw,
    lintegral_withDensity_eq_lintegral_mul μ hScore hφExp,ordinaryBiasLaw,
    lintegral_withDensity_eq_lintegral_mul _ hComp hφ]
  simp only [Pi.mul_apply]
  rw [lintegral_map (show Measurable (fun y => scoreENN a k (Real.log y)*φ y) from hComp.mul hφ) hExp]
  apply lintegral_congr
  intro y
  simp [Real.log_exp]

theorem map_exp_conv_product (μ ν : Measure ℝ) [SFinite μ] [SFinite ν] :
    Measure.map Real.exp (μ ∗ ν) =
      Measure.map (fun p : ℝ×ℝ => p.1*p.2)
        ((Measure.map Real.exp μ).prod (Measure.map Real.exp ν)) := by
  unfold Measure.conv
  rw [Measure.map_map Real.continuous_exp.measurable (measurable_fst.add measurable_snd),
    Measure.map_prod_map _ _ Real.continuous_exp.measurable Real.continuous_exp.measurable,
    Measure.map_map (measurable_fst.mul measurable_snd)
      (Real.continuous_exp.measurable.prodMap Real.continuous_exp.measurable)]
  congr 1
  funext p
  exact Real.exp_add _ _

theorem exp_map_injective : Function.Injective (Measure.map Real.exp : Measure ℝ → Measure ℝ) := by
  intro μ ν h
  have he := congrArg (Measure.map Real.log) h
  rw [Measure.map_map Real.measurable_log Real.continuous_exp.measurable,
    Measure.map_map Real.measurable_log Real.continuous_exp.measurable] at he
  simpa [Function.comp_def,Real.log_exp] using he

structure PositivePowerFixed {ι : Type*} [Countable ι] (a k m : ι → ℝ) (w : ℝ) where
  P : Measure ℝ
  probability : IsProbabilityMeasure P
  positive : ∀ᵐ x ∂P, 0 < x
  termIntegrable : ∀ i, Integrable (fun x => a i*x^(k i)) P
  moment : ∀ i, (∫ x, a i*x^(k i) ∂P) = m i
  fixed : P = Measure.map (fun p : ℝ×ℝ => p.1*p.2) ((betaLaw w).prod (ordinaryBiasLaw a k P))

/-- Convert an arbitrary positive-variable probability fixed point into the actual
log-convolution model. All weighted moments and exact independent product law transfer. -/
theorem ordinary_fixed_log {ι : Type*} [Countable ι] {a k m : ι → ℝ} {w : ℝ}
    (d : PositivePowerFixed a k m w)
    (ha : ∀ i, 0 ≤ a i) (hw : 0 < w) (hm : Summable m)
    (hm1 : ∑' i,m i = 1) :
    ∃ l : LogPowerFixed a k m w, Measure.map Real.exp l.μ = d.P := by
  letI := d.probability
  let μ := Measure.map Real.log d.P
  letI : IsProbabilityMeasure μ := isProbabilityMeasure_map Real.measurable_log.aemeasurable
  have hmap : Measure.map Real.exp μ = d.P := by
    unfold μ
    rw [Measure.map_map Real.continuous_exp.measurable Real.measurable_log]
    calc
      _ = Measure.map id d.P := by
        apply Measure.map_congr
        filter_upwards [d.positive] with x hx
        exact Real.exp_log hx
      _ = d.P := Measure.map_id
  have hterm (i : ι) : (fun x => powerTerm (a i) (k i) id (Real.log x)) =ᵐ[d.P]
      fun x => a i*x^(k i) := by
    filter_upwards [d.positive] with x hx
    unfold powerTerm
    rw [id_eq,Real.rpow_def_of_pos hx,mul_comm (Real.log x) (k i)]
  have hAi (i : ι) : Integrable (powerTerm (a i) (k i) id) μ := by
    unfold μ
    exact (integrable_map_measure (powerTerm_measurable measurable_id _ _).aestronglyMeasurable
      Real.measurable_log.aemeasurable).2 ((d.termIntegrable i).congr (hterm i).symm)
  have hmA (i : ι) : (∫ y, powerTerm (a i) (k i) id y ∂μ) = m i := by
    unfold μ
    rw [integral_map Real.measurable_log.aemeasurable
      (powerTerm_measurable measurable_id _ _).aestronglyMeasurable,
      integral_congr_ae (hterm i)]
    exact d.moment i
  letI := biasLaw_probability ha hAi hmA hm hm1
  letI := expLeft_probability hw
  have hfixed : μ = densityLaw (expLeft w) ∗ biasLaw a k μ := by
    apply exp_map_injective
    rw [hmap,map_exp_conv_product, map_exp_biasLaw,hmap]
    exact d.fixed
  exact ⟨⟨μ,inferInstance,hAi,hmA,hfixed⟩,hmap⟩

/-- Full PRR fixed-point scale uniqueness for arbitrary positive-variable probability
laws, every countable positive real power mixture, with the independent Beta
multiplication equation expressed as actual product/pushforward measures. -/
theorem ordinary_fixed_scale_unique {ι : Type*} [Countable ι] {a b k m : ι → ℝ} {w : ℝ}
    (da : PositivePowerFixed a k m w) (db : PositivePowerFixed b k m w)
    (ha : ∀ i, 0 < a i) (hb : ∀ i, 0 < b i) (hk : ∀ i, 0 < k i)
    (hw : 0 < w) (hm : Summable m) (hm1 : ∑' i,m i = 1) :
    ∃ c > (0:ℝ), db.P = Measure.map (fun x => c*x) da.P := by
  obtain ⟨p,hp⟩ := ordinary_fixed_log da (fun i => (ha i).le) hw hm hm1
  obtain ⟨q,hq⟩ := ordinary_fixed_log db (fun i => (hb i).le) hw hm hm1
  simpa only [hp,hq] using fixedpoint_scale_unique p q ha hb hk hw hm hm1

/-- The source coefficient obtained from the raw positive power moment. -/
def rawPowerMoment (P : Measure ℝ) (k : ℝ) : ℝ := ∫ x, x^k ∂P

def mixtureCoefficient {ι : Type*} (P : Measure ℝ) (k ψ : ι → ℝ) (i : ι) : ℝ :=
  ψ i / rawPowerMoment P (k i)

def sourceMixtureBias {ι : Type*} (P : Measure ℝ) (k ψ : ι → ℝ) : Measure ℝ :=
  ordinaryBiasLaw (mixtureCoefficient P k ψ) k P

theorem rawPowerMoment_pos {P : Measure ℝ} [IsProbabilityMeasure P]
    (hp : ∀ᵐ x ∂P, 0 < x) {k : ℝ} (hi : Integrable (fun x : ℝ => x^k) P) :
    0 < rawPowerMoment P k := by
  have he : (fun x : ℝ => x^k) =ᵐ[P] fun x => Real.exp (k*Real.log x) := by
    filter_upwards [hp] with x hx
    rw [Real.rpow_def_of_pos hx,mul_comm (Real.log x) k]
  unfold rawPowerMoment
  rw [integral_congr_ae he]
  exact integral_exp_pos (hi.congr he)

theorem mixtureCoefficient_pos {ι : Type*} {P : Measure ℝ} [IsProbabilityMeasure P]
    {k ψ : ι → ℝ} (hp : ∀ᵐ x ∂P, 0 < x)
    (hi : ∀ i, Integrable (fun x : ℝ => x^(k i)) P)
    (hψ : ∀ i, 0 < ψ i) (i : ι) : 0 < mixtureCoefficient P k ψ i :=
  div_pos (hψ i) (rawPowerMoment_pos hp (hi i))

theorem sourceMixtureBias_weight {ι : Type*} {P : Measure ℝ} {k ψ : ι → ℝ}
    {x : ℝ} (hx : 0 < x) :
    scoreENN (mixtureCoefficient P k ψ) k (Real.log x) =
      ∑' i, ENNReal.ofReal (ψ i * (x^(k i) / rawPowerMoment P (k i))) := by
  rw [ordinaryBias_weight hx]
  apply tsum_congr
  intro i
  unfold mixtureCoefficient
  congr 1
  ring

structure SourcePowerFixed {ι : Type*} [Countable ι] (k ψ : ι → ℝ) (w : ℝ) where
  P : Measure ℝ
  probability : IsProbabilityMeasure P
  positive : ∀ᵐ x ∂P, 0 < x
  momentIntegrable : ∀ i, Integrable (fun x => x^(k i)) P
  fixed : P = Measure.map (fun p : ℝ×ℝ => p.1*p.2) ((betaLaw w).prod (sourceMixtureBias P k ψ))

theorem sourcePowerFixed_realize {ι : Type*} [Countable ι] {k ψ : ι → ℝ} {w : ℝ}
    (d : SourcePowerFixed k ψ w) :
    ∃ p : PositivePowerFixed (mixtureCoefficient d.P k ψ) k ψ w, p.P = d.P := by
  letI := d.probability
  have hpos (i : ι) := rawPowerMoment_pos d.positive (d.momentIntegrable i)
  have hi (i : ι) : Integrable (fun x => mixtureCoefficient d.P k ψ i*x^(k i)) d.P :=
    (d.momentIntegrable i).const_mul _
  have hm (i : ι) : (∫ x, mixtureCoefficient d.P k ψ i*x^(k i) ∂d.P) = ψ i := by
    rw [integral_const_mul]
    change (ψ i / rawPowerMoment d.P (k i))*rawPowerMoment d.P (k i) = ψ i
    field_simp [(hpos i).ne']
  exact ⟨⟨d.P,d.probability,d.positive,hi,hm,d.fixed⟩,rfl⟩

/-- Original PRR power-bias mixture fixed-point law: arbitrary positive laws,
positive finite bias moments, every countable positive real power family and
probability mixture vector; no assumed UL representation. -/
theorem sourcePowerFixed_scale_unique {ι : Type*} [Countable ι] {k ψ : ι → ℝ} {w : ℝ}
    (da db : SourcePowerFixed k ψ w)
    (hk : ∀ i, 0 < k i) (hψ : ∀ i, 0 < ψ i)
    (hw : 0 < w) (hm : Summable ψ) (hm1 : ∑' i,ψ i = 1) :
    ∃ c > (0:ℝ), db.P = Measure.map (fun x => c*x) da.P := by
  obtain ⟨a,hea⟩ := sourcePowerFixed_realize da
  obtain ⟨b,heb⟩ := sourcePowerFixed_realize db
  letI := da.probability
  letI := db.probability
  simpa only [hea,heb] using ordinary_fixed_scale_unique a b
    (mixtureCoefficient_pos da.positive da.momentIntegrable hψ)
    (mixtureCoefficient_pos db.positive db.momentIntegrable hψ)
    hk hw hm hm1

/-- The weighted mixture is literally the sum of the normalized positive power
bias densities, with the original source probability weights psi. -/
theorem sourceMixtureBias_sum {ι : Type*} [Countable ι] {P : Measure ℝ}
    {k ψ : ι → ℝ} (hp : ∀ᵐ x ∂P, 0 < x)
    (hi : ∀ i, Integrable (fun x : ℝ => x^(k i)) P) :
    sourceMixtureBias P k ψ = Measure.sum (fun i => P.withDensity
      (fun x => ENNReal.ofReal (ψ i*(x^(k i)/rawPowerMoment P (k i))))) := by
  unfold sourceMixtureBias ordinaryBiasLaw
  rw [withDensity_congr_ae (g := fun x => ∑' i, ENNReal.ofReal
      (ψ i*(x^(k i)/rawPowerMoment P (k i))))
      (hp.mono (fun x hx => sourceMixtureBias_weight hx))]
  ext s hs
  rw [withDensity_apply _ hs,Measure.sum_apply _ hs,lintegral_tsum]
  · congr 1
    funext i
    rw [withDensity_apply _ hs]
  · intro i
    exact (((hi i).div_const _).const_mul _).aestronglyMeasurable.aemeasurable.ennreal_ofReal.restrict

theorem positiveLogDensity_is_UL {ι : Type*} [Countable ι] {a k m : ι → ℝ} {w : ℝ}
    (d : PositiveLogDensity a k m w) (ha : ∀ i, 0 ≤ a i) (hk : ∀ i, 1 ≤ k i)
    (hm : Summable m) :
    ∃ C>0, d.g = ulLogDensity a k w C d.supportSet := by
  let s := d.supportSet
  let H := fun y => Real.log (d.g y) - (w*y - w*potential a k y)
  have hs : s.Nonempty := by
    by_contra! h
    have he : d.g = fun _ => 0 := by
      funext y
      exact d.zeroOutside y (fun hy => by simpa [h] using (show y ∈ s from hy))
    have h' := d.total
    rw [he,integral_zero] at h'
    norm_num at h'
  obtain ⟨y0,hy0⟩ := hs
  have hS := score_summable_from_moments_no_continuity d.integrable d.nonneg d.total
    d.openSupport d.positive d.zeroOutside ha (fun i => zero_le_one.trans (hk i))
    d.momentIntegrable d.moment hm
  have hP (y : ℝ) (hy : y ∈ s) := potential_summable_of_one_le ha hk (hS y hy)
  have hHd (y : ℝ) (hy : y ∈ s) : HasDerivAt H 0 y := by
    have hlog := (d.ode y hy).log (d.positive y hy).ne'
    have hpot := potential_derivative d.openSupport ha (fun i => zero_lt_one.trans_le (hk i)) hS hP hy
    have hh := hlog.sub (((hasDerivAt_id y).const_mul w).sub (hpot.const_mul w))
    convert hh using 1
    field_simp [(d.positive y hy).ne']
    ring
  have hHc : ContinuousOn H s := fun y hy => (hHd y hy).continuousAt.continuousWithinAt
  have hHi : DifferentiableOn ℝ H (interior s) := by
    rw [show interior s = s from d.openSupport.interior_eq]
    exact fun y hy => (hHd y hy).differentiableAt.differentiableWithinAt
  have hHz : ∀ y ∈ interior s, deriv H y = 0 := by
    rw [show interior s = s from d.openSupport.interior_eq]
    exact fun y hy => (hHd y hy).deriv
  have hmon := monotoneOn_of_deriv_nonneg d.convexSupport hHc hHi (fun y hy => (hHz y hy).ge)
  have hant := antitoneOn_of_deriv_nonpos d.convexSupport hHc hHi (fun y hy => (hHz y hy).le)
  have hconst (y : ℝ) (hy : y ∈ s) : H y = H y0 := by
    rcases le_total y y0 with h | h
    · exact le_antisymm (hmon hy hy0 h) (hant hy hy0 h)
    · exact le_antisymm (hant hy0 hy h) (hmon hy0 hy h)
  refine ⟨Real.exp (H y0),Real.exp_pos _,?_⟩
  funext y
  by_cases hy : y ∈ s
  · have he : Real.log (d.g y) = H y0+(w*y-w*potential a k y) := by
      have h := hconst y hy
      dsimp [H] at h
      dsimp [H]
      linarith
    change d.g y = ulLogDensity a k w (Real.exp (H y0)) s y
    rw [ulLogDensity,if_pos hy,← Real.exp_add,← he,Real.exp_log (d.positive y hy)]
  · rw [d.zeroOutside y hy,ulLogDensity,if_neg hy]

/-- Every actual source fixed-point law with powers at least one has the
literal positive-variable UL density representation, not assumed at the start. -/
theorem sourcePowerFixed_UL {ι : Type*} [Countable ι] {k ψ : ι → ℝ} {w : ℝ}
    (d : SourcePowerFixed k ψ w) (hk : ∀ i, 1 ≤ k i) (hψ : ∀ i, 0 < ψ i)
    (hw : 0 < w) (hm : Summable ψ) (hm1 : ∑' i,ψ i = 1) :
    ∃ C>0, ∃ s : Set ℝ, IsOpen s ∧ Convex ℝ s ∧
      (∀ ⦃x y : ℝ⦄, x ≤ y → y ∈ s → x ∈ s) ∧
      d.P = Measure.map Real.exp (densityLaw (ulLogDensity
        (mixtureCoefficient d.P k ψ) k w C s)) := by
  letI := d.probability
  have ha := mixtureCoefficient_pos d.positive d.momentIntegrable hψ
  obtain ⟨p,hp⟩ := sourcePowerFixed_realize d
  obtain ⟨l,hl⟩ := ordinary_fixed_log p (fun i => (ha i).le) hw hm hm1
  obtain ⟨g,hg⟩ := fixedpoint_positiveLogDensity l (fun i => (ha i).le)
    (fun i => zero_le_one.trans (hk i)) hw hm hm1
  obtain ⟨C,hC,hformula⟩ := positiveLogDensity_is_UL g (fun i => (ha i).le) hk hm
  refine ⟨C,hC,g.supportSet,g.openSupport,g.convexSupport,g.downward,?_⟩
  calc
    d.P = Measure.map Real.exp l.μ := (hl.trans hp).symm
    _ = _ := by rw [hg,hformula]

#print axioms expLeft_measurable
#print axioms expLeft_nonneg
#print axioms expLeft_bound
#print axioms shiftedDensity_measurable
#print axioms shiftedDensityENN_le
#print axioms shiftedDensity_nonneg
#print axioms shiftedDensity_ofReal
#print axioms convolution_density
#print axioms expLeft_integrable
#print axioms expLeft_total
#print axioms expLeft_probability
#print axioms shiftedDensity_eq_integral
#print axioms shiftedDensity_normalized
#print axioms shiftedDensity_pos_iff
#print axioms tailSupport_downward
#print axioms tailSupport_open
#print axioms tailSupport_convex
#print axioms shiftedDensity_continuous
#print axioms scoreENN_measurable
#print axioms biasLaw_probability
#print axioms biasLaw_density
#print axioms weighted_density_integrable
#print axioms shiftedDensity_tail_formula
#print axioms shiftedDensity_tail_formula_density
#print axioms tail_integrable
#print axioms tail_primitive_derivative
#print axioms shiftedDensity_derivative
#print axioms fixedpoint_positiveLogDensity
#print axioms fixedpoint_scale_unique
#print axioms biasLaw_sum
#print axioms betaLaw_probability
#print axioms betaLaw_CDF
#print axioms ordinaryBias_weight
#print axioms map_exp_biasLaw
#print axioms map_exp_conv_product
#print axioms exp_map_injective
#print axioms ordinary_fixed_log
#print axioms ordinary_fixed_scale_unique
#print axioms rawPowerMoment_pos
#print axioms mixtureCoefficient_pos
#print axioms sourceMixtureBias_weight
#print axioms sourcePowerFixed_realize
#print axioms sourcePowerFixed_scale_unique
#print axioms sourceMixtureBias_sum
#print axioms positiveLogDensity_is_UL
#print axioms sourcePowerFixed_UL

end PowerBiasFixed

