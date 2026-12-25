import FPTExponentialDepth

open MeasureTheory ProbabilityTheory Set Finset
open scoped ENNReal BigOperators

namespace FPT

/-- The actual normalized positive exponential representation of the simplex. -/
noncomputable def simplexNormalize {m : ℕ} (y : Fin m→ℝ) (i : Fin m) : ℝ :=
  y i / (∑ j,y j)

noncomputable def normalizedExpMeasure (m : ℕ) : Measure (Fin m→ℝ) :=
  Measure.map simplexNormalize (Measure.pi (fun _ : Fin m=>expMeasure 1))

/-- Through-point affine halfspace depth, exactly in the normalized
exponential probability law, all real direction vectors. -/
noncomputable def normalizedExpDepth {m : ℕ} (x : Fin m→ℝ) : ℝ≥0∞ :=
  ⨅ θ : Fin m→ℝ, normalizedExpMeasure m {y | 0≤∑ i,(y i-x i)*θ i}

theorem simplexNormalize_measurable {m : ℕ} : Measurable (simplexNormalize (m:=m)) := by
  apply measurable_pi_lambda
  intro i
  exact (measurable_pi_apply i).div (Finset.measurable_sum Finset.univ (fun j _=>measurable_pi_apply j))

theorem expMeasure_ae_positive (r : ℝ) (hr : 0<r) : ∀ᵐ x ∂expMeasure r,0<x := by
  letI : IsProbabilityMeasure (expMeasure r) := isProbabilityMeasureExponential hr
  have hzero : expMeasure r (Iic 0)=0 := by
    rw [←ofReal_cdf (expMeasure r) 0,show cdf (expMeasure r) 0=exponentialCDFReal r 0 from rfl,
      exponentialCDFReal_eq hr,if_pos le_rfl]
    simp
  rw [ae_iff]
  simpa only [not_lt,Set.mem_Iic] using hzero

theorem unit_exp_product_sum_positive {m : ℕ} (hm : 0<m) :
    ∀ᵐ y ∂Measure.pi (fun _ : Fin m=>expMeasure 1), 0<∑ i,y i := by
  let ν := fun _ : Fin m=>expMeasure 1
  letI instν : ∀ i,IsProbabilityMeasure (ν i) := fun _=>isProbabilityMeasureExponential zero_lt_one
  have hcoord (i : Fin m) : ∀ᵐ y ∂Measure.pi ν,0<y i := by
    have hp := expMeasure_ae_positive 1 zero_lt_one
    rw [←show ν i=expMeasure 1 from rfl,←@finite_pi_coordinate_law _ _ ν instν i] at hp
    exact ae_of_ae_map (measurable_pi_apply i).aemeasurable hp
  filter_upwards [ae_all_iff.2 hcoord] with y hy
  exact Finset.sum_pos (fun i _=>hy i) ⟨⟨0,hm⟩,Finset.mem_univ _⟩

theorem simplexNormalize_sum_one {m : ℕ} (y : Fin m→ℝ) (hy : 0<∑ i,y i) :
    ∑ i,simplexNormalize y i=1 := by
  unfold simplexNormalize
  rw [←Finset.sum_div,div_self (ne_of_gt hy)]

