module

public import FPTNegativeMeanHalfspace
public import FPTNonnegativeMeanHalfspace
public import FPTBarrier

@[expose] public section

open MeasureTheory ProbabilityTheory Set Finset
open scoped ENNReal BigOperators

namespace FPT

/-- The exponential-coordinate through-point halfspace depth. Under the
separately established normalized exponential simplex transport, this is
exactly the simplex Tukey depth in the affine span. -/
noncomputable def exponentialSimplexDepth {m : ℕ} (x : Fin m→ℝ) : ℝ≥0∞ :=
  ⨅ b : {b : Fin m→ℝ // ∑ i,b i*x i=0},
    (Measure.pi (fun _ : Fin m=>expMeasure 1)) {y : Fin m→ℝ | 0≤∑ i,b.val i*y i}

/-- Full uniform pointwise lower barrier estimate in the actual exponential
coordinate probability model, all signs of the halfspace mean. -/
theorem exponentialSimplexDepth_lower {m : ℕ} (hm : 0<m) (x : Fin m→ℝ)
    (hx : ∀ i,0<x i) (hxsum : ∑ i,x i=1) :
    ENNReal.ofReal (Real.exp (-barrier x)*Real.exp (-1)/(1048576*(9:ℝ)^4*(1+(m:ℝ)))) ≤
      exponentialSimplexDepth x := by
  unfold exponentialSimplexDepth
  apply le_iInf
  intro b
  rcases le_or_gt 0 (∑ i,b.val i) with hmean | hneg
  · have h := nonnegative_mean_exp_halfspace_lower b.val hmean
    apply le_trans _ h
    apply ENNReal.ofReal_le_ofReal
    have hB := barrier_nonnegative hm x hx hxsum
    have heB := Real.exp_le_one_iff.mpr (neg_nonpos.mpr hB)
    have he := Real.exp_le_one_iff.mpr (by norm_num : (-1:ℝ)≤0)
    have hden : 0<1048576*(9:ℝ)^4*(1+(m:ℝ)) := by positivity
    have h1 : Real.exp (-barrier x)*Real.exp (-1)≤1 := by
      simpa only [one_mul] using
        mul_le_mul heB he (Real.exp_nonneg _) (by norm_num : (0:ℝ)≤1)
    calc
      _ ≤ 1/(1048576*(9:ℝ)^4*(1+(m:ℝ))) := div_le_div_of_nonneg_right h1 hden.le
      _ ≤ 1/(512*(9:ℝ)^2) := by
        apply div_le_div_of_nonneg_left (by norm_num) (by norm_num)
        have hm0 : 0≤(m:ℝ) := by positivity
        nlinarith
  · exact negative_mean_exp_halfspace_lower hm x b.val hx hxsum b.property hneg

/-- Full pointwise upper barrier estimate, using exact product exponential
likelihood ratios instead of a separate moment-generating-function lemma. -/
theorem exponentialSimplexDepth_upper {m : ℕ} (hm : 0<m) (x : Fin m→ℝ)
    (hx : ∀ i,0<x i) (hxsum : ∑ i,x i=1) :
    exponentialSimplexDepth x≤ENNReal.ofReal (Real.exp (-barrier x)) := by
  have hmR : 0<(m:ℝ) := by exact_mod_cast hm
  let r : Fin m→ℝ := fun i=>((m:ℝ)*x i)⁻¹
  let b : Fin m→ℝ := fun i=>1-r i
  have hr (i : Fin m) : 0<r i := inv_pos.mpr (mul_pos hmR (hx i))
  have hbx : (∑ i,b i*x i)=0 := by
    have hterm (i : Fin m) : b i*x i=x i-(m:ℝ)⁻¹ := by
      unfold b r
      field_simp [ne_of_gt hmR,ne_of_gt (hx i)]
    calc
      _=∑ i,(x i-(m:ℝ)⁻¹) := Finset.sum_congr rfl (fun i _=>hterm i)
      _=0 := by rw [Finset.sum_sub_distrib,hxsum]; simp [ne_of_gt hmR]
  have hlog : (∑ i,Real.log (r i))=barrier x := by
    unfold r barrier
    simp only [Real.log_inv,Finset.sum_neg_distrib]
  let A : Set (Fin m→ℝ) := {y | 0≤∑ i,b i*y i}
  let μ := Measure.pi (fun i=>expMeasure (r i))
  letI : ∀ i,IsProbabilityMeasure (expMeasure (r i)) := fun i=>isProbabilityMeasure_expMeasure (hr i)
  have hA : MeasurableSet A := measurableSet_le measurable_const
    (Finset.measurable_sum Finset.univ (fun i _=>measurable_const.mul (measurable_pi_apply i)))
  unfold exponentialSimplexDepth
  refine (iInf_le _ ⟨b,hbx⟩).trans ?_
  change (Measure.pi (fun _ : Fin m=>expMeasure 1)) A≤_
  have hden := expProduct_change_rates r (fun _=>1) hr (fun _=>zero_lt_one)
  rw [←hden,withDensity_apply _ hA]
  calc
    _≤∫⁻ _ in A, ENNReal.ofReal (Real.exp (-barrier x)) ∂μ := by
      apply setLIntegral_mono' hA
      intro y hy
      rw [expProduct_likelihood_to_unit r hr y,hlog]
      apply ENNReal.ofReal_le_ofReal
      apply Real.exp_le_exp.mpr
      have hy0 : 0≤expTiltLinear r y := hy
      linarith
    _ = ENNReal.ofReal (Real.exp (-barrier x))*μ A := by
      rw [lintegral_const,Measure.restrict_apply_univ]
    _≤_ := by
      have hA1 : μ A≤1 := by
        rw [←measure_univ (μ:=μ)]
        exact measure_mono (subset_univ _)
      simpa only [mul_one] using mul_le_mul_left' hA1 (ENNReal.ofReal (Real.exp (-barrier x)))

/-- Complete two-sided barrier comparison in the exponential representation. -/
theorem exponentialSimplexDepth_barrier {m : ℕ} (hm : 0<m) (x : Fin m→ℝ)
    (hx : ∀ i,0<x i) (hxsum : ∑ i,x i=1) :
    ENNReal.ofReal (Real.exp (-barrier x)*Real.exp (-1)/(1048576*(9:ℝ)^4*(1+(m:ℝ)))) ≤
      exponentialSimplexDepth x ∧
    exponentialSimplexDepth x≤ENNReal.ofReal (Real.exp (-barrier x)) :=
  ⟨exponentialSimplexDepth_lower hm x hx hxsum,exponentialSimplexDepth_upper hm x hx hxsum⟩

#print axioms FPT.exponentialSimplexDepth_barrier
end FPT
