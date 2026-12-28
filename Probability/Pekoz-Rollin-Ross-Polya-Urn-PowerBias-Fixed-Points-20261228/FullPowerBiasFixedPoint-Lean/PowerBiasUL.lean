import PowerBiasRealization
import Mathlib.Analysis.Calculus.SmoothSeries
import Mathlib.Tactic

open MeasureTheory Set Filter
open scoped Topology BigOperators ENNReal
noncomputable section
namespace PowerBiasUL
open PowerBiasUnique PowerBiasRealization
set_option maxHeartbeats 1500000

theorem density_tail_positive {g : ℝ → ℝ} {s : Set ℝ}
    (hg : Integrable g) (hn : ∀ y, 0 ≤ g y)
    (hopen : IsOpen s) (hpos : ∀ y ∈ s, 0 < g y)
    (hzero : ∀ y ∉ s, g y = 0) {y : ℝ} (hy : y ∈ s) :
    0 < (densityLaw g).real (Ioi y) := by
  rw [measureReal_def,densityLaw_apply hg hn measurableSet_Ioi,
    ENNReal.toReal_ofReal (integral_nonneg hn)]
  apply (integral_pos_iff_support_of_nonneg hn hg.integrableOn).2
  have hS : Function.support g = s := by
    ext x
    change g x ≠ 0 ↔ x ∈ s
    constructor
    · intro hx
      by_contra hh
      exact hx (hzero x hh)
    · exact fun hx => (hpos x hx).ne'
  rw [hS,Measure.restrict_apply hopen.measurableSet]
  obtain ⟨l,u,hh,hsub⟩ := mem_nhds_iff_exists_Ioo_subset.mp (hopen.mem_nhds hy)
  have hle : volume (Ioo y u) ≤ volume (s ∩ Ioi y) :=
    measure_mono fun x hx => ⟨hsub ⟨hh.1.trans hx.1,hx.2⟩,hx.1⟩
  exact lt_of_lt_of_le (by rw [Real.volume_Ioo]; exact ENNReal.ofReal_pos.mpr (sub_pos.mpr hh.2)) hle

theorem score_summable_from_moments_no_continuity {ι : Type*} [Countable ι] {a k m : ι → ℝ}
    {g : ℝ → ℝ} {s : Set ℝ}
    (hg : Integrable g) (hn : ∀ y, 0 ≤ g y) (h1 : ∫ y, g y = 1)
    (hopen : IsOpen s) (hpos : ∀ y ∈ s, 0 < g y)
    (hzero : ∀ y ∉ s, g y = 0)
    (ha : ∀ i, 0 ≤ a i) (hk : ∀ i, 0 ≤ k i)
    (hAi : ∀ i, Integrable (powerTerm (a i) (k i) id) (densityLaw g))
    (hmA : ∀ i, (∫ y, powerTerm (a i) (k i) id y ∂(densityLaw g)) = m i)
    (hm : Summable m) :
    ∀ y ∈ s, Summable fun i => powerTerm (a i) (k i) id y := by
  letI := densityLaw_probability hg hn h1
  intro y hy
  let p := (densityLaw g).real (Ioi y)
  have hp : 0 < p := density_tail_positive hg hn hopen hpos hzero hy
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

def potential {ι : Type*} (a k : ι → ℝ) (y : ℝ) : ℝ :=
  ∑' i, powerTerm (a i) (k i) id y / k i

def ulLogDensity {ι : Type*} (a k : ι → ℝ) (w C : ℝ) (s : Set ℝ) (y : ℝ) : ℝ := by
  classical
  exact if y ∈ s then C * Real.exp (w*y-w*potential a k y) else 0

theorem term_derivative (a k y : ℝ) (hk : 0 < k) :
    HasDerivAt (fun x => powerTerm a k id x / k) (powerTerm a k id y) y := by
  have hh := (((Real.hasDerivAt_exp (k*y)).comp y ((hasDerivAt_id y).const_mul k)).const_mul a).div_const k
  convert hh using 1
  unfold powerTerm
  simp
  field_simp

