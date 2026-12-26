import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Tactic
open Set Filter
open scoped Topology
set_option linter.unnecessarySeqFocus false
namespace PeakFluxRadial

theorem wronskian_nonneg {J K c : ℝ} {W F p : ℝ → ℝ}
    (hK : 0 < K) (hW : MonotoneOn W (Ioo 0 J))
    (hp : ∀ r ∈ Ioo 0 J, 0 < p r)
    (hpupper : ∀ r ∈ Ioo 0 J, p r ≤ K*r)
    (hF : ∀ r ∈ Ioo 0 J, HasDerivAt F (W r / p r) r)
    (hlim : Tendsto F (𝓝[>] 0) (𝓝 c)) :
    ∀ r ∈ Ioo 0 J, 0 ≤ W r := by
  intro r hr
  by_contra! hn
  let a : ℝ := -W r / K
  have ha : 0 < a := div_pos (neg_pos.mpr hn) hK
  let G : ℝ → ℝ := fun x => F x + a * Real.log x
  have hG (x : ℝ) (hx : x ∈ Ioo 0 r) : HasDerivAt G (W x / p x + a/x) x := by
    have hxJ : x ∈ Ioo 0 J := ⟨hx.1,hx.2.trans hr.2⟩
    simpa [G, div_eq_mul_inv, mul_comm] using
      (hF x hxJ).add ((Real.hasDerivAt_log hx.1.ne').const_mul a)
  have hGneg (x : ℝ) (hx : x ∈ Ioo 0 r) : W x / p x + a/x ≤ 0 := by
    have hxJ : x ∈ Ioo 0 J := ⟨hx.1,hx.2.trans hr.2⟩
    have hWx : W x ≤ W r := hW hxJ hr hx.2.le
    have hpx := hp x hxJ
    have hbound := hpupper x hxJ
    have h1 : W x / p x ≤ W r / (K*x) := by
      apply (div_le_div_iff₀ hpx (mul_pos hK hx.1)).2
      nlinarith [mul_le_mul_of_nonneg_right hWx (mul_pos hK hx.1).le,
        mul_le_mul_of_nonpos_left hbound hn.le]
    have h2 : W r / (K*x) + a/x = 0 := by dsimp [a]; field_simp; ring
    linarith
  have hanti : AntitoneOn G (Ioo 0 r) := by
    apply antitoneOn_of_deriv_nonpos (convex_Ioo _ _)
    · exact fun x hx => (hG x hx).continuousAt.continuousWithinAt
    · rw [isOpen_Ioo.interior_eq]
      exact fun x hx => (hG x hx).differentiableAt.differentiableWithinAt
    · rw [isOpen_Ioo.interior_eq]
      exact fun x hx => (hG x hx).deriv ▸ hGneg x hx
  let y := r/2
  have hy : y ∈ Ioo 0 r := ⟨by dsimp[y]; linarith[hr.1], by dsimp[y]; linarith[hr.1]⟩
  have hlog : Tendsto (fun x : ℝ => a * Real.log x) (𝓝[>] 0) atBot :=
    Real.tendsto_log_nhdsGT_zero.const_mul_atBot ha
  have hGlim : Tendsto G (𝓝[>] 0) atBot := hlim.add_atBot hlog
  have hev1 : ∀ᶠ x in 𝓝[>] (0:ℝ), x ∈ Ioo 0 y := Ioo_mem_nhdsGT hy.1
  have hev2 : ∀ᶠ x in 𝓝[>] (0:ℝ), G x < G y := (tendsto_atBot.1 hGlim (G y - 1)).mono fun x hx => by linarith
  obtain ⟨x,hx,hxg⟩ := (hev1.and hev2).exists
  exact (not_lt_of_ge (hanti ⟨hx.1,hx.2.trans hy.2⟩ hy hx.2.le)) hxg


theorem ratio_lower {J K c : ℝ} {W F p : ℝ → ℝ}
    (hK : 0 < K) (hW : MonotoneOn W (Ioo 0 J))
    (hp : ∀ r ∈ Ioo 0 J, 0 < p r)
    (hpupper : ∀ r ∈ Ioo 0 J, p r ≤ K*r)
    (hF : ∀ r ∈ Ioo 0 J, HasDerivAt F (W r / p r) r)
    (hlim : Tendsto F (𝓝[>] 0) (𝓝 c)) :
    ∀ r ∈ Ioo 0 J, c ≤ F r := by
  have hnon := wronskian_nonneg hK hW hp hpupper hF hlim
  have hm : MonotoneOn F (Ioo 0 J) := by
    apply monotoneOn_of_deriv_nonneg (convex_Ioo _ _)
    · exact fun x hx => (hF x hx).continuousAt.continuousWithinAt
    · rw [isOpen_Ioo.interior_eq]
      exact fun x hx => (hF x hx).differentiableAt.differentiableWithinAt
    · rw [isOpen_Ioo.interior_eq]
      intro x hx
      rw [(hF x hx).deriv]
      exact div_nonneg (hnon x hx) (hp x hx).le
  intro r hr
  apply le_of_tendsto hlim
  have hev : ∀ᶠ x in 𝓝[>] (0:ℝ), x ∈ Ioo 0 r := Ioo_mem_nhdsGT hr.1
  filter_upwards [hev] with x hx
  exact hm ⟨hx.1,hx.2.trans hr.2⟩ hr hx.2.le

def radialOp (p p' q f f' f'' : ℝ → ℝ) (r : ℝ) : ℝ :=
  p' r * f' r + p r * f'' r + q r * f r

def radialW (p f f' m m' : ℝ → ℝ) (r : ℝ) : ℝ :=
  p r * (f r*m' r - f' r*m r)

theorem radialW_deriv {p p' f f' f'' m m' m'' q : ℝ → ℝ} {r : ℝ}
    (hp : HasDerivAt p (p' r) r) (hf : HasDerivAt f (f' r) r)
    (hff : HasDerivAt f' (f'' r) r) (hm : HasDerivAt m (m' r) r)
    (hmm : HasDerivAt m' (m'' r) r) :
    HasDerivAt (radialW p f f' m m')
      (f r * radialOp p p' q m m' m'' r - m r * radialOp p p' q f f' f'' r) r := by
  unfold radialW radialOp
  convert hp.mul ((hf.mul hmm).sub (hff.mul hm)) using 1 <;> simp only [Pi.sub_apply, Pi.mul_apply] <;> ring

theorem radial_comparison {J K c : ℝ} {p p' q f f' f'' m m' m'' : ℝ → ℝ}
    (hK : 0 < K)
    (hp : ∀ r ∈ Ioo 0 J, 0 < p r) (hf : ∀ r ∈ Ioo 0 J, 0 < f r)
    (hpupper : ∀ r ∈ Ioo 0 J, p r * f r^2 ≤ K*r)
    (hdp : ∀ r ∈ Ioo 0 J, HasDerivAt p (p' r) r)
    (hdf : ∀ r ∈ Ioo 0 J, HasDerivAt f (f' r) r)
    (hdff : ∀ r ∈ Ioo 0 J, HasDerivAt f' (f'' r) r)
    (hdm : ∀ r ∈ Ioo 0 J, HasDerivAt m (m' r) r)
    (hdmm : ∀ r ∈ Ioo 0 J, HasDerivAt m' (m'' r) r)
    (heq : ∀ r ∈ Ioo 0 J, radialOp p p' q f f' f'' r = 0)
    (hsup : ∀ r ∈ Ioo 0 J, 0 ≤ radialOp p p' q m m' m'' r)
    (hlim : Tendsto (fun r => m r / f r) (𝓝[>] 0) (𝓝 c)) :
    ∀ r ∈ Ioo 0 J, c * f r ≤ m r := by
  let W := radialW p f f' m m'
  have hdW (r : ℝ) (hr : r ∈ Ioo 0 J) :
      HasDerivAt W (f r * radialOp p p' q m m' m'' r) r := by
    simpa [W, heq r hr] using
      (radialW_deriv (q:=q) (hdp r hr) (hdf r hr) (hdff r hr) (hdm r hr) (hdmm r hr))
  have hW : MonotoneOn W (Ioo 0 J) := by
    apply monotoneOn_of_deriv_nonneg (convex_Ioo _ _)
    · exact fun x hx => (hdW x hx).continuousAt.continuousWithinAt
    · rw [isOpen_Ioo.interior_eq]
      exact fun x hx => (hdW x hx).differentiableAt.differentiableWithinAt
    · rw [isOpen_Ioo.interior_eq]
      intro x hx
      rw [(hdW x hx).deriv]
      exact mul_nonneg (hf x hx).le (hsup x hx)
  have hratio (r : ℝ) (hr : r ∈ Ioo 0 J) :
      HasDerivAt (fun r => m r / f r) (W r / (p r * f r ^2)) r := by
    convert (hdm r hr).div (hdf r hr) (hf r hr).ne' using 1
    unfold W radialW
    field_simp [(hp r hr).ne', (hf r hr).ne']
  have hb := ratio_lower (p:=fun r => p r * f r^2) hK hW
    (fun r hr => mul_pos (hp r hr) (sq_pos_of_pos (hf r hr))) hpupper hratio hlim
  intro r hr
  exact (le_div_iff₀ (hf r hr)).1 (hb r hr)


open MeasureTheory intervalIntegral

theorem radial_mass_lower {J B c : ℝ} {p m f : ℝ → ℝ}
    (hJ : 0 < J) (hB : 0 < B) (hc : 0 ≤ c)
    (hp : ∀ r ∈ Ioo 0 J, 0 ≤ p r)
    (hf : ∀ r ∈ Ioo 0 J, 0 ≤ f r)
    (hm : ∀ r ∈ Ioo 0 J, c * f r ≤ m r)
    (hmi : IntervalIntegrable (fun r => p r * m r^2 / B) volume 0 J)
    (hfi : IntervalIntegrable (fun r => p r * f r^2) volume 0 J) :
    c^2/B * (∫ r in 0..J, p r * f r^2) ≤
      ∫ r in 0..J, p r * m r^2 / B := by
  rw [← intervalIntegral.integral_const_mul]
  apply integral_mono_on_of_le_Ioo hJ.le (hfi.const_mul _) hmi
  intro r hr
  have hcf := mul_nonneg hc (hf r hr)
  have hsq : (c * f r)^2 ≤ (m r)^2 := by nlinarith [mul_nonneg (sub_nonneg.mpr (hm r hr)) (add_nonneg (hcf.trans (hm r hr)) hcf)]
  have hh := mul_le_mul_of_nonneg_left hsq (hp r hr)
  apply (le_div_iff₀ hB).2
  convert hh using 1
  field_simp

theorem radial_inner_lower {J c : ℝ} {p m f : ℝ → ℝ}
    (hJ : 0 < J)
    (hp : ∀ r ∈ Ioo 0 J, 0 ≤ p r)
    (hf : ∀ r ∈ Ioo 0 J, 0 ≤ f r)
    (hm : ∀ r ∈ Ioo 0 J, c * f r ≤ m r)
    (hmi : IntervalIntegrable (fun r => p r * f r * m r) volume 0 J)
    (hfi : IntervalIntegrable (fun r => p r * f r^2) volume 0 J) :
    c * (∫ r in 0..J, p r * f r^2) ≤
      ∫ r in 0..J, p r * f r * m r := by
  rw [← intervalIntegral.integral_const_mul]
  apply integral_mono_on_of_le_Ioo hJ.le (hfi.const_mul _) hmi
  intro r hr
  calc
    c * (p r * f r^2) = (p r * f r) * (c*f r) := by ring
    _ ≤ _ := mul_le_mul_of_nonneg_left (hm r hr) (mul_nonneg (hp r hr) (hf r hr))

theorem radial_sharp_norm_bound {J B c C : ℝ} {p m f : ℝ → ℝ}
    (hJ : 0 < J) (hB : 0 < B) (hc : 0 ≤ c) (hC : 0 < C)
    (hp : ∀ r ∈ Ioo 0 J, 0 ≤ p r)
    (hf : ∀ r ∈ Ioo 0 J, 0 ≤ f r)
    (hm : ∀ r ∈ Ioo 0 J, c * f r ≤ m r)
    (hmi : IntervalIntegrable (fun r => p r * m r^2 / B) volume 0 J)
    (hfi : IntervalIntegrable (fun r => p r * f r^2) volume 0 J)
    (hnorm : (∫ r in 0..J, p r * m r^2 / B) ≤ 1)
    (hsharp : C^2/B * (∫ r in 0..J, p r * f r^2) = 1) :
    c ≤ C := by
  have h := (radial_mass_lower hJ hB hc hp hf hm hmi hfi).trans hnorm
  let I := ∫ r in 0..J, p r * f r^2
  have hI : I = B/C^2 := by
    apply (eq_div_iff (sq_pos_of_pos hC).ne').2
    calc
      I * C^2 = (C^2/B*I)*B := by field_simp
      _ = B := by rw [show C^2/B*I = 1 from hsharp]; ring
  change c^2 / B * I ≤ 1 at h
  rw [hI] at h
  have hs : c^2 ≤ C^2 := by
    have hh : c^2/B*(B/C^2) = c^2/C^2 := by field_simp
    rw [hh] at h
    exact (div_le_iff₀ (sq_pos_of_pos hC)).1 h |>.trans_eq (one_mul _)
  nlinarith


/-- Comparison in the locally absolutely continuous form. The increment identity
is the fundamental theorem of calculus for the source quotient m/f. -/
theorem weak_wronskian_comparison {J K c : ℝ} {W F p : ℝ → ℝ}
    (hK : 0 < K) (hW : MonotoneOn W (Ioo 0 J))
    (hp : ∀ r ∈ Ioo 0 J, 0 < p r)
    (hpupper : ∀ r ∈ Ioo 0 J, p r ≤ K*r)
    (hi : ∀ x y, x ∈ Ioo 0 J → y ∈ Ioo 0 J →
      IntervalIntegrable (fun r => W r / p r) volume x y)
    (hFTC : ∀ x y, x ∈ Ioo 0 J → y ∈ Ioo 0 J →
      F y - F x = ∫ r in x..y, W r / p r)
    (hlim : Tendsto F (𝓝[>] 0) (𝓝 c)) :
    (∀ r ∈ Ioo 0 J, 0 ≤ W r) ∧ (∀ r ∈ Ioo 0 J, c ≤ F r) := by
  have hn : ∀ y ∈ Ioo 0 J, 0 ≤ W y := by
    intro y hy
    by_contra! hneg
    let a := -W y / K
    have ha : 0 < a := div_pos (neg_pos.mpr hneg) hK
    have hbound (r : ℝ) (hr : r ∈ Ioo 0 y) : W r / p r ≤ (-a) * r⁻¹ := by
      have hrJ : r ∈ Ioo 0 J := ⟨hr.1,hr.2.trans hy.2⟩
      have hWr : W r ≤ W y := hW hrJ hy hr.2.le
      have hpr := hp r hrJ
      have hq := hpupper r hrJ
      have h1 : W r / p r ≤ W y / (K*r) := by
        apply (div_le_div_iff₀ hpr (mul_pos hK hr.1)).2
        nlinarith [mul_le_mul_of_nonneg_right hWr (mul_pos hK hr.1).le,
          mul_le_mul_of_nonpos_left hq hneg.le]
      have h2 : W y / (K*r) = (-a) * r⁻¹ := by dsimp [a]; field_simp
      rwa [h2] at h1
    let G : ℝ → ℝ := fun r => F r + a * Real.log r
    have hG (x : ℝ) (hx : x ∈ Ioo 0 y) : G y ≤ G x := by
      have hxJ : x ∈ Ioo 0 J := ⟨hx.1,hx.2.trans hy.2⟩
      have hinv : IntervalIntegrable (fun r : ℝ => r⁻¹) volume x y := by
        apply ContinuousOn.intervalIntegrable
        rw [uIcc_of_le hx.2.le]
        exact continuousOn_inv₀.mono (fun r hr => ne_of_gt (hx.1.trans_le hr.1))
      have hh : (∫ r in x..y, W r / p r) ≤ ∫ r in x..y, (-a)*r⁻¹ := by
        apply integral_mono_on_of_le_Ioo hx.2.le (hi x y hxJ hy) (hinv.const_mul _)
        intro r hr
        exact hbound r ⟨hx.1.trans hr.1,hr.2⟩
      rw [← hFTC x y hxJ hy, intervalIntegral.integral_const_mul, integral_inv_of_pos hx.1 hy.1,
        Real.log_div hy.1.ne' hx.1.ne'] at hh
      dsimp [G]
      linarith
    have hlog : Tendsto (fun r : ℝ => a * Real.log r) (𝓝[>] 0) atBot :=
      Real.tendsto_log_nhdsGT_zero.const_mul_atBot ha
    have hGlim : Tendsto G (𝓝[>] 0) atBot := hlim.add_atBot hlog
    have hev1 : ∀ᶠ x in 𝓝[>] (0:ℝ), x ∈ Ioo 0 y := Ioo_mem_nhdsGT hy.1
    have hev2 : ∀ᶠ x in 𝓝[>] (0:ℝ), G x < G y := (tendsto_atBot.1 hGlim (G y - 1)).mono fun x hx => by linarith
    obtain ⟨x,hx,hxg⟩ := (hev1.and hev2).exists
    exact (not_lt_of_ge (hG x hx)) hxg
  refine ⟨hn, ?_⟩
  intro y hy
  apply le_of_tendsto hlim
  have hev : ∀ᶠ x in 𝓝[>] (0:ℝ), x ∈ Ioo 0 y := Ioo_mem_nhdsGT hy.1
  filter_upwards [hev] with x hx
  have hxJ : x ∈ Ioo 0 J := ⟨hx.1,hx.2.trans hy.2⟩
  have hpos : 0 ≤ ∫ r in x..y, W r / p r := by
    rw [← intervalIntegral.integral_zero]
    apply integral_mono_on_of_le_Ioo hx.2.le (intervalIntegral.intervalIntegrable_const) (hi x y hxJ hy)
    intro r hr
    have hrJ : r ∈ Ioo 0 J := ⟨hx.1.trans hr.1,hr.2.trans hy.2⟩
    exact div_nonneg (hn r hrJ) (hp r hrJ).le
  rw [← hFTC x y hxJ hy] at hpos
  linarith


/-- The complete radial comparison, sharp coefficient and normalized inner-product
bound, given the weak Sturm--Liouville Wronskian and radial norm hypotheses. -/
theorem weak_radial_sharp_with_inner {J K B c C : ℝ} {p f m W : ℝ → ℝ}
    (hJ : 0 < J) (hK : 0 < K) (hB : 0 < B) (hc : 0 ≤ c) (hC : 0 < C)
    (hp : ∀ r ∈ Ioo 0 J, 0 < p r) (hf : ∀ r ∈ Ioo 0 J, 0 < f r)
    (hpupper : ∀ r ∈ Ioo 0 J, p r*f r^2 ≤ K*r)
    (hW : MonotoneOn W (Ioo 0 J))
    (hi : ∀ x y, x ∈ Ioo 0 J → y ∈ Ioo 0 J →
      IntervalIntegrable (fun r => W r/(p r*f r^2)) volume x y)
    (hFTC : ∀ x y, x ∈ Ioo 0 J → y ∈ Ioo 0 J →
      m y/f y - m x/f x = ∫ r in x..y, W r/(p r*f r^2))
    (hlim : Tendsto (fun r => m r/f r) (𝓝[>] 0) (𝓝 c))
    (hmi : IntervalIntegrable (fun r => p r*m r^2/B) volume 0 J)
    (hfi : IntervalIntegrable (fun r => p r*f r^2) volume 0 J)
    (hini : IntervalIntegrable (fun r => p r*f r*m r) volume 0 J)
    (hnorm : (∫ r in 0..J, p r*m r^2/B) ≤ 1)
    (hsharp : C^2/B * (∫ r in 0..J, p r*f r^2) = 1) :
    (∀ r ∈ Ioo 0 J, c*f r ≤ m r) ∧ c ≤ C ∧
      c/C ≤ C/B * (∫ r in 0..J, p r*f r*m r) := by
  have h := weak_wronskian_comparison (p:=fun r => p r*f r^2)
    hK hW (fun r hr => mul_pos (hp r hr) (sq_pos_of_pos (hf r hr))) hpupper hi hFTC hlim
  have hm (r : ℝ) (hr : r ∈ Ioo 0 J) : c*f r ≤ m r :=
    (le_div_iff₀ (hf r hr)).1 (h.2 r hr)
  have hp₀ (r : ℝ) (hr : r ∈ Ioo 0 J) := (hp r hr).le
  have hf₀ (r : ℝ) (hr : r ∈ Ioo 0 J) := (hf r hr).le
  refine ⟨hm, radial_sharp_norm_bound hJ hB hc hC hp₀ hf₀ hm hmi hfi hnorm hsharp, ?_⟩
  have hh := mul_le_mul_of_nonneg_left (radial_inner_lower hJ hp₀ hf₀ hm hini hfi) (div_pos hC hB).le
  have he : C/B*(c*(∫ r in 0..J, p r*f r^2)) = c/C := by
    calc
      _ = (c/C)*(C^2/B*(∫ r in 0..J, p r*f r^2))  := by field_simp
      _ = _ := by rw [hsharp, mul_one]
  rwa [he] at hh

#print axioms weak_radial_sharp_with_inner
#print axioms weak_wronskian_comparison
#print axioms wronskian_nonneg
#print axioms ratio_lower
#print axioms radialW_deriv
#print axioms radial_comparison
#print axioms radial_mass_lower
#print axioms radial_inner_lower
#print axioms radial_sharp_norm_bound
end PeakFluxRadial