/-- Exact normalized affine through-point halfspace equals exponential
linear halfspace with coefficients recentered at x. -/
theorem normalized_halfspace_measure_eq {m : ℕ} (hm : 0<m) (x θ : Fin m→ℝ)
    (hxsum : ∑ i,x i=1) :
    normalizedExpMeasure m {y | 0≤∑ i,(y i-x i)*θ i} =
      (Measure.pi (fun _ : Fin m=>expMeasure 1))
        {y | 0≤∑ i,(θ i-(∑ j,θ j*x j))*y i} := by
  let A : Set (Fin m→ℝ) := {y | 0≤∑ i,(y i-x i)*θ i}
  have hA : MeasurableSet A := measurableSet_le measurable_const
    (Finset.measurable_sum Finset.univ (fun i _=>
      ((measurable_pi_apply i).sub measurable_const).mul measurable_const))
  unfold normalizedExpMeasure
  change Measure.map simplexNormalize (Measure.pi (fun _ : Fin m=>expMeasure 1)) A=_
  rw [Measure.map_apply simplexNormalize_measurable hA]
  apply measure_congr
  filter_upwards [unit_exp_product_sum_positive hm] with y hy
  change (0≤∑ i,(simplexNormalize y i-x i)*θ i) = (0≤∑ i,(θ i-(∑ j,θ j*x j))*y i)
  apply propext
  have hnorm := simplexNormalize_sum_one y hy
  have heq : ∑ i,(simplexNormalize y i-x i)*θ i =
    (∑ i,(θ i-(∑ j,θ j*x j))*y i)/(∑ j,y j) := by
    have hterm (i : Fin m) : (simplexNormalize y i-x i)*θ i =
      θ i*simplexNormalize y i-θ i*x i := by ring
    rw [show (∑ i,(simplexNormalize y i-x i)*θ i)=
      ∑ i,(θ i*simplexNormalize y i-θ i*x i) by
        apply Finset.sum_congr rfl; intro i hi; exact hterm i,
      Finset.sum_sub_distrib]
    unfold simplexNormalize
    simp_rw [←mul_div_assoc]
    rw [←Finset.sum_div]
    rw [show (∑ i,(θ i-(∑ j,θ j*x j))*y i)=
      ∑ i,(θ i*y i-(∑ j,θ j*x j)*y i) by
        apply Finset.sum_congr rfl; intro i hi; ring,
      Finset.sum_sub_distrib,←Finset.mul_sum]
    field_simp [ne_of_gt hy]
    ring
  rw [heq]
  exact (le_div_iff₀ hy).trans (by rw [zero_mul])

theorem recentered_direction_dot_zero {m : ℕ} (x θ : Fin m→ℝ)
    (hxsum : ∑ i,x i=1) :
    ∑ i,(θ i-(∑ j,θ j*x j))*x i=0 := by
  rw [show (∑ i,(θ i-(∑ j,θ j*x j))*x i)=
    ∑ i,(θ i*x i-(∑ j,θ j*x j)*x i) by
      apply Finset.sum_congr rfl; intro i hi; ring,
    Finset.sum_sub_distrib,←Finset.mul_sum,hxsum,mul_one,sub_self]

theorem normalizedExpDepth_eq_exponentialDepth {m : ℕ} (hm : 0<m) (x : Fin m→ℝ)
    (hxsum : ∑ i,x i=1) :
    normalizedExpDepth x=exponentialSimplexDepth x := by
  unfold normalizedExpDepth exponentialSimplexDepth
  apply le_antisymm
  · apply le_iInf
    intro b
    refine (iInf_le _ b.val).trans ?_
    rw [normalized_halfspace_measure_eq hm x b.val hxsum,b.property]
    simp
  · apply le_iInf
    intro θ
    rw [normalized_halfspace_measure_eq hm x θ hxsum]
    let b : {b : Fin m→ℝ // ∑ i,b i*x i=0} :=
      ⟨fun i=>θ i-(∑ j,θ j*x j),recentered_direction_dot_zero x θ hxsum⟩
    exact iInf_le _ b

/-- Two-sided pointwise barrier depth in the normalized exponential simplex
probability model, with the exact affine halfspace parameter. The separate
identification of this normalized law with intrinsic uniform volume is
classical and already present in Pegden's other formalization. -/
theorem normalizedExpDepth_barrier {m : ℕ} (hm : 0<m) (x : Fin m→ℝ)
    (hx : ∀ i,0<x i) (hxsum : ∑ i,x i=1) :
    ENNReal.ofReal (Real.exp (-barrier x)*Real.exp (-1)/(1048576*(9:ℝ)^4*(1+(m:ℝ)))) ≤
      normalizedExpDepth x ∧
    normalizedExpDepth x≤ENNReal.ofReal (Real.exp (-barrier x)) := by
  rw [normalizedExpDepth_eq_exponentialDepth hm x hxsum]
  exact exponentialSimplexDepth_barrier hm x hx hxsum

#print axioms FPT.normalizedExpDepth_barrier
end FPT
