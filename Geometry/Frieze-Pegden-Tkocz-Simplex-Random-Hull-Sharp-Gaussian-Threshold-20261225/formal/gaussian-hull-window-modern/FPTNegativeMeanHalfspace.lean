module

public import FPTTiltedLaplaceLaw
public import FPTProductTilt
public import FPTBarrier

@[expose] public section

open MeasureTheory ProbabilityTheory Finset Set
open scoped ENNReal BigOperators

namespace FPT

theorem expProduct_likelihood_to_unit {m : ℕ} (r : Fin m→ℝ)
    (hr : ∀ i,0<r i) (y : Fin m→ℝ) :
    (∏ i,expRateLikelihood (r i) 1 (y i)) =
      ENNReal.ofReal (Real.exp (-(∑ i,Real.log (r i))-expTiltLinear r y)) := by
  have he (i : Fin m) : expRateLikelihood (r i) 1 (y i) =
      ENNReal.ofReal (Real.exp (-Real.log (r i)+(r i-1)*y i)) := by
    unfold expRateLikelihood
    rw [Real.exp_add,Real.exp_neg,Real.exp_log (hr i),one_div]
  rw [show (∏ i,expRateLikelihood (r i) 1 (y i)) =
      ∏ i,ENNReal.ofReal (Real.exp (-Real.log (r i)+(r i-1)*y i)) by
        apply Finset.prod_congr rfl; intro i hi; exact he i,
    ←ENNReal.ofReal_prod_of_nonneg (fun _ _=>Real.exp_nonneg _),←Real.exp_sum]
  congr 2
  unfold expTiltLinear
  rw [Finset.sum_add_distrib,Finset.sum_neg_distrib]
  have hsum : (∑ i,(r i-1)*y i) = -(∑ i,(1-r i)*y i) := by
    rw [←Finset.sum_neg_distrib]
    apply Finset.sum_congr rfl
    intro i hi
    ring
  rw [hsum]
  ring

/-- The actual negative-mean through-point halfspace probability in the
independent exponential representation of the simplex, with an explicit
uniform lower barrier multiplier. No analytic anti-concentration assumed. -/
theorem negative_mean_exp_halfspace_lower {m : ℕ} (hm : 0<m) (x b : Fin m→ℝ)
    (hx : ∀ i,0<x i) (hxsum : ∑ i,x i=1) (hbx : ∑ i,b i*x i=0)
    (hneg : ∑ i,b i<0) :
    ENNReal.ofReal (Real.exp (-barrier x)*Real.exp (-1)/(1048576*(9:ℝ)^4*(1+(m:ℝ)))) ≤
      (Measure.pi (fun _ : Fin m=>expMeasure 1)) {y : Fin m→ℝ | 0≤∑ i,b i*y i} := by
  obtain ⟨t,ht,hr,hc⟩ := exists_centered_tilt b hneg (through_point_has_positive x b hx hbx hneg)
  let r := tiltedRate b t
  let Z := expTiltLinear r
  let V : ℝ := ∑ i,((r i)⁻¹-1)^2
  let s := Real.sqrt V
  let μ := Measure.pi (fun i=>expMeasure (r i))
  let A : Set (Fin m→ℝ) := {y | 0≤∑ i,b i*y i}
  have hA : MeasurableSet A := measurableSet_le measurable_const
    (Finset.measurable_sum Finset.univ (fun i _=>measurable_const.mul (measurable_pi_apply i)))
  have hsum : ∑ i,((r i)⁻¹-1)=0 := by
    rw [Finset.sum_sub_distrib,reciprocal_rate_sum b t hr hc]
    simp
  have hnonunit : ∃ i,r i≠1 := by
    obtain ⟨i,hi⟩ := through_point_has_positive x b hx hbx hneg
    refine ⟨i,?_⟩
    unfold r tiltedRate
    nlinarith [mul_pos ht hi]
  have hV0 : 0≤V := Finset.sum_nonneg fun i _=>sq_nonneg _
  have hV : V≤(m:ℝ)^2 := tilted_variance_bound b t hr hc
  have hs0 : 0≤s := Real.sqrt_nonneg _
  have hs2 : s^2=V := Real.sq_sqrt hV0
  have hsm : s≤(m:ℝ) := by nlinarith
  have hLap := tilted_product_laplace_lower r hr hsum hnonunit
  have hZA (y : Fin m→ℝ) : Z y=t*(∑ i,b i*y i) := by
    unfold Z expTiltLinear r tiltedRate
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro i hi
    ring
  have hset : {y : Fin m→ℝ | 0≤Z y}=A := by
    ext y
    simp only [Set.mem_setOf_eq,A,hZA]
    exact ⟨fun h=>nonneg_of_mul_nonneg_right h ht, fun h=>mul_nonneg ht.le h⟩
  rw [hset] at hLap
  have hconst : Real.exp (-1)/(1048576*(9:ℝ)^4*(1+(m:ℝ))) ≤
      Real.exp (-1)/(1048576*(9:ℝ)^4*(1+s)) := by
    apply div_le_div_of_nonneg_left (Real.exp_nonneg _) (by positivity)
    exact mul_le_mul_of_nonneg_left (add_le_add_right hsm _) (by norm_num)
  have hLap' : ENNReal.ofReal (Real.exp (-1)/(1048576*(9:ℝ)^4*(1+(m:ℝ)))) ≤
      ∫⁻ y in A, ENNReal.ofReal (Real.exp (-Z y)) ∂μ :=
    (ENNReal.ofReal_le_ofReal hconst).trans hLap
  have hden := expProduct_change_rates r (fun _=>1) hr (fun _=>zero_lt_one)
  have hlog := tilt_log_normalization hm x b t hx hxsum hbx hr
  change _ ≤ (Measure.pi (fun _ : Fin m=>expMeasure 1)) A
  rw [←hden,withDensity_apply _ hA]
  calc
    _ = ENNReal.ofReal (Real.exp (-barrier x)) *
      ENNReal.ofReal (Real.exp (-1)/(1048576*(9:ℝ)^4*(1+(m:ℝ)))) := by
        rw [←ENNReal.ofReal_mul (Real.exp_nonneg _)]
        congr 1
        ring
    _ ≤ ENNReal.ofReal (Real.exp (-barrier x)) *
        (∫⁻ y in A, ENNReal.ofReal (Real.exp (-Z y)) ∂μ) := mul_le_mul_left' hLap' _
    _ ≤ _ := by
      rw [←lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
      apply lintegral_mono
      intro y
      dsimp only
      rw [←ENNReal.ofReal_mul (Real.exp_nonneg _),←Real.exp_add,
        expProduct_likelihood_to_unit r hr y]
      apply ENNReal.ofReal_le_ofReal
      apply Real.exp_le_exp.mpr
      linarith
#print axioms FPT.negative_mean_exp_halfspace_lower
end FPT
