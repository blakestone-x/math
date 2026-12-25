import FPTStripAndMargin
import FPTExpLogMoment
import Mathlib.Probability.Variance

open MeasureTheory ProbabilityTheory Set Finset
open scoped ENNReal BigOperators

namespace FPT

noncomputable def exponentialCost (y : ℝ) := y-1-Real.log y

theorem exponentialCost_memLp : MemLp exponentialCost 2 (expMeasure 1) := by
  letI : IsProbabilityMeasure (expMeasure 1) := isProbabilityMeasureExponential zero_lt_one
  have h1 : MemLp (fun x : ℝ=>x) 2 (expMeasure 1) :=
    (memLp_two_iff_integrable_sq measurable_id.aestronglyMeasurable).mpr
      (exponential_pow_integrable 1 zero_lt_one 2)
  have hlog : MemLp Real.log 2 (expMeasure 1) :=
    (memLp_two_iff_integrable_sq Real.measurable_log.aestronglyMeasurable).mpr unit_exp_log_sq_integrable
  exact (h1.sub (memLp_const (1:ℝ))).sub hlog

theorem exponentialCost_mean :
    ∫ y,exponentialCost y ∂expMeasure 1 = Real.eulerMascheroniConstant := by
  letI : IsProbabilityMeasure (expMeasure 1) := isProbabilityMeasureExponential zero_lt_one
  have h1 := exponential_pow_integrable 1 zero_lt_one 1
  simp only [pow_one] at h1
  have hm := exponential_raw_moment 1 zero_lt_one 1
  norm_num at hm
  unfold exponentialCost
  have hsub : Integrable (fun y : ℝ=>y-1) (expMeasure 1) := h1.sub (integrable_const 1)
  rw [integral_sub hsub unit_exp_log_integrable,integral_sub h1 (integrable_const 1),
    hm,integral_const,measureReal_univ_eq_one,one_smul,unit_exp_log_mean]
  ring

/-- Exact finite independent-sample Chebyshev bound for any square-integrable
measurable transform of the actual unit exponential coordinates. -/
theorem exp_iid_sum_concentration (m : ℕ) (hm : 0<m) (g : ℝ→ℝ)
    (hg : Measurable g) (hLp : MemLp g 2 (expMeasure 1)) (ε : ℝ) (hε : 0<ε) :
    (unitExpProduct m) {y | (m:ℝ)*ε≤|(∑ i,g (y i))-(m:ℝ)*(∫ z,g z ∂expMeasure 1)|} ≤
      ENNReal.ofReal (variance g (expMeasure 1)/((m:ℝ)*ε^2)) := by
  let μ := unitExpProduct m
  letI : IsProbabilityMeasure (expMeasure 1) := isProbabilityMeasureExponential zero_lt_one
  let X : Fin m→(Fin m→ℝ)→ℝ := fun i y=>g (y i)
  let a := ∫ z,g z ∂expMeasure 1
  have hX (i : Fin m) : Measurable (X i) := hg.comp (measurable_pi_apply i)
  have hXi (i : Fin m) : MemLp (X i) 2 μ := by
    have h := hLp
    rw [←unitExpProduct_coordinate m i] at h
    exact (memLp_map_measure_iff hg.aestronglyMeasurable (measurable_pi_apply i).aemeasurable).mp h
  have hI : iIndepFun X μ := (unitExpProduct_independent m).comp (fun _=>g) (fun _=>hg)
  have hmean (i : Fin m) : ∫ y,X i y ∂μ=a := by
    unfold a X
    rw [←integral_map (measurable_pi_apply i).aemeasurable hg.aemeasurable.aestronglyMeasurable,
      unitExpProduct_coordinate m i]
  have hv (i : Fin m) : variance (X i) μ=variance g (expMeasure 1) := by
    rw [variance_def' (hXi i),variance_def' hLp]
    have hh : (∫ y,X i y^2 ∂μ)=(∫ z,g z^2 ∂expMeasure 1) := by
      unfold X
      have hmap : (∫ z : ℝ,g z^2 ∂Measure.map (fun y : Fin m→ℝ=>y i) μ) = ∫ y : Fin m→ℝ,g (y i)^2 ∂μ :=
        integral_map (μ:=μ) (measurable_pi_apply i).aemeasurable (hg.pow_const 2).aemeasurable.aestronglyMeasurable
      rw [←hmap,show μ=unitExpProduct m from rfl,unitExpProduct_coordinate m i]
    simp only [Pi.pow_apply]
    rw [hh,hmean i]
  have hS : MemLp (∑ i,X i) 2 μ := memLp_finset_sum' _ (fun i _=>hXi i)
  have hSmean : ∫ y,(∑ i,X i) y ∂μ=(m:ℝ)*a := by
    simp only [Finset.sum_apply]
    rw [integral_finset_sum _ (fun i _=>(hXi i).integrable one_le_two)]
    simp [hmean,nsmul_eq_mul]
  have hSvar : variance (∑ i,X i) μ=(m:ℝ)*variance g (expMeasure 1) := by
    rw [IndepFun.variance_sum (fun i _=>hXi i) (fun i _ j _ hij=>hI.indepFun hij)]
    simp [hv,nsmul_eq_mul]
  have hh := meas_ge_le_variance_div_sq hS (mul_pos (by positivity : 0<(m:ℝ)) hε)
  rw [hSmean,hSvar] at hh
  simp only [Finset.sum_apply,X] at hh
  convert hh using 2
  field_simp [hε.ne',show (m:ℝ)≠0 by positivity]
  ring

/-- Upper concentration of the exact normalized simplex barrier at the Euler–
Mascheroni constant. In the actual normalized-exponential model, the
probability of an excess εm is O(1/m). -/
theorem normalized_barrier_upper_concentration (m : ℕ) (hm : 0<m) (ε : ℝ) (hε : 0<ε) :
    (unitExpProduct m) {y | (m:ℝ)*(Real.eulerMascheroniConstant+ε)≤barrier (simplexNormalize y)} ≤
      ENNReal.ofReal (variance exponentialCost (expMeasure 1)/((m:ℝ)*ε^2)) := by
  have hg : Measurable exponentialCost := by unfold exponentialCost; fun_prop
  have h := exp_iid_sum_concentration m hm exponentialCost hg exponentialCost_memLp ε hε
  rw [exponentialCost_mean] at h
  refine (measure_mono_ae ?_).trans h
  filter_upwards [unitExpProduct_coordinates_positive m] with y hy
  intro hbar
  have hcost := barrier_normalized_upper hm y hy
  change (m:ℝ)*(Real.eulerMascheroniConstant+ε)≤barrier (simplexNormalize y) at hbar
  change barrier (simplexNormalize y)≤∑ i,exponentialCost (y i) at hcost
  have he : (m:ℝ)*ε≤(∑ i,exponentialCost (y i))-(m:ℝ)*Real.eulerMascheroniConstant := by linarith
  exact he.trans (le_abs_self _)

#print axioms FPT.normalized_barrier_upper_concentration
end FPT
