import PowerBiasUnique
import Mathlib.Probability.CDF
import Mathlib.MeasureTheory.Integral.IntegralEqImproper
import Mathlib.Analysis.Normed.Group.FunctionSeries
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Topology.Order.MonotoneContinuity
import Mathlib.Order.Hom.Set
import Mathlib.Tactic

open MeasureTheory Set Filter ProbabilityTheory
open scoped Topology BigOperators ENNReal
noncomputable section
namespace PowerBiasRealization
open PowerBiasUnique
set_option maxHeartbeats 1500000

def densityLaw (g : ℝ → ℝ) : Measure ℝ :=
  volume.withDensity fun y => ENNReal.ofReal (g y)

def actualCDF (g : ℝ → ℝ) (y : ℝ) : ℝ :=
  ((densityLaw g) (Iic y)).toReal

theorem densityLaw_apply {g : ℝ → ℝ} (hg : Integrable g) (hn : ∀ y, 0 ≤ g y)
    {s : Set ℝ} (hs : MeasurableSet s) :
    densityLaw g s = ENNReal.ofReal (∫ y in s, g y) := by
  rw [densityLaw, withDensity_apply _ hs, ofReal_integral_eq_lintegral_ofReal hg.integrableOn
    (Filter.Eventually.of_forall hn)]

theorem densityLaw_probability {g : ℝ → ℝ} (hg : Integrable g)
    (hn : ∀ y, 0 ≤ g y) (h1 : ∫ y, g y = 1) :
    IsProbabilityMeasure (densityLaw g) := by
  constructor
  rw [densityLaw_apply hg hn MeasurableSet.univ,Measure.restrict_univ,h1,ENNReal.ofReal_one]

theorem actualCDF_eq_integral {g : ℝ → ℝ} (hg : Integrable g) (hn : ∀ y, 0 ≤ g y)
    (y : ℝ) : actualCDF g y = ∫ z in Iic y, g z := by
  rw [actualCDF,densityLaw_apply hg hn measurableSet_Iic,
    ENNReal.toReal_ofReal (integral_nonneg (fun z => hn z))]

theorem actualCDF_continuous {g : ℝ → ℝ} (hg : Integrable g) (hn : ∀ y, 0 ≤ g y) :
    Continuous (actualCDF g) := by
  have he : actualCDF g = fun y => (∫ z in Iic (0:ℝ), g z) + ∫ z in (0:ℝ)..y, g z := by
    ext y
    rw [actualCDF_eq_integral hg hn]
    rw [← intervalIntegral.integral_Iic_sub_Iic hg.integrableOn hg.integrableOn]
    ring
  rw [he]
  exact continuous_const.add (hg.continuous_primitive 0)

theorem actualCDF_deriv {g : ℝ → ℝ} (hg : Integrable g) (hn : ∀ y, 0 ≤ g y)
    {y : ℝ} (hc : ContinuousAt g y) : HasDerivAt (actualCDF g) (g y) y := by
  have he : actualCDF g = fun x => (∫ z in Iic (0:ℝ), g z) + ∫ z in (0:ℝ)..x, g z := by
    ext x
    rw [actualCDF_eq_integral hg hn,← intervalIntegral.integral_Iic_sub_Iic hg.integrableOn hg.integrableOn]
    ring
  rw [he]
  exact (intervalIntegral.integral_hasDerivAt_right hg.intervalIntegrable
    hg.aestronglyMeasurable.stronglyMeasurableAtFilter hc).const_add _

theorem actualCDF_eq_cdf {g : ℝ → ℝ} (hg : Integrable g)
    (hn : ∀ y, 0 ≤ g y) (h1 : ∫ y, g y = 1) (y : ℝ) :
    actualCDF g y = ProbabilityTheory.cdf (densityLaw g) y := by
  letI := densityLaw_probability hg hn h1
  rw [ProbabilityTheory.cdf_eq_real]
  rfl