theorem potential_derivative {ι : Type*} [Countable ι] {a k : ι → ℝ}
    {s : Set ℝ} (hopen : IsOpen s) (ha : ∀ i, 0 ≤ a i) (hk : ∀ i, 0 < k i)
    (hS : ∀ y ∈ s, Summable fun i => powerTerm (a i) (k i) id y)
    (hP : ∀ y ∈ s, Summable fun i => powerTerm (a i) (k i) id y / k i)
    {y : ℝ} (hy : y ∈ s) :
    HasDerivAt (potential a k) (score a k id y) y := by
  obtain ⟨l,u,hh,hsub⟩ := mem_nhds_iff_exists_Ioo_subset.mp (hopen.mem_nhds hy)
  obtain ⟨z,hyz,hzu⟩ := exists_between hh.2
  have hz : z ∈ s := hsub ⟨hh.1.trans hyz,hzu⟩
  exact hasDerivAt_tsum_of_isPreconnected (hS z hz) isOpen_Iio isPreconnected_Iio
    (fun i x _ => term_derivative (a i) (k i) x (hk i))
    (fun i x hx => by
      rw [Real.norm_eq_abs,abs_of_nonneg (power_nonneg (ha i) id x)]
      exact powerTerm_monotone (ha i) (hk i).le hx.le)
    hyz (hP y hy) hyz

