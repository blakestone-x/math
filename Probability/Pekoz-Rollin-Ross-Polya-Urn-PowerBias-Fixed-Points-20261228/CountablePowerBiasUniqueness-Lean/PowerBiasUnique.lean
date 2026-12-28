import Mathlib.Analysis.SpecialFunctions.Trigonometric.ArctanDeriv
import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.FieldSimp
import Mathlib.Analysis.Calculus.Deriv.Inverse

open MeasureTheory Set Filter
open scoped Topology BigOperators ENNReal

noncomputable section
set_option maxHeartbeats 1000000
namespace PowerBiasUnique

abbrev unitOpen : Set ℝ := Ioo 0 1
abbrev unitClosed : Set ℝ := Icc 0 1
abbrev unitMeasure : Measure ℝ := volume.restrict unitOpen

def powerTerm (a k : ℝ) (q : ℝ → ℝ) (t : ℝ) : ℝ :=
  a * Real.exp (k * q t)

def displacement (q r : ℝ → ℝ) (t : ℝ) : ℝ := r t - q t

def test (q r : ℝ → ℝ) (t : ℝ) : ℝ :=
  Real.arctan (displacement q r t)

theorem abs_arctan_bound (x : ℝ) : |Real.arctan x| ≤ Real.pi / 2 := by
  rw [abs_le]
  constructor
  · have h := Real.arctan_lt_pi_div_two (-x)
    rw [Real.arctan_neg] at h
    linarith
  · exact (Real.arctan_lt_pi_div_two x).le

theorem test_measurable {q r : ℝ → ℝ} (hq : Measurable q) (hr : Measurable r) :
    Measurable (test q r) :=
  Real.continuous_arctan.measurable.comp (hr.sub hq)

theorem power_nonneg {a k : ℝ} (ha : 0 ≤ a) (q : ℝ → ℝ) (t : ℝ) :
    0 ≤ powerTerm a k q t :=
  mul_nonneg ha (Real.exp_pos _).le

theorem powerTerm_measurable {q : ℝ → ℝ} (hq : Measurable q) (a k : ℝ) :
    Measurable (powerTerm a k q) :=
  measurable_const.mul (Real.continuous_exp.measurable.comp (measurable_const.mul hq))

theorem centered_pointwise {a b k : ℝ} (ha : 0 < a) (hb : 0 < b) (hk : 0 < k)
    (q r : ℝ → ℝ) (t : ℝ) :
    0 ≤ (powerTerm b k r t - powerTerm a k q t) *
      (test q r t - Real.arctan ((Real.log a - Real.log b) / k)) := by
  let c := (Real.log a - Real.log b) / k
  have hc : k * c = Real.log a - Real.log b := by
    dsimp [c]
    field_simp
  have hA : powerTerm a k q t = Real.exp (Real.log a + k * q t) := by
    rw [Real.exp_add, Real.exp_log ha]; rfl
  have hB : powerTerm b k r t = Real.exp (Real.log b + k * r t) := by
    rw [Real.exp_add, Real.exp_log hb]; rfl
  rcases le_total c (displacement q r t) with h | h
  · apply mul_nonneg
    · rw [sub_nonneg, hA, hB, Real.exp_le_exp]
      have := mul_le_mul_of_nonneg_left h hk.le
      simp [displacement] at this
      nlinarith
    · exact sub_nonneg.mpr (Real.arctan_mono h)
  · apply mul_nonneg_of_nonpos_of_nonpos
    · rw [sub_nonpos, hA, hB, Real.exp_le_exp]
      have := mul_le_mul_of_nonneg_left h hk.le
      simp [displacement] at this
      nlinarith
    · exact sub_nonpos.mpr (Real.arctan_mono h)

theorem integral_pair_nonneg {a b k : ℝ} (ha : 0 < a) (hb : 0 < b) (hk : 0 < k)
    {q r : ℝ → ℝ} (hq : Measurable q) (hr : Measurable r)
    (hA : Integrable (powerTerm a k q) unitMeasure)
    (hB : Integrable (powerTerm b k r) unitMeasure)
    (hm : (∫t, powerTerm a k q t ∂unitMeasure) =
      ∫t, powerTerm b k r t ∂unitMeasure) :
    0 ≤ ∫t, (powerTerm b k r t - powerTerm a k q t) * test q r t ∂unitMeasure := by
  let f := fun t => powerTerm b k r t - powerTerm a k q t
  let c := Real.arctan ((Real.log a - Real.log b) / k)
  have hf : Integrable f unitMeasure := hB.sub hA
  have htest : Integrable (fun t => f t * test q r t) unitMeasure := by
    apply Integrable.mono' (hf.norm.mul_const (Real.pi / 2))
    · exact (hf.aestronglyMeasurable.mul (test_measurable hq hr).aestronglyMeasurable)
    · exact Filter.Eventually.of_forall fun t => by
        rw [Real.norm_eq_abs, abs_mul]
        exact mul_le_mul_of_nonneg_left (abs_arctan_bound _) (abs_nonneg _)
  have hh : Integrable (fun t => f t * c) unitMeasure := hf.mul_const c
  have hzero : ∫t, f t ∂unitMeasure = 0 := by
    unfold f
    rw [integral_sub hB hA, hm, sub_self]
  have h0 : 0 ≤ ∫t, f t * (test q r t - c) ∂unitMeasure :=
    integral_nonneg (centered_pointwise ha hb hk q r)
  simp only [mul_sub] at h0
  rw [integral_sub htest hh, integral_mul_const, hzero, zero_mul, sub_zero] at h0
  exact h0