/-- The source support is open and downward closed, i.e. all R or a left-unbounded
open interval. A general nonnegative integrable density is positive precisely there. -/
theorem cdf_support_range {g : ℝ → ℝ} {s : Set ℝ}
    (hg : Integrable g) (hn : ∀ y, 0 ≤ g y) (h1 : ∫ y, g y = 1)
    (hopen : IsOpen s) (hconv : Convex ℝ s)
    (hdown : ∀ ⦃x y : ℝ⦄, x ≤ y → y ∈ s → x ∈ s)
    (hpos : ∀ y ∈ s, 0 < g y) (hzero : ∀ y ∉ s, g y = 0)
    (hc : ContinuousOn g s) :
    StrictMonoOn (actualCDF g) s ∧ actualCDF g '' s = unitOpen ∧
      ∀ y ∉ s, actualCDF g y = 1 := by
  have hC := actualCDF_continuous hg hn
  have hD (y : ℝ) (hy : y ∈ s) : HasDerivAt (actualCDF g) (g y) y :=
    actualCDF_deriv hg hn (hc.continuousAt (hopen.mem_nhds hy))
  have hMono : StrictMonoOn (actualCDF g) s := by
    apply strictMonoOn_of_deriv_pos hconv hC.continuousOn
    intro y hy
    rw [hopen.interior_eq] at hy
    rw [(hD y hy).deriv]
    exact hpos y hy
  have hBounds (x : ℝ) : 0 ≤ actualCDF g x ∧ actualCDF g x ≤ 1 := by
    rw [actualCDF_eq_cdf hg hn h1]
    exact ⟨cdf_nonneg _ _,cdf_le_one _ _⟩
  have hOutside (x : ℝ) (hx : x ∉ s) : actualCDF g x = 1 := by
    rw [actualCDF_eq_integral hg hn]
    have hI : (∫ y in Ioi x, g y) = 0 := by
      apply setIntegral_eq_zero_of_forall_eq_zero
      intro y hy
      exact hzero y (fun hs => hx (hdown hy.le hs))
    have he := intervalIntegral.integral_Iic_add_Ioi hg.integrableOn hg.integrableOn (b := x)
    rw [hI,h1,add_zero] at he
    exact he
  have hInto (x : ℝ) (hx : x ∈ s) : actualCDF g x ∈ unitOpen := by
    obtain ⟨l,u,hh,hsub⟩ := mem_nhds_iff_exists_Ioo_subset.mp (hopen.mem_nhds hx)
    obtain ⟨l',hll',hl'x⟩ := exists_between hh.1
    obtain ⟨u',hxu',hu'u⟩ := exists_between hh.2
    have hl : l' ∈ s := hsub ⟨hll',hl'x.trans hh.2⟩
    have hu : u' ∈ s := hsub ⟨hh.1.trans hxu',hu'u⟩
    exact ⟨(hBounds l').1.trans_lt (hMono hl hx hl'x),
      (hMono hx hu hxu').trans_le (hBounds u').2⟩
  refine ⟨hMono,Subset.antisymm (fun y ⟨x,hx,he⟩ => he ▸ hInto x hx) ?_,hOutside⟩
  intro t ht
  have hbot : Tendsto (actualCDF g) atBot (𝓝 0) := by
    have he : actualCDF g = ProbabilityTheory.cdf (densityLaw g) := funext (actualCDF_eq_cdf hg hn h1)
    rw [he]
    exact tendsto_cdf_atBot _
  have htop : Tendsto (actualCDF g) atTop (𝓝 1) := by
    have he : actualCDF g = ProbabilityTheory.cdf (densityLaw g) := funext (actualCDF_eq_cdf hg hn h1)
    rw [he]
    exact tendsto_cdf_atTop _
  obtain ⟨l,hl⟩ := (hbot.eventually (gt_mem_nhds ht.1)).exists
  obtain ⟨u,hu⟩ := (htop.eventually (lt_mem_nhds ht.2)).exists
  have hmon : Monotone (actualCDF g) := by
    rw [show actualCDF g = ProbabilityTheory.cdf (densityLaw g) from funext (actualCDF_eq_cdf hg hn h1)]
    exact monotone_cdf _
  have hlu : l ≤ u := by
    by_contra! h
    linarith [hmon h.le]
  obtain ⟨x,hx,hx'⟩ := intermediate_value_Icc hlu hC.continuousOn
    (show t ∈ Icc (actualCDF g l) (actualCDF g u) from ⟨hl.le,hu.le⟩)
  exact ⟨x,by by_contra h; have := hOutside x h; linarith [ht.2],hx'⟩