theorem ulLogDensity_ODE {ι : Type*} [Countable ι] {a k : ι → ℝ}
    {s : Set ℝ} {w C : ℝ} (hopen : IsOpen s) (ha : ∀ i, 0 ≤ a i) (hk : ∀ i, 0 < k i)
    (hS : ∀ y ∈ s, Summable fun i => powerTerm (a i) (k i) id y)
    (hP : ∀ y ∈ s, Summable fun i => powerTerm (a i) (k i) id y / k i)
    {y : ℝ} (hy : y ∈ s) :
    HasDerivAt (ulLogDensity a k w C s)
      (w*(1-score a k id y)*ulLogDensity a k w C s y) y := by
  have hP' := potential_derivative hopen ha hk hS hP hy
  have hinner := ((hasDerivAt_id y).const_mul w).sub (hP'.const_mul w)
  have hh := ((Real.hasDerivAt_exp (w*y-w*potential a k y)).comp y hinner).const_mul C
  have heq : ulLogDensity a k w C s =ᶠ[𝓝 y] (fun x => C * Real.exp (w*x-w*potential a k x)) := by
    filter_upwards [hopen.mem_nhds hy] with x hx
    simp [ulLogDensity,hx]
  have hh' := hh.congr_of_eventuallyEq heq
  convert hh' using 1
  simp [ulLogDensity,hy]
  ring

theorem potential_summable_of_one_le {ι : Type*} [Countable ι] {a k : ι → ℝ}
    (ha : ∀ i, 0 ≤ a i) (hk : ∀ i, 1 ≤ k i)
    {y : ℝ} (hS : Summable fun i => powerTerm (a i) (k i) id y) :
    Summable fun i => powerTerm (a i) (k i) id y / k i := by
  apply Summable.of_nonneg_of_le (fun i => div_nonneg (power_nonneg (ha i) id y) (by linarith [hk i])) _ hS
  intro i
  exact div_le_self (power_nonneg (ha i) id y) (hk i)

/-- Literal normalized UL log-density formula, with exact arbitrary countable
positive powers at least one. The derivative hypothesis is proved by local
uniform summable derivative bounds, not assumed. -/
theorem UL_positiveLogDensity {ι : Type*} [Countable ι] {a k m : ι → ℝ}
    {w C : ℝ} {s : Set ℝ}
    (ha : ∀ i, 0 ≤ a i) (hk : ∀ i, 1 ≤ k i)
    (hC : 0 < C) (hopen : IsOpen s) (hconv : Convex ℝ s)
    (hdown : ∀ ⦃x y : ℝ⦄, x ≤ y → y ∈ s → x ∈ s)
    (hi : Integrable (ulLogDensity a k w C s))
    (ht : ∫ y, ulLogDensity a k w C s y = 1)
    (hAi : ∀ i, Integrable (powerTerm (a i) (k i) id) (densityLaw (ulLogDensity a k w C s)))
    (hmA : ∀ i, (∫ y, powerTerm (a i) (k i) id y ∂(densityLaw (ulLogDensity a k w C s))) = m i)
    (hm : Summable m) :
    ∃ d : PositiveLogDensity a k m w, d.g = ulLogDensity a k w C s := by
  let g := ulLogDensity a k w C s
  have hpos : ∀ y ∈ s, 0 < g y := by
    intro y hy
    simp [g,ulLogDensity,hy,hC,Real.exp_pos]
  have hzero : ∀ y ∉ s, g y = 0 := by
    intro y hy
    simp [g,ulLogDensity,hy]
  have hnon : ∀ y, 0 ≤ g y := by
    intro y
    by_cases hy : y ∈ s
    · exact (hpos y hy).le
    · rw [hzero y hy]
  have hS := score_summable_from_moments_no_continuity hi hnon ht hopen hpos hzero ha
    (fun i => (hk i).trans' zero_le_one) hAi hmA hm
  have hP (y : ℝ) (hy : y ∈ s) := potential_summable_of_one_le ha hk (hS y hy)
  have hODE (y : ℝ) (hy : y ∈ s) :=
    ulLogDensity_ODE (w := w) (C := C) hopen ha (fun i => zero_lt_one.trans_le (hk i)) hS hP hy
  exact ⟨⟨g,s,hi,hnon,ht,hopen,hconv,hdown,hpos,hzero,hODE,hAi,hmA⟩,rfl⟩

/-- The literal source UL density formula, on arbitrary open left interval
or all real log space, yields actual equality in law up to scaling for all
countably many exponents at least one and common summable weighted moments. -/
theorem UL_scale_unique {ι : Type*} [Countable ι] {a b k m : ι → ℝ}
    {w C D : ℝ} {s t : Set ℝ}
    (ha : ∀ i, 0 < a i) (hb : ∀ i, 0 < b i) (hk : ∀ i, 1 ≤ k i)
    (hw : 0 < w) (hC : 0 < C) (hD : 0 < D)
    (hs : IsOpen s) (ht : IsOpen t) (hcs : Convex ℝ s) (hct : Convex ℝ t)
    (hds : ∀ ⦃x y : ℝ⦄, x ≤ y → y ∈ s → x ∈ s)
    (hdt : ∀ ⦃x y : ℝ⦄, x ≤ y → y ∈ t → x ∈ t)
    (hAi : Integrable (ulLogDensity a k w C s))
    (hBi : Integrable (ulLogDensity b k w D t))
    (hnA : ∫ y, ulLogDensity a k w C s y = 1)
    (hnB : ∫ y, ulLogDensity b k w D t y = 1)
    (hMA : ∀ i, Integrable (powerTerm (a i) (k i) id) (densityLaw (ulLogDensity a k w C s)))
    (hMB : ∀ i, Integrable (powerTerm (b i) (k i) id) (densityLaw (ulLogDensity b k w D t)))
    (hmA : ∀ i, (∫ y, powerTerm (a i) (k i) id y ∂(densityLaw (ulLogDensity a k w C s))) = m i)
    (hmB : ∀ i, (∫ y, powerTerm (b i) (k i) id y ∂(densityLaw (ulLogDensity b k w D t))) = m i)
    (hm : Summable m) :
    ∃ c > (0:ℝ), Measure.map Real.exp (densityLaw (ulLogDensity b k w D t)) =
      Measure.map (fun x => c*x) (Measure.map Real.exp (densityLaw (ulLogDensity a k w C s))) := by
  obtain ⟨da,hda⟩ := UL_positiveLogDensity (fun i => (ha i).le) hk hC hs hcs hds
    hAi hnA hMA hmA hm
  obtain ⟨db,hdb⟩ := UL_positiveLogDensity (fun i => (hb i).le) hk hD ht hct hdt
    hBi hnB hMB hmB hm
  simpa only [hda,hdb] using densityLaw_scale_unique da db ha hb
    (fun i => zero_lt_one.trans_le (hk i)) hw hm

#print axioms density_tail_positive
#print axioms score_summable_from_moments_no_continuity
#print axioms term_derivative
#print axioms potential_derivative
#print axioms ulLogDensity_ODE
#print axioms potential_summable_of_one_le
#print axioms UL_positiveLogDensity
#print axioms UL_scale_unique

end PowerBiasUL

