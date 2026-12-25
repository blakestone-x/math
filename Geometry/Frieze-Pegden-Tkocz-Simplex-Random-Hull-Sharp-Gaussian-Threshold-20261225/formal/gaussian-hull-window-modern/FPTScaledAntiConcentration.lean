module

public import FPTMomentBall
public import Mathlib.MeasureTheory.Integral.Lebesgue.Add
public import Mathlib.Analysis.SpecialFunctions.Exp

@[expose] public section

open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace FPT

/-- Scale-correct form of the moment/quasiconcavity central density lower
theorem, without assuming or needing a density-change formula. -/
theorem centered_unimodal_density_lower_scaled
    (μ : Measure ℝ) [IsProbabilityMeasure μ] (f : ℝ → ℝ)
    (K s : ℝ) (hK : 1 ≤ K) (hs : 0 < s)
    (hZi : Integrable (fun z : ℝ => z) μ)
    (ha : Integrable (fun z : ℝ => |z|) μ)
    (h2 : Integrable (fun z : ℝ => z^2) μ)
    (h4 : Integrable (fun z : ℝ => z^4) μ)
    (hm : ∫ z, z ∂μ = 0) (hv : ∫ z, z^2 ∂μ = s^2)
    (hfour : ∫ z, z^4 ∂μ ≤ K*s^4)
    (hf : Integrable f volume)
    (hdensity : ∀ a b : ℝ, μ.real (Icc a b) = ∫ z in Icc a b, f z)
    (hqc : ∀ a b z : ℝ, a ≤ z → z ≤ b → min (f a) (f b) ≤ f z) :
    ∀ z ∈ Icc (-(s/(32*K))) (s/(32*K)), 1/(32768*K^3*s) ≤ f z := by
  let W : ℝ → ℝ := fun z => s⁻¹ * z
  have hW : Measurable W := measurable_const.mul measurable_id
  have hWi : Integrable W μ := hZi.const_mul _
  have hWa : Integrable (fun z => |W z|) μ := hWi.abs
  have hW2 : Integrable (fun z => W z^2) μ := by
    unfold W
    simp only [mul_pow]
    exact h2.const_mul _
  have hW4 : Integrable (fun z => W z^4) μ := by
    unfold W
    simp only [mul_pow]
    exact h4.const_mul _
  have hWm : ∫ z, W z ∂μ = 0 := by
    unfold W
    rw [integral_const_mul,hm,mul_zero]
  have hWv : ∫ z, W z^2 ∂μ = 1 := by
    unfold W
    simp only [mul_pow,integral_const_mul,hv]
    field_simp [ne_of_gt hs]
  have hWfour : ∫ z, W z^4 ∂μ ≤ K := by
    unfold W
    simp only [mul_pow,integral_const_mul]
    calc
      _ ≤ (s⁻¹)^4*(K*s^4) := mul_le_mul_of_nonneg_left hfour (by positivity)
      _ = _ := by field_simp [ne_of_gt hs] <;> ring
  have hR0 := centered_right_mass μ W K hK hW hWi hWa hW2 hW4 hWm hWv hWfour
  have hL0 := centered_left_mass μ W K hK hW hWi hWa hW2 hW4 hWm hWv hWfour
  let R := 32*K*s
  let δ := s/(32*K)
  let q := 1/(512*K^2)
  have hKp : 0 < K := by linarith
  have hR : 0 < R := by unfold R; positivity
  have hδ : 0 < δ := by unfold δ; positivity
  have hq : 0 < q := by unfold q; positivity
  have hδR : δ ≤ R := by
    unfold δ R
    apply (div_le_iff₀ (show 0 < 32*K by positivity)).mpr
    have hK2 : 1 ≤ K^2 := by nlinarith
    nlinarith [mul_nonneg hs.le (sub_nonneg.mpr hK2)]
  have hRset : {z | W z ∈ Icc (1/(32*K)) (32*K)} = Icc δ R := by
    ext z
    simp only [Set.mem_setOf_eq,Set.mem_Icc,W,← div_eq_inv_mul]
    constructor
    · intro h
      exact ⟨by unfold δ; have hh := (le_div_iff₀ hs).mp h.1; convert hh using 1 <;> ring,
        by unfold R; exact (div_le_iff₀ hs).mp h.2⟩
    · intro h
      exact ⟨(le_div_iff₀ hs).mpr (by unfold δ at h; convert h.1 using 1 <;> ring),
        (div_le_iff₀ hs).mpr h.2⟩
  have hLset : {z | W z ∈ Icc (-(32*K)) (-(1/(32*K)))} = Icc (-R) (-δ) := by
    ext z
    simp only [Set.mem_setOf_eq,Set.mem_Icc,W,← div_eq_inv_mul]
    constructor
    · intro h
      exact ⟨by unfold R; have hh := (le_div_iff₀ hs).mp h.1; convert hh using 1 <;> ring,
        by unfold δ; have hh := (div_le_iff₀ hs).mp h.2; convert hh using 1 <;> ring⟩
    · intro h
      exact ⟨(le_div_iff₀ hs).mpr (by unfold R at h; convert h.1 using 1 <;> ring),
        (div_le_iff₀ hs).mpr (by unfold δ at h; convert h.2 using 1 <;> ring)⟩
  rw [hRset,hdensity] at hR0
  rw [hLset,hdensity] at hL0
  obtain ⟨x,hx,hfx⟩ := density_point_of_interval_mass f (-R) (-δ) R q
    (by linarith) (by linarith) hR hq hf hL0
  obtain ⟨y,hy,hfy⟩ := density_point_of_interval_mass f δ R R q
    hδR (by linarith) hR hq hf hR0
  have hc : q/(2*R)=1/(32768*K^3*s) := by unfold q R; field_simp [ne_of_gt hKp,ne_of_gt hs]; ring
  intro z hz
  rw [←hc]
  exact (le_min hfx hfy).trans (hqc x y z (hx.2.trans hz.1) (hz.2.trans hy.1))