/-- A genuine continuous quantile map for every positive density on a left-unbounded
open interval, extended arbitrarily outside (0,1), whose pushforward is the density law. -/
theorem realize_quantile {g : ℝ → ℝ} {s : Set ℝ}
    (hg : Integrable g) (hn : ∀ y, 0 ≤ g y) (h1 : ∫ y, g y = 1)
    (hopen : IsOpen s) (hconv : Convex ℝ s)
    (hdown : ∀ ⦃x y : ℝ⦄, x ≤ y → y ∈ s → x ∈ s)
    (hpos : ∀ y ∈ s, 0 < g y) (hzero : ∀ y ∉ s, g y = 0)
    (hc : ContinuousOn g s) :
    ∃ q : ℝ → ℝ, Measurable q ∧ ContinuousOn q unitOpen ∧
      Measure.map q unitMeasure = densityLaw g ∧
      ∀ t ∈ unitOpen, q t ∈ s ∧ actualCDF g (q t) = t := by
  classical
  obtain ⟨hmono,himage,houtside⟩ :=
    cdf_support_range hg hn h1 hopen hconv hdown hpos hzero hc
  letI : s.OrdConnected := hconv.ordConnected
  letI : unitOpen.OrdConnected := (convex_Ioo (0:ℝ) 1).ordConnected
  let e : s ≃o unitOpen := (hmono.orderIso (actualCDF g) s).trans
    (OrderIso.setCongr _ _ himage)
  have he (x : s) : (e x : ℝ) = actualCDF g x := rfl
  let q := fun t : ℝ => if ht : t ∈ unitOpen then (e.symm ⟨t,ht⟩ : ℝ) else 0
  have hq (t : ℝ) (ht : t ∈ unitOpen) : q t = (e.symm ⟨t,ht⟩ : ℝ) := dif_pos ht
  have hqs (t : ℝ) (ht : t ∈ unitOpen) : q t ∈ s := by rw [hq t ht]; exact Subtype.property _
  have hleft (t : ℝ) (ht : t ∈ unitOpen) : actualCDF g (q t) = t := by
    rw [hq t ht,← he]
    simp
  have hqcont : ContinuousOn q unitOpen := by
    rw [continuousOn_iff_continuous_restrict]
    have h : Continuous (fun t : unitOpen => (e.symm t : ℝ)) :=
      continuous_subtype_val.comp e.symm.continuous
    convert h using 1
    funext t
    exact hq t.val t.property
  have hqm : Measurable q := by
    have hh : Measurable (unitOpen.piecewise q (fun _ => (0:ℝ))) :=
      hqcont.measurable_piecewise continuous_const.continuousOn measurableSet_Ioo
    convert hh using 1
    funext t
    change q t = if t ∈ unitOpen then q t else 0
    by_cases ht : t ∈ unitOpen
    · rw [if_pos ht]
    · rw [if_neg ht]
      exact dif_neg ht
  letI := densityLaw_probability hg hn h1
  have hcdf (x : ℝ) : Measure.map q unitMeasure (Iic x) = densityLaw g (Iic x) := by
    have hset : q ⁻¹' Iic x ∩ unitOpen = Iic (actualCDF g x) ∩ unitOpen := by
      ext t
      simp only [mem_inter_iff,mem_preimage,mem_Iic]
      constructor
      · rintro ⟨htx,ht⟩
        refine ⟨?_,ht⟩
        have hmon : Monotone (actualCDF g) := by
          rw [show actualCDF g = ProbabilityTheory.cdf (densityLaw g) from funext (actualCDF_eq_cdf hg hn h1)]
          exact monotone_cdf _
        rw [← hleft t ht]
        exact hmon htx
      · rintro ⟨htx,ht⟩
        refine ⟨?_,ht⟩
        by_cases hx : x ∈ s
        · rw [← hleft t ht] at htx
          exact (hmono.le_iff_le (hqs t ht) hx).1 htx
        · by_contra! hh
          exact hx (hdown hh.le (hqs t ht))
    rw [Measure.map_apply hqm measurableSet_Iic,unitMeasure,Measure.restrict_apply
      (hqm measurableSet_Iic),hset,← ENNReal.ofReal_toReal (measure_ne_top (densityLaw g) (Iic x))]
    change volume (Iic (actualCDF g x) ∩ unitOpen) = ENNReal.ofReal (actualCDF g x)
    by_cases hx : x ∈ s
    · have hx' : actualCDF g x ∈ unitOpen := by
        rw [← himage]
        exact ⟨x,hx,rfl⟩
      have heq : Iic (actualCDF g x) ∩ unitOpen = Ioc 0 (actualCDF g x) := by
        ext z
        simp only [unitOpen,mem_inter_iff,mem_Iic,mem_Ioo,mem_Ioc]
        constructor
        · rintro ⟨hza,hz0,hz1⟩
          exact ⟨hz0,hza⟩
        · rintro ⟨hz0,hza⟩
          exact ⟨hza,hz0,hza.trans_lt hx'.2⟩
      rw [heq,Real.volume_Ioc,sub_zero]
    · rw [houtside x hx]
      have hset' : Iic (1:ℝ) ∩ unitOpen = unitOpen :=
        inter_eq_right.mpr fun y hy => hy.2.le
      rw [hset',unitOpen,Real.volume_Ioo,sub_zero]
  have hmap : Measure.map q unitMeasure = densityLaw g :=
    Measure.ext_of_Iic _ _ hcdf
  exact ⟨q,hqm,hqcont,hmap,fun t ht => ⟨hqs t ht,hleft t ht⟩⟩

theorem powerTerm_monotone {a k : ℝ} (ha : 0 ≤ a) (hk : 0 ≤ k) :
    Monotone (powerTerm a k id) := fun _ _ h =>
  mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr (mul_le_mul_of_nonneg_left h hk)) ha