theorem test_product_continuousOn {u q r : ℝ → ℝ}
    (hu : ContinuousOn u unitClosed) (hq : ContinuousOn q unitOpen)
    (hr : ContinuousOn r unitOpen) (h0 : u 0 = 0) (h1 : u 1 = 0) :
    ContinuousOn (fun t => u t * test q r t) unitClosed := by
  intro t ht
  by_cases hi : t ∈ unitOpen
  · have hq' : ContinuousAt q t := hq.continuousAt (isOpen_Ioo.mem_nhds hi)
    have hr' : ContinuousAt r t := hr.continuousAt (isOpen_Ioo.mem_nhds hi)
    apply (hu t ht).mul
    exact (Real.continuous_arctan.continuousAt.comp (hr'.sub hq')).continuousWithinAt
  · have hz : u t = 0 := by
      rcases eq_or_lt_of_le ht.1 with e | e
      · simpa [← e] using h0
      rcases eq_or_lt_of_le ht.2 with e' | e'
      · simpa [e'] using h1
      exact (hi ⟨e,e'⟩).elim
    rw [ContinuousWithinAt, show u t * test q r t = 0 by rw [hz, zero_mul]]
    apply squeeze_zero_norm (a := fun x => ‖u x‖ * (Real.pi / 2))
    · intro x
      rw [norm_mul, Real.norm_eq_abs (test q r x)]
      exact mul_le_mul_of_nonneg_left (abs_arctan_bound _) (norm_nonneg _)
    · have h := ((hu t ht).norm.tendsto).mul (tendsto_const_nhds (x := Real.pi / 2))
      simpa [hz] using h

theorem quantile_derivative {q r : ℝ → ℝ} {A B t : ℝ}
    (hq : HasDerivAt q A⁻¹ t) (hr : HasDerivAt r B⁻¹ t)
    (hA : 0 < A) (hB : 0 < B) :
    HasDerivAt (test q r)
      ((-(B - A) / (A * B)) / (1 + displacement q r t ^ 2)) t := by
  have h := (Real.hasDerivAt_arctan (displacement q r t)).comp t (hr.sub hq)
  convert h using 1
  field_simp
  ring

theorem quantile_product_deriv {q r A B : ℝ → ℝ} {t w U V : ℝ}
    (hq : HasDerivAt q (A t)⁻¹ t) (hr : HasDerivAt r (B t)⁻¹ t)
    (hA : HasDerivAt A (w*(1-U)) t) (hB : HasDerivAt B (w*(1-V)) t)
    (hAp : 0 < A t) (hBp : 0 < B t) :
    HasDerivAt (fun s => (B s-A s)*test q r s)
      (-w*((V-U)*test q r t) -
        (B t-A t)^2 / (A t * B t * (1+displacement q r t ^ 2))) t := by
  have h := (hB.sub hA).mul (quantile_derivative hq hr hAp hBp)
  convert h using 1
  have hp : 0 < 1 + displacement q r t ^ 2 := by positivity
  simp only [Pi.sub_apply]
  field_simp
  ring

/-- The actual reciprocal-quantile differential identities imply scale uniqueness once
the exponential-moment sign is established. A bounded smooth arctangent test replaces
clipping; its derivative is strictly positive at every finite displacement. -/
theorem quantile_rigidity {q r A B U V : ℝ → ℝ} {w : ℝ} (hw : 0 < w)
    (hq : ∀ t ∈ unitOpen, HasDerivAt q (A t)⁻¹ t)
    (hr : ∀ t ∈ unitOpen, HasDerivAt r (B t)⁻¹ t)
    (hA : ∀ t ∈ unitOpen, HasDerivAt A (w*(1-U t)) t)
    (hB : ∀ t ∈ unitOpen, HasDerivAt B (w*(1-V t)) t)
    (hAp : ∀ t ∈ unitOpen, 0 < A t) (hBp : ∀ t ∈ unitOpen, 0 < B t)
    (hAc : ContinuousOn A unitClosed) (hBc : ContinuousOn B unitClosed)
    (h0 : A 0 = B 0) (h1 : A 1 = B 1)
    (hUc : ContinuousOn U unitOpen) (hVc : ContinuousOn V unitOpen)
    (hUm : Measurable U) (hVm : Measurable V)
    (hqm : Measurable q) (hrm : Measurable r)
    (hi : IntegrableOn (fun t => (V t-U t)*test q r t) unitOpen)
    (hs : 0 ≤ ∫t in unitOpen, (V t-U t)*test q r t) :
    (∀ t ∈ unitOpen, A t = B t) ∧ ∃ c : ℝ, ∀ t ∈ unitOpen, r t = q t + c := by
  let J := fun t => (V t-U t)*test q r t
  let P := fun t => (B t-A t)*test q r t
  let F := fun t => P t + w*(∫ s in (0:ℝ)..t, J s)
  have hi' : IntegrableOn J unitClosed :=
    (integrableOn_Icc_iff_integrableOn_Ioo).2 hi
  have hII : IntervalIntegrable J volume 0 1 :=
    (intervalIntegrable_iff_integrableOn_Icc_of_le (by norm_num)).2 hi'
  have hJm : Measurable J := (hVm.sub hUm).mul (test_measurable hqm hrm)
  have hqc : ContinuousOn q unitOpen := fun t ht => (hq t ht).continuousAt.continuousWithinAt
  have hrc : ContinuousOn r unitOpen := fun t ht => (hr t ht).continuousAt.continuousWithinAt
  have hJc : ContinuousOn J unitOpen := (hVc.sub hUc).mul
    (Real.continuous_arctan.comp_continuousOn (hrc.sub hqc))
  have hPc : ContinuousOn P unitClosed :=
    test_product_continuousOn (hBc.sub hAc) hqc hrc (by simp [h0]) (by simp [h1])
  have hFc : ContinuousOn F unitClosed := by
    apply hPc.add (continuousOn_const.mul _)
    have h := intervalIntegral.continuousOn_primitive_interval' hII (a := (0:ℝ)) left_mem_uIcc
    simpa [unitClosed, uIcc_of_le (show (0:ℝ) ≤ 1 by norm_num)] using h
  have hFd (t : ℝ) (ht : t ∈ unitOpen) :
      HasDerivAt F (-(B t-A t)^2 / (A t * B t * (1+displacement q r t ^ 2))) t := by
    have hD := quantile_product_deriv (hq t ht) (hr t ht) (hA t ht) (hB t ht)
      (hAp t ht) (hBp t ht)
    have hiT : IntervalIntegrable J volume 0 t :=
      hII.mono_set (by
        rw [uIcc_of_le ht.1.le, uIcc_of_le (show (0:ℝ) ≤ 1 by norm_num)]
        exact Icc_subset_Icc_right ht.2.le)
    have hI := intervalIntegral.integral_hasDerivAt_right hiT
      hJm.stronglyMeasurable.stronglyMeasurableAtFilter
      (hJc.continuousAt (isOpen_Ioo.mem_nhds ht))
    have hh := hD.add (hI.const_mul w)
    convert hh using 1
    dsimp [J]
    ring
  have hAnti : AntitoneOn F unitClosed := by
    apply antitoneOn_of_deriv_nonpos (convex_Icc _ _) hFc
    · intro t ht
      change t ∈ interior (Icc (0:ℝ) 1) at ht
      rw [interior_Icc] at ht
      exact (hFd t ht).differentiableAt.differentiableWithinAt
    · intro t ht
      change t ∈ interior (Icc (0:ℝ) 1) at ht
      rw [interior_Icc] at ht
      rw [(hFd t ht).deriv]
      have ha := hAp t ht
      have hb := hBp t ht
      exact div_nonpos_of_nonpos_of_nonneg (neg_nonpos.mpr (sq_nonneg _)) (by positivity)
  have hF0 : F 0 = 0 := by simp [F,P,h0]
  have hF1 : F 1 = w * (∫t in unitOpen, J t) := by
    simp only [F,P,h1,sub_self,zero_mul,zero_add]
    rw [intervalIntegral.integral_of_le (by norm_num : (0:ℝ) ≤ 1),
      integral_Ioc_eq_integral_Ioo]
  have h1nonneg : 0 ≤ F 1 := by rw [hF1]; exact mul_nonneg hw.le hs
  have hFz (t : ℝ) (ht : t ∈ unitClosed) : F t = 0 := by
    have hlow := hAnti (show (0:ℝ) ∈ unitClosed by norm_num [unitClosed]) ht ht.1
    have hhigh := hAnti ht (show (1:ℝ) ∈ unitClosed by norm_num [unitClosed]) ht.2
    linarith
  have hEq (t : ℝ) (ht : t ∈ unitOpen) : A t = B t := by
    have hloc : F =ᶠ[𝓝 t] (fun _ => (0:ℝ)) := by
      filter_upwards [isOpen_Ioo.mem_nhds ht] with y hy
      exact hFz y ⟨hy.1.le,hy.2.le⟩
    have hzero : HasDerivAt F 0 t := (hasDerivAt_const t (0:ℝ)).congr_of_eventuallyEq hloc
    have hh := (hFd t ht).unique hzero
    have hpos : 0 < A t*B t*(1+displacement q r t^2) := by
      have := hAp t ht
      have := hBp t ht
      positivity
    have hx : -(B t-A t)^2 = 0 := (div_eq_zero_iff.mp hh).resolve_right hpos.ne'
    have hx' : (B t-A t)^2 = 0 := neg_eq_zero.mp hx
    exact (sub_eq_zero.mp (eq_zero_of_pow_eq_zero hx')).symm
  refine ⟨hEq, ?_⟩
  let d := displacement q r
  have hd (t : ℝ) (ht : t ∈ unitOpen) : HasDerivAt d 0 t := by
    have hh := (hr t ht).sub (hq t ht)
    simpa [d,displacement,hEq t ht] using hh
  have hDconst (t s : ℝ) (ht : t ∈ unitOpen) (hs' : s ∈ unitOpen) : d t = d s := by
    have hc : ContinuousOn d unitOpen := fun x hx => (hd x hx).continuousAt.continuousWithinAt
    have hdi : DifferentiableOn ℝ d (interior unitOpen) := by
      rw [isOpen_Ioo.interior_eq]
      exact fun x hx => (hd x hx).differentiableAt.differentiableWithinAt
    have hD0 : ∀ x ∈ interior unitOpen, deriv d x = 0 := by
      rw [isOpen_Ioo.interior_eq]
      exact fun x hx => (hd x hx).deriv
    have hmon := monotoneOn_of_deriv_nonneg (convex_Ioo _ _) hc hdi
      (fun x hx => (hD0 x hx).ge)
    have hant := antitoneOn_of_deriv_nonpos (convex_Ioo _ _) hc hdi
      (fun x hx => (hD0 x hx).le)
    rcases le_total t s with h | h
    · exact le_antisymm (hmon ht hs' h) (hant ht hs' h)
    · exact le_antisymm (hant hs' ht h) (hmon hs' ht h)
  refine ⟨d (1/2), fun t ht => ?_⟩
  have hh := hDconst t (1/2) ht (by norm_num [unitOpen])
  dsimp [d,displacement] at hh ⊢
  linarith

def score {ι : Type*} (a k : ι → ℝ) (q : ℝ → ℝ) (t : ℝ) : ℝ :=
  ∑' i, powerTerm (a i) (k i) q t

theorem score_measurable {ι : Type*} [Countable ι] (a k : ι → ℝ)
    {q : ℝ → ℝ} (hq : Measurable q) (ha : ∀ i, 0 ≤ a i) : Measurable (score a k q) := by
  have h := (Measurable.nnreal_tsum (fun i => (powerTerm_measurable hq (a i) (k i)).real_toNNReal)).coe_nnreal_real
  convert h using 1
  ext t
  rw [NNReal.coe_tsum]
  apply tsum_congr
  intro i
  exact (Real.coe_toNNReal _ (power_nonneg (ha i) q t)).symm

theorem score_integrable {ι : Type*} [Countable ι] {a k m : ι → ℝ}
    {q : ℝ → ℝ} (hq : Measurable q) (ha : ∀ i, 0 ≤ a i)
    (hi : ∀ i, Integrable (powerTerm (a i) (k i) q) unitMeasure)
    (hm : ∀ i, (∫ t, powerTerm (a i) (k i) q t ∂unitMeasure) = m i)
    (hs : Summable m)
    (hS : ∀ t ∈ unitOpen, Summable fun i => powerTerm (a i) (k i) q t) :
    Integrable (score a k q) unitMeasure := by
  have hN (t : ℝ) : 0 ≤ score a k q t := tsum_nonneg (fun i => power_nonneg (ha i) q t)
  refine ⟨(score_measurable a k hq ha).aestronglyMeasurable, ?_⟩
  rw [hasFiniteIntegral_iff_ofReal (Filter.Eventually.of_forall hN)]
  calc
    (∫⁻ t, ENNReal.ofReal (score a k q t) ∂unitMeasure)
      = ∫⁻ t, ∑' i, ENNReal.ofReal (powerTerm (a i) (k i) q t) ∂unitMeasure := by
          apply lintegral_congr_ae
          filter_upwards [ae_restrict_mem (μ := volume) (s := unitOpen) measurableSet_Ioo] with t ht
          exact ENNReal.ofReal_tsum_of_nonneg (fun i => power_nonneg (ha i) q t) (hS t ht)
    _ = ∑' i, ∫⁻ t, ENNReal.ofReal (powerTerm (a i) (k i) q t) ∂unitMeasure := by
          rw [lintegral_tsum (fun i => ((powerTerm_measurable hq _ _).ennreal_ofReal).aemeasurable)]
    _ = ∑' i, ENNReal.ofReal (m i) := by
          congr 1
          funext i
          rw [← hm i, ofReal_integral_eq_lintegral_ofReal (hi i)
            (Filter.Eventually.of_forall (power_nonneg (ha i) q))]
    _ < ∞ := hs.tsum_ofReal_lt_top

theorem score_test_sign {ι : Type*} [Countable ι] {a b k m : ι → ℝ}
    {q r : ℝ → ℝ} (hq : Measurable q) (hr : Measurable r)
    (ha : ∀ i, 0 < a i) (hb : ∀ i, 0 < b i) (hk : ∀ i, 0 < k i)
    (hA : ∀ i, Integrable (powerTerm (a i) (k i) q) unitMeasure)
    (hB : ∀ i, Integrable (powerTerm (b i) (k i) r) unitMeasure)
    (hmA : ∀ i, (∫ t, powerTerm (a i) (k i) q t ∂unitMeasure) = m i)
    (hmB : ∀ i, (∫ t, powerTerm (b i) (k i) r t ∂unitMeasure) = m i)
    (hm : Summable m)
    (hSA : ∀ t ∈ unitOpen, Summable fun i => powerTerm (a i) (k i) q t)
    (hSB : ∀ t ∈ unitOpen, Summable fun i => powerTerm (b i) (k i) r t) :
    IntegrableOn (fun t => (score b k r t-score a k q t)*test q r t) unitOpen ∧
      0 ≤ ∫ t in unitOpen, (score b k r t-score a k q t)*test q r t := by
  let f i := fun t => (powerTerm (b i) (k i) r t-powerTerm (a i) (k i) q t)*test q r t
  let J := fun t => (score b k r t-score a k q t)*test q r t
  have hA' := score_integrable hq (fun i => (ha i).le) hA hmA hm hSA
  have hB' := score_integrable hr (fun i => (hb i).le) hB hmB hm hSB
  have hTest := (test_measurable hq hr).aestronglyMeasurable (μ := unitMeasure)
  have hBound (x y t : ℝ) : ‖(x-y)*test q r t‖ ≤ (‖x‖+‖y‖)*(Real.pi/2) := by
    rw [norm_mul, Real.norm_eq_abs (test q r t)]
    exact mul_le_mul (norm_sub_le _ _) (abs_arctan_bound _) (abs_nonneg _) (by positivity)
  have hFi (i : ι) : Integrable (f i) unitMeasure := by
    apply Integrable.mono' (((hB i).norm.add (hA i).norm).mul_const (Real.pi/2))
    · exact ((hB i).aestronglyMeasurable.sub (hA i).aestronglyMeasurable).mul hTest
    · exact Filter.Eventually.of_forall fun t => hBound _ _ t
  have hJi : Integrable J unitMeasure := by
    apply Integrable.mono' ((hB'.norm.add hA'.norm).mul_const (Real.pi/2))
    · exact (hB'.aestronglyMeasurable.sub hA'.aestronglyMeasurable).mul hTest
    · exact Filter.Eventually.of_forall fun t => hBound _ _ t
  refine ⟨hJi, ?_⟩
  have hIntBound (i : ι) : (∫ t, ‖f i t‖ ∂unitMeasure) ≤
      (m i+m i)*(Real.pi/2) := by
    calc
      _ ≤ ∫ t, (‖powerTerm (b i) (k i) r t‖+‖powerTerm (a i) (k i) q t‖)*
          (Real.pi/2) ∂unitMeasure := integral_mono (hFi i).norm
            (((hB i).norm.add (hA i).norm).mul_const _) (fun t => hBound _ _ t)
      _ = _ := by
        simp_rw [Real.norm_eq_abs, abs_of_nonneg (power_nonneg (hb i).le r _),
          abs_of_nonneg (power_nonneg (ha i).le q _)]
        rw [integral_mul_const, integral_add (hB i) (hA i),hmA,hmB]
  have hsum : Summable fun i => ∫ t, ‖f i t‖ ∂unitMeasure :=
    Summable.of_nonneg_of_le (fun i => integral_nonneg (fun _ => norm_nonneg _))
      hIntBound ((hm.add hm).mul_right (Real.pi/2))
  have hEq : J =ᵐ[unitMeasure] fun t => ∑' i, f i t := by
    filter_upwards [ae_restrict_mem (μ := volume) (s := unitOpen) measurableSet_Ioo] with t ht
    dsimp [J,f,score]
    rw [← ((hSB t ht).hasSum.sub (hSA t ht).hasSum).tsum_eq, tsum_mul_right]
  change 0 ≤ ∫t, J t ∂unitMeasure
  rw [integral_congr_ae hEq, ← integral_tsum_of_summable_integral_norm hFi hsum]
  exact tsum_nonneg (fun i => integral_pair_nonneg (ha i) (hb i) (hk i)
    hq hr (hA i) (hB i) ((hmA i).trans (hmB i).symm))

/-- Countable positive powers, including arbitrary real exponents and finite families.
The densities composed with log quantiles are A,B; the hypotheses are the actual
quantile formulas and matching biased moments. Equal endpoint values allow defective
total mass as well as normalized fixed points. -/
theorem allPowerBias_quantile_unique {ι : Type*} [Countable ι] {a b k m : ι → ℝ}
    {q r A B : ℝ → ℝ} {w : ℝ} (hw : 0 < w)
    (hqm : Measurable q) (hrm : Measurable r)
    (ha : ∀ i, 0 < a i) (hb : ∀ i, 0 < b i) (hk : ∀ i, 0 < k i)
    (hAi : ∀ i, Integrable (powerTerm (a i) (k i) q) unitMeasure)
    (hBi : ∀ i, Integrable (powerTerm (b i) (k i) r) unitMeasure)
    (hmA : ∀ i, (∫ t, powerTerm (a i) (k i) q t ∂unitMeasure) = m i)
    (hmB : ∀ i, (∫ t, powerTerm (b i) (k i) r t ∂unitMeasure) = m i)
    (hm : Summable m)
    (hSA : ∀ t ∈ unitOpen, Summable fun i => powerTerm (a i) (k i) q t)
    (hSB : ∀ t ∈ unitOpen, Summable fun i => powerTerm (b i) (k i) r t)
    (hq : ∀ t ∈ unitOpen, HasDerivAt q (A t)⁻¹ t)
    (hr : ∀ t ∈ unitOpen, HasDerivAt r (B t)⁻¹ t)
    (hA : ∀ t ∈ unitOpen, HasDerivAt A (w*(1-score a k q t)) t)
    (hB : ∀ t ∈ unitOpen, HasDerivAt B (w*(1-score b k r t)) t)
    (hAp : ∀ t ∈ unitOpen, 0 < A t) (hBp : ∀ t ∈ unitOpen, 0 < B t)
    (hAc : ContinuousOn A unitClosed) (hBc : ContinuousOn B unitClosed)
    (h0 : A 0 = B 0) (h1 : A 1 = B 1)
    (hUc : ContinuousOn (score a k q) unitOpen)
    (hVc : ContinuousOn (score b k r) unitOpen) :
    (∀ t ∈ unitOpen, A t = B t) ∧ ∃ c : ℝ, ∀ t ∈ unitOpen,
      Real.exp (r t) = Real.exp c * Real.exp (q t) := by
  obtain ⟨hi,hs⟩ := score_test_sign hqm hrm ha hb hk hAi hBi hmA hmB hm hSA hSB
  obtain ⟨he,c,hc⟩ := quantile_rigidity hw hq hr hA hB hAp hBp hAc hBc
    h0 h1 hUc hVc (score_measurable a k hqm (fun i => (ha i).le)) (score_measurable b k hrm (fun i => (hb i).le)) hqm hrm hi hs
  refine ⟨he,c,fun t ht => ?_⟩
  rw [hc t ht,Real.exp_add,mul_comm]

theorem score_integral {ι : Type*} [Countable ι] {a k m : ι → ℝ}
    {q : ℝ → ℝ} (ha : ∀ i, 0 ≤ a i)
    (hA : ∀ i, Integrable (powerTerm (a i) (k i) q) unitMeasure)
    (hmA : ∀ i, (∫ t, powerTerm (a i) (k i) q t ∂unitMeasure) = m i)
    (hm : Summable m) : (∫ t, score a k q t ∂unitMeasure) = ∑' i, m i := by
  have hs : Summable fun i => ∫ t, ‖powerTerm (a i) (k i) q t‖ ∂unitMeasure := by
    simpa only [Real.norm_eq_abs,abs_of_nonneg (power_nonneg (ha _) q _),hmA] using hm
  unfold score
  rw [← integral_tsum_of_summable_integral_norm hA hs]
  simp_rw [hmA]

theorem quantile_endpoint_identity {ι : Type*} [Countable ι] {a k m : ι → ℝ}
    {q A : ℝ → ℝ} (w : ℝ) (hqm : Measurable q)
    (ha : ∀ i, 0 ≤ a i)
    (hAi : ∀ i, Integrable (powerTerm (a i) (k i) q) unitMeasure)
    (hmA : ∀ i, (∫ t, powerTerm (a i) (k i) q t ∂unitMeasure) = m i)
    (hm : Summable m)
    (hSA : ∀ t ∈ unitOpen, Summable fun i => powerTerm (a i) (k i) q t)
    (hA : ∀ t ∈ unitOpen, HasDerivAt A (w*(1-score a k q t)) t)
    (hAc : ContinuousOn A unitClosed) :
    A 1 - A 0 = w*(1-∑' i,m i) := by
  have hS := score_integrable hqm ha hAi hmA hm hSA
  have hI : Integrable (fun t => w*(1-score a k q t)) unitMeasure :=
    ((integrable_const (1:ℝ)).sub hS).const_mul w
  have hII : IntervalIntegrable (fun t => w*(1-score a k q t)) volume 0 1 :=
    (intervalIntegrable_iff_integrableOn_Ioo_of_le (by norm_num : (0:ℝ) ≤ 1)).2 hI
  rw [← intervalIntegral.integral_eq_sub_of_hasDerivAt_of_le (by norm_num) hAc hA hII,
    intervalIntegral.integral_of_le (by norm_num : (0:ℝ) ≤ 1),integral_Ioc_eq_integral_Ioo]
  change (∫ t, w*(1-score a k q t) ∂unitMeasure) = _
  rw [integral_const_mul,integral_sub (integrable_const _) hS,score_integral ha hAi hmA hm]
  simp [unitMeasure,unitOpen]

/-- Composition and reciprocal derivative for an actual inverse CDF. -/
theorem inverse_density_ODE {ι : Type*} [Countable ι] {a k : ι → ℝ}
    {q CDF g A : ℝ → ℝ} {w t : ℝ}
    (hqc : ContinuousAt q t) (hleft : ∀ᶠ s in 𝓝 t, CDF (q s) = s)
    (hCDF : HasDerivAt CDF (g (q t)) (q t)) (hgpos : 0 < g (q t))
    (hg : HasDerivAt g (w*(1-score a k id (q t))*g (q t)) (q t))
    (hA : ∀ᶠ s in 𝓝 t, A s = g (q s)) :
    HasDerivAt q (A t)⁻¹ t ∧ HasDerivAt A (w*(1-score a k q t)) t := by
  have hAt : A t = g (q t) := hA.self_of_nhds
  have hqd := HasDerivAt.of_local_left_inverse hqc hCDF hgpos.ne' hleft
  refine ⟨by simpa [hAt] using hqd, ?_⟩
  have hAd := (hg.comp t hqd).congr_of_eventuallyEq hA
  convert hAd using 1
  have hsc : score a k id (q t) = score a k q t := rfl
  rw [hsc]
  field_simp


/-- The exact probability-law conclusion: two actual reciprocal quantiles
with the same biased moment vector have laws related by positive scaling.
The two cdfs are defined from the quantile pushforwards, not arbitrary functions.
Density derivative equations and inverse-CDF properties are explicit hypotheses. -/
theorem logDensity_scale_unique {ι : Type*} [Countable ι] {a b k m : ι → ℝ}
    {q r A B ga gb : ℝ → ℝ} {w : ℝ} (hw : 0 < w)
    (hqm : Measurable q) (hrm : Measurable r)
    (hqc : ContinuousOn q unitOpen) (hrc : ContinuousOn r unitOpen)
    (ha : ∀ i, 0 < a i) (hb : ∀ i, 0 < b i) (hk : ∀ i, 0 < k i)
    (hAi : ∀ i, Integrable (powerTerm (a i) (k i) id) (Measure.map q unitMeasure))
    (hBi : ∀ i, Integrable (powerTerm (b i) (k i) id) (Measure.map r unitMeasure))
    (hmA : ∀ i, (∫ y, powerTerm (a i) (k i) id y ∂(Measure.map q unitMeasure)) = m i)
    (hmB : ∀ i, (∫ y, powerTerm (b i) (k i) id y ∂(Measure.map r unitMeasure)) = m i)
    (hm : Summable m)
    (hSA : ∀ t ∈ unitOpen, Summable fun i => powerTerm (a i) (k i) q t)
    (hSB : ∀ t ∈ unitOpen, Summable fun i => powerTerm (b i) (k i) r t)
    (hleftA : ∀ t ∈ unitOpen, ((Measure.map q unitMeasure) (Iic (q t))).toReal = t)
    (hleftB : ∀ t ∈ unitOpen, ((Measure.map r unitMeasure) (Iic (r t))).toReal = t)
    (hCDFa : ∀ t ∈ unitOpen, HasDerivAt
      (fun y => ((Measure.map q unitMeasure) (Iic y)).toReal) (ga (q t)) (q t))
    (hCDFb : ∀ t ∈ unitOpen, HasDerivAt
      (fun y => ((Measure.map r unitMeasure) (Iic y)).toReal) (gb (r t)) (r t))
    (hga : ∀ t ∈ unitOpen, HasDerivAt ga
      (w*(1-score a k id (q t))*ga (q t)) (q t))
    (hgb : ∀ t ∈ unitOpen, HasDerivAt gb
      (w*(1-score b k id (r t))*gb (r t)) (r t))
    (hAp : ∀ t ∈ unitOpen, 0 < ga (q t)) (hBp : ∀ t ∈ unitOpen, 0 < gb (r t))
    (hAeq : ∀ t ∈ unitOpen, A t = ga (q t))
    (hBeq : ∀ t ∈ unitOpen, B t = gb (r t))
    (hAc : ContinuousOn A unitClosed) (hBc : ContinuousOn B unitClosed)
    (hA0 : A 0 = 0) (hB0 : B 0 = 0)
    (hUc : ContinuousOn (score a k q) unitOpen)
    (hVc : ContinuousOn (score b k r) unitOpen) :
    ∃ c > (0:ℝ),
      Measure.map (Real.exp ∘ r) unitMeasure =
        Measure.map (fun x => c*x) (Measure.map (Real.exp ∘ q) unitMeasure) := by
  have hAiq (i : ι) : Integrable (powerTerm (a i) (k i) q) unitMeasure :=
    (hAi i).comp_aemeasurable hqm.aemeasurable
  have hBiq (i : ι) : Integrable (powerTerm (b i) (k i) r) unitMeasure :=
    (hBi i).comp_aemeasurable hrm.aemeasurable
  have hmAq (i : ι) : (∫ t, powerTerm (a i) (k i) q t ∂unitMeasure) = m i := by
    rw [← hmA i, integral_map hqm.aemeasurable
      (powerTerm_measurable measurable_id _ _).aestronglyMeasurable]
    rfl
  have hmBq (i : ι) : (∫ t, powerTerm (b i) (k i) r t ∂unitMeasure) = m i := by
    rw [← hmB i, integral_map hrm.aemeasurable
      (powerTerm_measurable measurable_id _ _).aestronglyMeasurable]
    rfl
  have hdA (t : ℝ) (ht : t ∈ unitOpen) :=
    inverse_density_ODE (hqc.continuousAt (isOpen_Ioo.mem_nhds ht))
      (by filter_upwards [isOpen_Ioo.mem_nhds ht] with s hs using hleftA s hs)
      (hCDFa t ht) (hAp t ht) (hga t ht)
      (by filter_upwards [isOpen_Ioo.mem_nhds ht] with s hs using hAeq s hs)
  have hdB (t : ℝ) (ht : t ∈ unitOpen) :=
    inverse_density_ODE (hrc.continuousAt (isOpen_Ioo.mem_nhds ht))
      (by filter_upwards [isOpen_Ioo.mem_nhds ht] with s hs using hleftB s hs)
      (hCDFb t ht) (hBp t ht) (hgb t ht)
      (by filter_upwards [isOpen_Ioo.mem_nhds ht] with s hs using hBeq s hs)
  have hE1 := quantile_endpoint_identity w hqm (fun i => (ha i).le) hAiq hmAq hm hSA
    (fun t ht => (hdA t ht).2) hAc
  have hE2 := quantile_endpoint_identity w hrm (fun i => (hb i).le) hBiq hmBq hm hSB
    (fun t ht => (hdB t ht).2) hBc
  have h1 : A 1 = B 1 := by linarith
  obtain ⟨_,c,hc⟩ := allPowerBias_quantile_unique hw hqm hrm ha hb hk hAiq hBiq hmAq hmBq hm
    hSA hSB (fun t ht => (hdA t ht).1) (fun t ht => (hdB t ht).1)
    (fun t ht => (hdA t ht).2) (fun t ht => (hdB t ht).2)
    (fun t ht => by rw [hAeq t ht]; exact hAp t ht) (fun t ht => by rw [hBeq t ht]; exact hBp t ht)
    hAc hBc (hA0.trans hB0.symm) h1 hUc hVc
  refine ⟨Real.exp c,Real.exp_pos c,?_⟩
  have hmul : Measurable (fun x : ℝ => Real.exp c * x) := measurable_const.mul measurable_id
  rw [Measure.map_map hmul (Real.continuous_exp.measurable.comp hqm)]
  apply Measure.map_congr
  filter_upwards [ae_restrict_mem (μ := volume) (s := unitOpen) measurableSet_Ioo] with t ht
  exact hc t ht

#print axioms abs_arctan_bound
#print axioms test_measurable
#print axioms power_nonneg
#print axioms powerTerm_measurable
#print axioms centered_pointwise
#print axioms integral_pair_nonneg
#print axioms test_product_continuousOn
#print axioms quantile_derivative
#print axioms quantile_product_deriv
#print axioms quantile_rigidity
#print axioms score_measurable
#print axioms score_integrable
#print axioms score_test_sign
#print axioms allPowerBias_quantile_unique
#print axioms score_integral
#print axioms quantile_endpoint_identity
#print axioms inverse_density_ODE
#print axioms logDensity_scale_unique

end PowerBiasUnique