/-- Actual scaled Laplace lower estimate for a density which is quasiconcave
and has the required moment bounds. -/
theorem centered_unimodal_laplace_lower
    (μ : Measure ℝ) [IsProbabilityMeasure μ] (f : ℝ → ℝ)
    (K s : ℝ) (hK : 1 ≤ K) (hs : 0 < s)
    (hZi : Integrable (fun z : ℝ => z) μ)
    (ha : Integrable (fun z : ℝ => |z|) μ)
    (h2 : Integrable (fun z : ℝ => z^2) μ)
    (h4 : Integrable (fun z : ℝ => z^4) μ)
    (hm : ∫ z, z ∂μ = 0) (hv : ∫ z, z^2 ∂μ = s^2)
    (hfour : ∫ z, z^4 ∂μ ≤ K*s^4)
    (hf : Integrable f volume)
    (hdensity : ∀ a b : ℝ, μ.real (Icc a b) = ∫ z in Icc a b, f z)
    (hqc : ∀ a b z : ℝ, a ≤ z → z ≤ b → min (f a) (f b) ≤ f z) :
    ENNReal.ofReal (Real.exp (-1)/(1048576*K^4*(1+s))) ≤
      ∫⁻ z in Ici 0, ENNReal.ofReal (Real.exp (-z)*f z) := by
  have hlocal := centered_unimodal_density_lower_scaled μ f K s hK hs hZi ha h2 h4 hm hv hfour hf hdensity hqc
  let c : ℝ := 1/(32768*K^3)
  let w : ℝ := min (s/(32*K)) 1
  have hKp : 0 < K := by linarith
  have hc : 0 < c := by unfold c; positivity
  have hw0 : 0 < w := lt_min (by positivity) (by norm_num)
  have hw1 : w ≤ 1 := min_le_right _ _
  have hwS : w ≤ s/(32*K) := min_le_left _ _
  have hweight : 0 ≤ Real.exp (-1)*(c/s) := mul_nonneg (Real.exp_nonneg _) (div_nonneg hc.le hs.le)
  have hcomp (z : ℝ) (hz : z ∈ Icc 0 w) :
      Real.exp (-1)*(c/s) ≤ Real.exp (-z)*f z := by
    have hl := hlocal z ⟨(neg_nonpos.mpr (by positivity)).trans hz.1, hz.2.trans hwS⟩
    have hcEq : c/s = 1/(32768*K^3*s) := by unfold c; field_simp [ne_of_gt hKp,ne_of_gt hs]
    rw [←hcEq] at hl
    have hf0 : 0 ≤ f z := (div_nonneg hc.le hs.le).trans hl
    exact mul_le_mul (Real.exp_le_exp.mpr (by linarith [hz.2,hw1])) hl
      (div_nonneg hc.le hs.le) (Real.exp_nonneg _)
  have hwratio : 1/(32*K*(1+s)) ≤ w/s := by
    apply (le_div_iff₀ hs).mpr
    have hh : 0 < 32*K*(1+s) := by positivity
    rw [div_mul_eq_mul_div,one_mul]
    apply (div_le_iff₀ hh).mpr
    unfold w
    rcases le_total (s/(32*K)) 1 with h | h
    · rw [min_eq_left h]
      have he : s/(32*K)*(32*K*(1+s)) = s*(1+s) := by field_simp [ne_of_gt hKp]
      rw [he]
      nlinarith [sq_nonneg s]
    · rw [min_eq_right h,one_mul]
      nlinarith [mul_nonneg (sub_nonneg.mpr hK) (show 0≤(1+s:ℝ) by linarith)]
  have hscalar : Real.exp (-1)/(1048576*K^4*(1+s)) ≤
      (Real.exp (-1)*(c/s))*w := by
    calc
      _ = (Real.exp (-1)*c)*(1/(32*K*(1+s))) := by unfold c; field_simp [ne_of_gt hKp]; ring
      _ ≤ (Real.exp (-1)*c)*(w/s) := mul_le_mul_of_nonneg_left hwratio (mul_nonneg (Real.exp_nonneg _) hc.le)
      _ = _ := by ring
  calc
    _ ≤ ENNReal.ofReal ((Real.exp (-1)*(c/s))*w) := ENNReal.ofReal_le_ofReal hscalar
    _ = ∫⁻ _ in Icc 0 w, ENNReal.ofReal (Real.exp (-1)*(c/s)) := by
      rw [lintegral_const,Measure.restrict_apply_univ,Real.volume_Icc,sub_zero,ENNReal.ofReal_mul hweight]
    _ ≤ ∫⁻ z in Icc 0 w, ENNReal.ofReal (Real.exp (-z)*f z) := by
      apply setLIntegral_mono' measurableSet_Icc
      intro z hz
      exact ENNReal.ofReal_le_ofReal (hcomp z hz)
    _ ≤ _ := lintegral_mono_set (fun z hz => hz.1)

#print axioms FPT.centered_unimodal_density_lower_scaled
#print axioms FPT.centered_unimodal_laplace_lower
end FPT