theorem score_continuousOn_support {ι : Type*} [Countable ι] {a k : ι → ℝ}
    {s : Set ℝ} (hopen : IsOpen s) (ha : ∀ i, 0 ≤ a i) (hk : ∀ i, 0 ≤ k i)
    (hsum : ∀ y ∈ s, Summable fun i => powerTerm (a i) (k i) id y) :
    ContinuousOn (score a k id) s := by
  intro y hy
  obtain ⟨l,u,hh,hsub⟩ := mem_nhds_iff_exists_Ioo_subset.mp (hopen.mem_nhds hy)
  obtain ⟨z,hyz,hzu⟩ := exists_between hh.2
  have hz : z ∈ s := hsub ⟨hh.1.trans hyz,hzu⟩
  have hcc : ContinuousOn (score a k id) (Iio z) := by
    apply continuousOn_tsum (u := fun i => powerTerm (a i) (k i) id z)
    · intro i
      exact (continuous_const.mul (Real.continuous_exp.comp (continuous_const.mul continuous_id))).continuousOn
    · exact hsum z hz
    · intro i x hx
      rw [Real.norm_eq_abs,abs_of_nonneg (power_nonneg (ha i) id x)]
      exact powerTerm_monotone (ha i) (hk i) hx.le
  exact (hcc.continuousAt (isOpen_Iio.mem_nhds hyz)).continuousWithinAt

theorem left_density_zero {ι : Type*} [Countable ι] {a k : ι → ℝ}
    {g : ℝ → ℝ} {s : Set ℝ} {w : ℝ}
    (hw : 0 < w) (hg : Integrable g) (hn : ∀ y, 0 ≤ g y)
    (hqm : Measurable g) (hne : s.Nonempty)
    (hdown : ∀ ⦃x y : ℝ⦄, x ≤ y → y ∈ s → x ∈ s)
    (ha : ∀ i, 0 ≤ a i) (hk : ∀ i, 0 ≤ k i)
    (hsum : ∀ y ∈ s, Summable fun i => powerTerm (a i) (k i) id y)
    (hODE : ∀ y ∈ s, HasDerivAt g (w*(1-score a k id y)*g y) y) :
    Tendsto g atBot (𝓝 0) := by
  obtain ⟨z,hz⟩ := hne
  have hS (y : ℝ) (hy : y ≤ z) : 0 ≤ score a k id y ∧ score a k id y ≤ score a k id z :=
    ⟨tsum_nonneg (fun i => power_nonneg (ha i) id y),
      (hsum y (hdown hy hz)).tsum_le_tsum (fun i => powerTerm_monotone (ha i) (hk i) hy) (hsum z hz)⟩
  let D := fun y => w*(1-score a k id y)*g y
  have hDi : IntegrableOn D (Iic z) := by
    change Integrable D (volume.restrict (Iic z))
    apply Integrable.mono' ((hg.integrableOn : Integrable g (volume.restrict (Iic z))).const_mul (w*(1+score a k id z)))
    · exact ((measurable_const.mul (measurable_const.sub
        (score_measurable a k measurable_id ha))).mul hqm).aestronglyMeasurable
    · filter_upwards [ae_restrict_mem (μ := volume) (s := Iic z) measurableSet_Iic] with y hy
      have hh := hS y hy
      rw [Real.norm_eq_abs]
      dsimp [D]
      rw [abs_mul,abs_mul,abs_of_nonneg hw.le,abs_of_nonneg (hn y)]
      have hx : |1-score a k id y| ≤ 1+score a k id z := by
        rw [abs_le]
        constructor <;> linarith
      exact mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hx hw.le) (hn y)
  exact tendsto_zero_of_hasDerivAt_of_integrableOn_Iic
    (fun y hy => hODE y (hdown hy hz)) hDi hg.integrableOn

theorem quantile_tendsto_bot {g q : ℝ → ℝ} {s : Set ℝ}
    (himage : actualCDF g '' s = unitOpen)
    (hmono : StrictMonoOn (actualCDF g) s)
    (hdown : ∀ ⦃x y : ℝ⦄, x ≤ y → y ∈ s → x ∈ s)
    (hq : ∀ t ∈ unitOpen, q t ∈ s ∧ actualCDF g (q t) = t) :
    Tendsto q (𝓝[>] (0:ℝ)) atBot := by
  apply tendsto_atBot.2
  intro x
  by_cases hx : x ∈ s
  · have hFx : actualCDF g x ∈ unitOpen := by
      rw [← himage]
      exact ⟨x,hx,rfl⟩
    filter_upwards [Ioo_mem_nhdsGT hFx.1] with t ht
    have htU : t ∈ unitOpen := ⟨ht.1,ht.2.trans hFx.2⟩
    exact (hmono.lt_iff_lt (hq t htU).1 hx).1
      (by rw [(hq t htU).2]; exact ht.2) |>.le
  · filter_upwards [Ioo_mem_nhdsGT (show (0:ℝ)<1 by norm_num)] with t ht
    by_contra! hh
    exact hx (hdown hh.le (hq t ht).1)

