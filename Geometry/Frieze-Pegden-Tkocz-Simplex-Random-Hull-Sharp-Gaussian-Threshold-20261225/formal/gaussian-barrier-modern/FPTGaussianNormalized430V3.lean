module

public import FPTGaussianFinite430V3
public import Mathlib.MeasureTheory.Measure.Portmanteau
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.FunProp

@[expose] public section

open MeasureTheory Measure ProbabilityTheory Set Filter Finset
open scoped ENNReal Topology BigOperators

namespace FPTGaussian

noncomputable def simplexNormalize430 (n : ℕ) (y : Fin n→ℝ) : Fin n→ℝ :=
  fun i=> y i / (∑ j,y j)

theorem simplexNormalize430_measurable (n : ℕ) : Measurable (simplexNormalize430 n) := by
  unfold simplexNormalize430
  fun_prop

noncomputable def normalizedExpLaw430 (n : ℕ) : Measure (Fin n→ℝ) :=
  (finiteExpLaw n).map (simplexNormalize430 n)

instance normalizedExpLaw430_probability (n : ℕ) :
    IsProbabilityMeasure (normalizedExpLaw430 n) :=
  Measure.isProbabilityMeasure_map (simplexNormalize430_measurable n).aemeasurable

noncomputable def normalizedSimplexBarrier430 (n : ℕ) (x : Fin n→ℝ) : ℝ :=
  -∑ i,Real.log ((n:ℝ)*x i)

noncomputable def normalizedSimplexBarrierCentered430 (n : ℕ) (x : Fin n→ℝ) : ℝ :=
  (Real.sqrt (n:ℝ))⁻¹*(normalizedSimplexBarrier430 n x-(n:ℝ)*Real.eulerMascheroniConstant)

theorem normalizedSimplexBarrierCentered430_measurable (n : ℕ) :
    Measurable (normalizedSimplexBarrierCentered430 n) := by
  unfold normalizedSimplexBarrierCentered430 normalizedSimplexBarrier430
  fun_prop

theorem unit_exp_ae_pos430 : ∀ᵐ x ∂expMeasure 1, 0<x := by
  letI : IsProbabilityMeasure (expMeasure 1) := isProbabilityMeasure_expMeasure zero_lt_one
  rw [ae_iff]
  simp only [not_lt]
  change expMeasure 1 (Iic (0:ℝ))=0
  rw [←ofReal_cdf,cdf_expMeasure_eq zero_lt_one]
  simp

theorem finite_exp_all_coordinates_pos430 (n : ℕ) :
    ∀ᵐ y ∂finiteExpLaw n, ∀ i,0<y i := by
  letI : IsProbabilityMeasure (expMeasure 1) := isProbabilityMeasure_expMeasure zero_lt_one
  rw [ae_all_iff]
  intro i
  have h := unit_exp_ae_pos430
  rw [←(measurePreserving_eval (μ:=fun _ : Fin n=>expMeasure 1) i).map_eq] at h
  change ∀ᵐ x ∂(finiteExpLaw n).map (fun y : Fin n→ℝ=>y i),0<x at h
  exact (ae_map_iff (μ:=finiteExpLaw n) (f:=fun y : Fin n→ℝ=>y i)
    (measurable_pi_apply i).aemeasurable (p:=fun x : ℝ=>0<x)
    (measurableSet_Ioi (a:=(0:ℝ)))).mp h

theorem normalized_exp_barrier_centered_ae_eq (n : ℕ) :
    (normalizedSimplexBarrierCentered430 n ∘ simplexNormalize430 n) =ᵐ[finiteExpLaw n]
      finiteExpBarrierCentered n := by
  filter_upwards [finite_exp_all_coordinates_pos430 n] with y hy
  by_cases hn : n=0
  · simp [hn,normalizedSimplexBarrierCentered430,finiteExpBarrierCentered]
  · have hp : 0<n := Nat.pos_of_ne_zero hn
    change normalizedSimplexBarrierCentered430 n (simplexNormalize430 n y)=finiteExpBarrierCentered n y
    unfold normalizedSimplexBarrierCentered430 finiteExpBarrierCentered
      normalizedSimplexBarrier430 simplexNormalize430
    rw [normalized_finite_exp_barrier n hp y hy]

/-- Nondegenerate CLT of the barrier under the actual normalized simplex
coordinate laws: the exponential product is explicitly pushed forward, not
an assumed normalization identity. -/
theorem normalized_exp_simplex_barrier_clt :
    TendstoInDistribution normalizedSimplexBarrierCentered430 atTop (id : ℝ→ℝ)
      normalizedExpLaw430 (gaussianReal 0 unitExpCostVariance.toNNReal) := by
  have h := finite_exp_barrier_clt
  refine ⟨fun n=>(normalizedSimplexBarrierCentered430_measurable n).aemeasurable,
    h.aemeasurable_limit,?_⟩
  convert h.tendsto using 2 with n
  apply Subtype.ext
  change (normalizedExpLaw430 n).map (normalizedSimplexBarrierCentered430 n)=_
  unfold normalizedExpLaw430
  rw [Measure.map_map (normalizedSimplexBarrierCentered430_measurable n)
    (simplexNormalize430_measurable n)]
  exact Measure.map_congr (normalized_exp_barrier_centered_ae_eq n)

/-- Distribution-function version for every real level, using the absence
of Gaussian atoms and the actual positive variance. -/
theorem normalized_exp_simplex_barrier_cdf_limit (t : ℝ) :
    Tendsto (fun n : ℕ=>(normalizedExpLaw430 n)
      {x | normalizedSimplexBarrierCentered430 n x≤t}) atTop
      (𝓝 (gaussianReal 0 unitExpCostVariance.toNNReal (Iic t))) := by
  have h := normalized_exp_simplex_barrier_clt
  have hvar : unitExpCostVariance.toNNReal ≠ 0 :=
    ne_of_gt (Real.toNNReal_pos.mpr unit_exp_cost_variance_pos)
  letI : NoAtoms (gaussianReal 0 unitExpCostVariance.toNNReal) := noAtoms_gaussianReal hvar
  have hbdry : ((gaussianReal 0 unitExpCostVariance.toNNReal).map id) (frontier (Iic t))=0 := by
    simp
  have hlim := ProbabilityMeasure.tendsto_measure_of_null_frontier_of_tendsto' h.tendsto hbdry
  convert hlim using 2 with n
  · change (normalizedExpLaw430 n) {x | normalizedSimplexBarrierCentered430 n x≤t} =
      ((normalizedExpLaw430 n).map (normalizedSimplexBarrierCentered430 n)) (Iic t)
    rw [Measure.map_apply (normalizedSimplexBarrierCentered430_measurable n) measurableSet_Iic]
    rfl
  · simp

#print axioms normalized_exp_simplex_barrier_clt
#print axioms normalized_exp_simplex_barrier_cdf_limit
end FPTGaussian
