import FPTJointCapture
import FPTBarrierConcentration

open MeasureTheory ProbabilityTheory Set Finset
open scoped ENNReal BigOperators

namespace FPT

theorem barrier_measurable (m : ℕ) : Measurable (barrier (m:=m)) := by
  unfold barrier
  exact (Finset.measurable_sum Finset.univ
    (fun i _=>Real.measurable_log.comp (measurable_const.mul (measurable_pi_apply i)))).neg

/-- Good target region has explicit normalized exponential probability,
at the actual Euler–Mascheroni barrier scale. -/
theorem normalized_target_barrier_good (m : ℕ) (hm : 0<m) (ε : ℝ) (hε : 0<ε) :
    normalizedExpMeasure m {x | ¬((∀ i,0<x i) ∧ (∑ i,x i=1) ∧
      barrier x≤(m:ℝ)*(Real.eulerMascheroniConstant+ε))} ≤
      ENNReal.ofReal (variance exponentialCost (expMeasure 1)/((m:ℝ)*ε^2)) := by
  let A : Set (Fin m→ℝ) := {x | (∀ i,0<x i) ∧ (∑ i,x i=1) ∧
      barrier x≤(m:ℝ)*(Real.eulerMascheroniConstant+ε)}
  have hp : MeasurableSet {x : Fin m→ℝ | ∀ i,0<x i} := by
    rw [show {x : Fin m→ℝ | ∀ i,0<x i}=(⋂ i : Fin m,{x : Fin m→ℝ | 0<x i}) by ext y; simp]
    exact MeasurableSet.iInter fun i=>measurableSet_lt measurable_const (measurable_pi_apply i)
  have hA : MeasurableSet A := hp.inter ((measurableSet_eq_fun
    (Finset.measurable_sum Finset.univ (fun i _=>measurable_pi_apply i)) measurable_const).inter
    (measurableSet_le (barrier_measurable m) measurable_const))
  change normalizedExpMeasure m Aᶜ≤_
  unfold normalizedExpMeasure
  rw [Measure.map_apply simplexNormalize_measurable hA.compl]
  change (unitExpProduct m) (simplexNormalize ⁻¹' Aᶜ)≤_
  refine (measure_mono_ae ?_).trans (normalized_barrier_upper_concentration m hm ε hε)
  filter_upwards [unitExpProduct_coordinates_positive m] with y hy
  intro hn
  have hS : 0<∑ i,y i := Finset.sum_pos (fun i _=>hy i) ⟨⟨0,hm⟩,Finset.mem_univ _⟩
  have hnpos (i : Fin m) : 0<simplexNormalize y i := div_pos (hy i) hS
  have hnsum := simplexNormalize_sum_one y hS
  change simplexNormalize y∉A at hn
  have hbar : ¬barrier (simplexNormalize y)≤(m:ℝ)*(Real.eulerMascheroniConstant+ε) :=
    fun h=>hn ⟨hnpos,hnsum,h⟩
  exact (lt_of_not_ge hbar).le

/-- Fully explicit finite expected missing-mass bound in the normalized
exponential simplex model, with the Euler–Mascheroni critical exponent.
The outer joint event is actual randomized convex-hull miss. -/
theorem normalized_exp_sharp_upper_finite {m N : ℕ} (hm : 0<m) (hN : 0<N)
    (ε : ℝ) (hε : 0<ε) :
    let q := Real.exp (-(m:ℝ)*(Real.eulerMascheroniConstant+ε))*Real.exp (-1)/
      (1048576*(9:ℝ)^4*(1+(m:ℝ)))
    ((normalizedExpMeasure m).prod (unitExpSample m N))
      {w : (Fin m→ℝ)×(Fin N→Fin m→ℝ) |
        w.1∉convexHull ℝ (Set.range (fun n=>simplexNormalize (w.2 n)))} ≤
       ENNReal.ofReal (variance exponentialCost (expMeasure 1)/((m:ℝ)*ε^2))+
       ENNReal.ofReal (Real.exp ((m:ℝ)*Real.log (131*(m:ℝ)/q^2)-(N:ℝ)*q/2)) := by
  dsimp only
  let q := Real.exp (-(m:ℝ)*(Real.eulerMascheroniConstant+ε))*Real.exp (-1)/
      (1048576*(9:ℝ)^4*(1+(m:ℝ)))
  let A : Set (Fin m→ℝ) := {x | (∀ i,0<x i) ∧ (∑ i,x i=1) ∧
      barrier x≤(m:ℝ)*(Real.eulerMascheroniConstant+ε)}
  let ν := normalizedExpMeasure m
  letI : IsProbabilityMeasure ν := by
    unfold ν normalizedExpMeasure
    change IsProbabilityMeasure (Measure.map simplexNormalize (unitExpProduct m))
    exact isProbabilityMeasure_map simplexNormalize_measurable.aemeasurable
  have hp : MeasurableSet {x : Fin m→ℝ | ∀ i,0<x i} := by
    rw [show {x : Fin m→ℝ | ∀ i,0<x i}=(⋂ i : Fin m,{x : Fin m→ℝ | 0<x i}) by ext y; simp]
    exact MeasurableSet.iInter fun i=>measurableSet_lt measurable_const (measurable_pi_apply i)
  have hA : MeasurableSet A := hp.inter ((measurableSet_eq_fun
    (Finset.measurable_sum Finset.univ (fun i _=>measurable_pi_apply i)) measurable_const).inter
    (measurableSet_le (barrier_measurable m) measurable_const))
  have hq : 0<q := by unfold q; positivity
  have hgood (x : Fin m→ℝ) (hx : x∈A) :
      (∀ i,0<x i) ∧ (∑ i,x i=1) ∧ ENNReal.ofReal q≤exponentialSimplexDepth x := by
    refine ⟨hx.1,hx.2.1,?_⟩
    apply le_trans _ (exponentialSimplexDepth_lower hm x hx.1 hx.2.1)
    apply ENNReal.ofReal_le_ofReal
    unfold q
    have h := Real.exp_le_exp.mpr (show -(m:ℝ)*(Real.eulerMascheroniConstant+ε)≤-barrier x by linarith [hx.2.2])
    exact div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_right h (Real.exp_nonneg _)) (by positivity)
  have hq1 : q≤1 := by
    unfold q
    have hγ : 0<Real.eulerMascheroniConstant := (by norm_num : (0:ℝ)<1/2).trans Real.one_half_lt_eulerMascheroniConstant
    have ha : Real.exp (-(m:ℝ)*(Real.eulerMascheroniConstant+ε))≤1 := Real.exp_le_one_iff.mpr (mul_nonpos_of_nonpos_of_nonneg (neg_nonpos.mpr (by positivity)) (by positivity))
    have hb : Real.exp (-1)≤1 := Real.exp_le_one_iff.mpr (by norm_num)
    have hn : Real.exp (-(m:ℝ)*(Real.eulerMascheroniConstant+ε))*Real.exp (-1)≤1 := by
      simpa using mul_le_mul ha hb (Real.exp_nonneg _) (by norm_num : (0:ℝ)≤1)
    apply (div_le_one (by positivity)).mpr
    have hm0 : 0≤(m:ℝ) := by positivity
    nlinarith
  have h := joint_normalized_exp_hull_miss_exp_bound hm hN ν A hA q hq hq1 hgood
  have htail := normalized_target_barrier_good m hm ε hε
  exact h.trans (add_le_add_right htail _)

#print axioms FPT.normalized_exp_sharp_upper_finite
end FPT