theorem endpoint_density_extension {ι : Type*} [Countable ι] {a k m : ι → ℝ}
    {g q : ℝ → ℝ} {s : Set ℝ} {w : ℝ}
    (hqm : Measurable q) (hqc : ContinuousOn q unitOpen)
    (hg : Integrable g) (hn : ∀ y, 0 ≤ g y) (h1 : ∫ y, g y = 1)
    (gmeas : Measurable g)
    (hopen : IsOpen s) (hconv : Convex ℝ s)
    (hdown : ∀ ⦃x y : ℝ⦄, x ≤ y → y ∈ s → x ∈ s)
    (hpos : ∀ y ∈ s, 0 < g y) (hzero : ∀ y ∉ s, g y = 0)
    (ha : ∀ i, 0 ≤ a i) (hk : ∀ i, 0 ≤ k i) (hw : 0 < w)
    (hsum : ∀ y ∈ s, Summable fun i => powerTerm (a i) (k i) id y)
    (hODE : ∀ y ∈ s, HasDerivAt g (w*(1-score a k id y)*g y) y)
    (hQ : ∀ t ∈ unitOpen, q t ∈ s ∧ actualCDF g (q t) = t)
    (hAi : ∀ i, Integrable (powerTerm (a i) (k i) q) unitMeasure)
    (hmA : ∀ i, (∫ t, powerTerm (a i) (k i) q t ∂unitMeasure) = m i)
    (hm : Summable m) :
    ∃ A : ℝ → ℝ, ContinuousOn A unitClosed ∧ A 0 = 0 ∧
      (∀ t ∈ unitOpen, A t = g (q t)) := by
  have hgc : ContinuousOn g s := fun y hy => (hODE y hy).continuousAt.continuousWithinAt
  obtain ⟨hmono,himage,_⟩ := cdf_support_range hg hn h1 hopen hconv hdown hpos hzero hgc
  have hne : s.Nonempty := ⟨q (1/2),(hQ _ (by norm_num [unitOpen])).1⟩
  have hgt := left_density_zero hw hg hn gmeas hne hdown ha hk hsum hODE
  have hqt := quantile_tendsto_bot himage hmono hdown hQ
  have hraw0 : Tendsto (fun t => g (q t)) (𝓝[>] (0:ℝ)) (𝓝 0) := hgt.comp hqt
  let V := fun t => w*(1-score a k q t)
  have hSc : ContinuousOn (score a k q) unitOpen := by
    have h := (score_continuousOn_support hopen ha hk hsum).comp hqc (fun t ht => (hQ t ht).1)
    convert h using 1
  have hVc : ContinuousOn V unitOpen := continuousOn_const.mul (continuousOn_const.sub hSc)
  have hVm : Measurable V := measurable_const.mul (measurable_const.sub (score_measurable a k hqm ha))
  have hsi := score_integrable hqm ha hAi hmA hm (fun t ht => hsum _ (hQ t ht).1)
  have hVi : IntegrableOn V unitOpen := ((integrable_const (1:ℝ)).sub hsi).const_mul w
  have hVI : IntervalIntegrable V volume 0 1 :=
    (intervalIntegrable_iff_integrableOn_Ioo_of_le (by norm_num : (0:ℝ) ≤ 1)).2 hVi
  let A := fun t => ∫ y in (0:ℝ)..t, V y
  have hAc : ContinuousOn A unitClosed := by
    have h := intervalIntegral.continuousOn_primitive_interval' hVI (a := (0:ℝ)) left_mem_uIcc
    simpa [unitClosed,uIcc_of_le (show (0:ℝ) ≤ 1 by norm_num)] using h
  have hA0 : A 0 = 0 := by simp [A]
  have hAd (t : ℝ) (ht : t ∈ unitOpen) : HasDerivAt A (V t) t := by
    have hiT : IntervalIntegrable V volume 0 t := hVI.mono_set (by
      rw [uIcc_of_le ht.1.le,uIcc_of_le (show (0:ℝ) ≤ 1 by norm_num)]
      exact Icc_subset_Icc_right ht.2.le)
    exact intervalIntegral.integral_hasDerivAt_right hiT
      hVm.stronglyMeasurable.stronglyMeasurableAtFilter
      (hVc.continuousAt (isOpen_Ioo.mem_nhds ht))
  have hrawD (t : ℝ) (ht : t ∈ unitOpen) : HasDerivAt (fun u => g (q u)) (V t) t :=
    (inverse_density_ODE (A := fun u => g (q u))
      (hqc.continuousAt (isOpen_Ioo.mem_nhds ht))
      (by filter_upwards [isOpen_Ioo.mem_nhds ht] with u hu using (hQ u hu).2)
      (actualCDF_deriv hg hn (hgc.continuousAt (hopen.mem_nhds (hQ t ht).1)))
      (hpos _ (hQ t ht).1) (hODE _ (hQ t ht).1)
      (Filter.Eventually.of_forall (fun _ => rfl))).2
  let D := fun t => g (q t)-A t
  have hDd (t : ℝ) (ht : t ∈ unitOpen) : HasDerivAt D 0 t := by
    simpa only [sub_self] using (hrawD t ht).sub (hAd t ht)
  have hDc : ContinuousOn D unitOpen := fun t ht => (hDd t ht).continuousAt.continuousWithinAt
  have hDi : DifferentiableOn ℝ D (interior unitOpen) := by
    rw [isOpen_Ioo.interior_eq]
    exact fun t ht => (hDd t ht).differentiableAt.differentiableWithinAt
  have hDz : ∀ t ∈ interior unitOpen, deriv D t = 0 := by
    rw [isOpen_Ioo.interior_eq]
    exact fun t ht => (hDd t ht).deriv
  have hmon := monotoneOn_of_deriv_nonneg (convex_Ioo _ _) hDc hDi (fun t ht => (hDz t ht).ge)
  have hant := antitoneOn_of_deriv_nonpos (convex_Ioo _ _) hDc hDi (fun t ht => (hDz t ht).le)
  have hDconst (t u : ℝ) (ht : t ∈ unitOpen) (hu : u ∈ unitOpen) : D t = D u := by
    rcases le_total t u with h | h
    · exact le_antisymm (hmon ht hu h) (hant ht hu h)
    · exact le_antisymm (hant hu ht h) (hmon hu ht h)
  have hAt0 : Tendsto A (𝓝[>] (0:ℝ)) (𝓝 0) := by
    have hh := (hAc (0:ℝ) (by norm_num [unitClosed])).tendsto
    rw [hA0] at hh
    apply hh.mono_left
    apply le_inf nhdsWithin_le_nhds
    exact le_principal_iff.mpr (mem_of_superset (Ioo_mem_nhdsGT (show (0:ℝ)<1 by norm_num))
      (fun t ht => ⟨ht.1.le,ht.2.le⟩))
  have hDt0 : Tendsto D (𝓝[>] (0:ℝ)) (𝓝 0) := by simpa [D] using hraw0.sub hAt0
  have hDz' (t : ℝ) (ht : t ∈ unitOpen) : D t = 0 := by
    have hconst : D =ᶠ[𝓝[>] (0:ℝ)] (fun _ => D t) := by
      filter_upwards [Ioo_mem_nhdsGT (show (0:ℝ)<1 by norm_num)] with u hu
      exact hDconst u t hu ht
    exact tendsto_nhds_unique (tendsto_const_nhds.congr' hconst.symm) hDt0
  exact ⟨A,hAc,hA0,fun t ht => (sub_eq_zero.mp (hDz' t ht)).symm⟩

theorem score_summable_from_moments {ι : Type*} [Countable ι] {a k m : ι → ℝ}
    {g : ℝ → ℝ} {s : Set ℝ}
    (hg : Integrable g) (hn : ∀ y, 0 ≤ g y) (h1 : ∫ y, g y = 1)
    (hopen : IsOpen s) (hconv : Convex ℝ s)
    (hdown : ∀ ⦃x y : ℝ⦄, x ≤ y → y ∈ s → x ∈ s)
    (hpos : ∀ y ∈ s, 0 < g y) (hzero : ∀ y ∉ s, g y = 0)
    (hc : ContinuousOn g s) (ha : ∀ i, 0 ≤ a i) (hk : ∀ i, 0 ≤ k i)
    (hAi : ∀ i, Integrable (powerTerm (a i) (k i) id) (densityLaw g))
    (hmA : ∀ i, (∫ y, powerTerm (a i) (k i) id y ∂(densityLaw g)) = m i)
    (hm : Summable m) :
    ∀ y ∈ s, Summable fun i => powerTerm (a i) (k i) id y := by
  letI := densityLaw_probability hg hn h1
  obtain ⟨_,himage,_⟩ := cdf_support_range hg hn h1 hopen hconv hdown hpos hzero hc
  intro y hy
  have hFy : actualCDF g y ∈ unitOpen := by rw [← himage]; exact ⟨y,hy,rfl⟩
  let p := (densityLaw g).real (Ioi y)
  have hp : 0 < p := by
    have he := measureReal_add_measureReal_compl (μ := densityLaw g) (s := Iic y) measurableSet_Iic
    rw [compl_Iic,probReal_univ] at he
    change actualCDF g y + p = 1 at he
    linarith [hFy.2]
  have hbound (i : ι) : powerTerm (a i) (k i) id y ≤ m i / p := by
    apply (le_div_iff₀ hp).2
    calc
      powerTerm (a i) (k i) id y * p = ∫ x in Ioi y,
          powerTerm (a i) (k i) id y ∂(densityLaw g) := by
          rw [setIntegral_const]
          simp [p,smul_eq_mul,mul_comm]
      _ ≤ ∫ x in Ioi y, powerTerm (a i) (k i) id x ∂(densityLaw g) :=
        setIntegral_mono_on (integrableOn_const (by finiteness)) (hAi i).integrableOn
          measurableSet_Ioi (fun x hx => powerTerm_monotone (ha i) (hk i) hx.le)
      _ ≤ ∫ x, powerTerm (a i) (k i) id x ∂(densityLaw g) :=
        setIntegral_le_integral (hAi i) (Filter.Eventually.of_forall (power_nonneg (ha i) id))
      _ = m i := hmA i
  exact Summable.of_nonneg_of_le (fun i => power_nonneg (ha i) id y) hbound (hm.div_const p)

structure PositiveLogDensity {ι : Type*} [Countable ι] (a k m : ι → ℝ) (w : ℝ) where
  g : ℝ → ℝ
  supportSet : Set ℝ
  integrable : Integrable g
  nonneg : ∀ y, 0 ≤ g y
  total : ∫ y, g y = 1
  openSupport : IsOpen supportSet
  convexSupport : Convex ℝ supportSet
  downward : ∀ ⦃x y : ℝ⦄, x ≤ y → y ∈ supportSet → x ∈ supportSet
  positive : ∀ y ∈ supportSet, 0 < g y
  zeroOutside : ∀ y ∉ supportSet, g y = 0
  ode : ∀ y ∈ supportSet, HasDerivAt g (w*(1-score a k id y)*g y) y
  momentIntegrable : ∀ i, Integrable (powerTerm (a i) (k i) id) (densityLaw g)
  moment : ∀ i, (∫ y, powerTerm (a i) (k i) id y ∂(densityLaw g)) = m i

/-- Automatically derive every quantile, summability and endpoint-extension hypothesis
from an actual normalized log-density on a left-unbounded open interval, with its
score ODE and its finite weighted exponential moments. -/
theorem realize_logDensity {ι : Type*} [Countable ι] {a k m : ι → ℝ} {w : ℝ}
    (d : PositiveLogDensity a k m w) (ha : ∀ i, 0 ≤ a i) (hk : ∀ i, 0 ≤ k i)
    (hw : 0 < w) (hm : Summable m) :
    ∃ q A : ℝ → ℝ,
      Measurable q ∧ ContinuousOn q unitOpen ∧
      Measure.map q unitMeasure = densityLaw d.g ∧
      (∀ t ∈ unitOpen, q t ∈ d.supportSet ∧ actualCDF d.g (q t) = t) ∧
      ContinuousOn A unitClosed ∧ A 0 = 0 ∧
      (∀ t ∈ unitOpen, A t = d.g (q t)) ∧
      (∀ t ∈ unitOpen, Summable fun i => powerTerm (a i) (k i) q t) ∧
      ContinuousOn (score a k q) unitOpen := by
  have hc : ContinuousOn d.g d.supportSet :=
    fun y hy => (d.ode y hy).continuousAt.continuousWithinAt
  have hgm : Measurable d.g := by
    classical
    have hh := hc.measurable_piecewise (g := fun _ => (0:ℝ))
      continuous_const.continuousOn d.openSupport.measurableSet
    convert hh using 1
    funext y
    by_cases hy : y ∈ d.supportSet
    · simp [Set.piecewise,hy]
    · simp [Set.piecewise,hy,d.zeroOutside y hy]
  have hS := score_summable_from_moments d.integrable d.nonneg d.total
    d.openSupport d.convexSupport d.downward d.positive d.zeroOutside hc ha hk
    d.momentIntegrable d.moment hm
  obtain ⟨q,hqm,hqc,hmap,hQ⟩ := realize_quantile d.integrable d.nonneg d.total
    d.openSupport d.convexSupport d.downward d.positive d.zeroOutside hc
  have hAi (i : ι) : Integrable (powerTerm (a i) (k i) q) unitMeasure := by
    have hh := d.momentIntegrable i
    rw [← hmap] at hh
    exact hh.comp_aemeasurable hqm.aemeasurable
  have hmA (i : ι) : (∫ t, powerTerm (a i) (k i) q t ∂unitMeasure) = m i := by
    rw [← d.moment i,← hmap,integral_map hqm.aemeasurable
      (powerTerm_measurable measurable_id _ _).aestronglyMeasurable]
    rfl
  obtain ⟨A,hAc,hA0,hAeq⟩ := endpoint_density_extension hqm hqc d.integrable
    d.nonneg d.total hgm d.openSupport d.convexSupport d.downward d.positive d.zeroOutside
    ha hk hw hS d.ode hQ hAi hmA hm
  exact ⟨q,A,hqm,hqc,hmap,hQ,hAc,hA0,hAeq,
    fun t ht => hS _ (hQ t ht).1,
    (score_continuousOn_support d.openSupport ha hk hS).comp hqc (fun t ht => (hQ t ht).1)⟩

/-- Full scale-uniqueness for the normalized densities satisfying the score ODE
and actual common weighted moments. All quantile and endpoint facts are now derived,
and no pointwise summability or score continuity hypothesis remains. -/
theorem densityLaw_scale_unique {ι : Type*} [Countable ι] {a b k m : ι → ℝ} {w : ℝ}
    (da : PositiveLogDensity a k m w) (db : PositiveLogDensity b k m w)
    (ha : ∀ i, 0 < a i) (hb : ∀ i, 0 < b i) (hk : ∀ i, 0 < k i)
    (hw : 0 < w) (hm : Summable m) :
    ∃ c > (0:ℝ), Measure.map Real.exp (densityLaw db.g) =
      Measure.map (fun x => c*x) (Measure.map Real.exp (densityLaw da.g)) := by
  obtain ⟨q,A,hqm,hqc,hmapA,hQ,hAc,hA0,hAeq,hSA,hUc⟩ :=
    realize_logDensity da (fun i => (ha i).le) (fun i => (hk i).le) hw hm
  obtain ⟨r,B,hrm,hrc,hmapB,hR,hBc,hB0,hBeq,hSB,hVc⟩ :=
    realize_logDensity db (fun i => (hb i).le) (fun i => (hk i).le) hw hm
  have hga : ContinuousOn da.g da.supportSet :=
    fun y hy => (da.ode y hy).continuousAt.continuousWithinAt
  have hgb : ContinuousOn db.g db.supportSet :=
    fun y hy => (db.ode y hy).continuousAt.continuousWithinAt
  rw [← hmapA,← hmapB,Measure.map_map Real.continuous_exp.measurable hqm,
    Measure.map_map Real.continuous_exp.measurable hrm]
  apply logDensity_scale_unique (A := A) (B := B) (ga := da.g) (gb := db.g) hw hqm hrm hqc hrc ha hb hk
  · simpa [hmapA] using da.momentIntegrable
  · simpa [hmapB] using db.momentIntegrable
  · simpa [hmapA] using da.moment
  · simpa [hmapB] using db.moment
  · exact hm
  · exact hSA
  · exact hSB
  · intro t ht
    rw [hmapA]
    exact (hQ t ht).2
  · intro t ht
    rw [hmapB]
    exact (hR t ht).2
  · intro t ht
    rw [hmapA]
    exact actualCDF_deriv da.integrable da.nonneg
      (hga.continuousAt (da.openSupport.mem_nhds (hQ t ht).1))
  · intro t ht
    rw [hmapB]
    exact actualCDF_deriv db.integrable db.nonneg
      (hgb.continuousAt (db.openSupport.mem_nhds (hR t ht).1))
  · exact fun t ht => da.ode (q t) (hQ t ht).1
  · exact fun t ht => db.ode (r t) (hR t ht).1
  · exact fun t ht => da.positive (q t) (hQ t ht).1
  · exact fun t ht => db.positive (r t) (hR t ht).1
  · exact hAeq
  · exact hBeq
  · exact hAc
  · exact hBc
  · exact hA0
  · exact hB0
  · exact hUc
  · exact hVc

#print axioms densityLaw_apply
#print axioms densityLaw_probability
#print axioms actualCDF_eq_integral
#print axioms actualCDF_continuous
#print axioms actualCDF_deriv
#print axioms actualCDF_eq_cdf
#print axioms cdf_support_range
#print axioms realize_quantile
#print axioms powerTerm_monotone
#print axioms score_continuousOn_support
#print axioms left_density_zero
#print axioms quantile_tendsto_bot
#print axioms endpoint_density_extension
#print axioms score_summable_from_moments
#print axioms realize_logDensity
#print axioms densityLaw_scale_unique

end PowerBiasRealization

