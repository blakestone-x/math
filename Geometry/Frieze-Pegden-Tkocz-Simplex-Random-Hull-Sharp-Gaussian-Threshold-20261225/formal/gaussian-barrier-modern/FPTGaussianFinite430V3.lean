module

public import FPTGaussianUnitExp430V3
public import Mathlib.Probability.Independence.Basic
public import Mathlib.MeasureTheory.Constructions.Pi
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.FunProp

@[expose] public section

open MeasureTheory Measure ProbabilityTheory Set Filter Finset
open scoped ENNReal Topology BigOperators

namespace FPTGaussian

/-- The actual Gaussian variance is strictly positive, even without its
closed-form evaluation. -/
theorem unit_exp_cost_variance_pos : 0 < unitExpCostVariance := by
  letI : IsProbabilityMeasure (expMeasure 1) := isProbabilityMeasure_expMeasure zero_lt_one
  have hLpId : MemLp (id : ℝ→ℝ) 2 (expMeasure 1) :=
    (memLp_two_iff_integrable_sq (by fun_prop)).mpr
      (by simpa using exponential_pow_integrable 1 zero_lt_one 2)
  have hlogId : MemLp Real.log 2 (expMeasure 1) :=
    (memLp_two_iff_integrable_sq Real.measurable_log.aestronglyMeasurable).mpr unit_exp_log_sq_integrable
  have hC : MemLp (fun x : ℝ=>x-1-Real.log x) 2 (expMeasure 1) :=
    (hLpId.sub (memLp_const 1)).sub hlogId
  by_contra! h
  have hz : unitExpCostVariance=0 := le_antisymm h (variance_nonneg _ _)
  have hae := ae_eq_integral_of_variance_eq_zero hC hz
  rw [unit_exp_barrier_cost_mean, ae_iff] at hae
  have hzero : expMeasure 1 (Ioc (1:ℝ) (5/4))=0 := by
    apply measure_mono_null _ hae
    intro x hx
    change ¬(x-1-Real.log x=Real.eulerMascheroniConstant)
    intro he
    have hl := Real.log_nonneg hx.1.le
    linarith [hx.2,Real.one_half_lt_eulerMascheroniConstant]
  have hsub : Iic (1:ℝ) ⊆ Iic (5/4:ℝ) := Iic_subset_Iic.mpr (by norm_num)
  have hd : Iic (5/4:ℝ) \ Iic (1:ℝ) = Ioc (1:ℝ) (5/4:ℝ) := by
    ext x
    simp
  have hi : Iic (5/4:ℝ) ∩ Iic (1:ℝ) = Iic (1:ℝ) := inter_eq_right.mpr hsub
  have hadd := measure_diff_add_inter (μ:=expMeasure 1) (Iic (5/4:ℝ)) (t:=Iic (1:ℝ)) measurableSet_Iic
  rw [hd,hi,hzero,zero_add] at hadd
  have h1 := ofReal_cdf (μ:=expMeasure 1) (1:ℝ)
  have h2 := ofReal_cdf (μ:=expMeasure 1) (5/4:ℝ)
  rw [cdf_expMeasure_eq zero_lt_one,if_pos (by norm_num),one_mul] at h1 h2
  rw [←h1,←h2] at hadd
  have hp : Real.exp (-(5/4:ℝ)) < Real.exp (-(1:ℝ)) := Real.exp_lt_exp.mpr (by norm_num)
  have hpos : 0<1-Real.exp (-(5/4:ℝ)) := by
    linarith [Real.exp_lt_one_iff.mpr (by norm_num : -(5/4:ℝ)<0)]
  exact (ne_of_lt ((ENNReal.ofReal_lt_ofReal_iff hpos).mpr (by linarith))) hadd

noncomputable def finiteExpLaw (n : ℕ) : Measure (Fin n→ℝ) :=
  Measure.pi (fun _ : Fin n=>expMeasure 1)

instance finiteExpLaw_probability (n : ℕ) : IsProbabilityMeasure (finiteExpLaw n) := by
  letI : IsProbabilityMeasure (expMeasure 1) := isProbabilityMeasure_expMeasure zero_lt_one
  unfold finiteExpLaw
  infer_instance

/-- The first n coordinates of the actual countable product have the actual
finite product law. -/
theorem unit_exp_sequence_prefix_law (n : ℕ) :
    unitExpSequenceLaw.map (fun ω : ℕ→ℝ=>fun i : Fin n=>ω i.val)=finiteExpLaw n := by
  letI : IsProbabilityMeasure (expMeasure 1) := isProbabilityMeasure_expMeasure zero_lt_one
  have hI : iIndepFun (fun i : ℕ=>fun ω : ℕ→ℝ=>ω i) unitExpSequenceLaw := by
    exact iIndepFun_infinitePi (P:=fun _ : ℕ=>expMeasure 1)
      (X:=fun _ : ℕ=>(id : ℝ→ℝ)) (fun _=>measurable_id)
  have hIF : iIndepFun (fun i : Fin n=>fun ω : ℕ→ℝ=>ω i.val) unitExpSequenceLaw :=
    iIndepFun.precomp Fin.val_injective hI
  rw [(iIndepFun_iff_map_fun_eq_pi_map (fun i : Fin n=>(measurable_pi_apply i.val).aemeasurable)).mp hIF]
  unfold finiteExpLaw
  congr 1
  funext i
  exact infinitePi_map_eval (fun _ : ℕ=>expMeasure 1) i.val

noncomputable def finiteExpBarrier (n : ℕ) (y : Fin n→ℝ) : ℝ :=
  (n:ℝ)*Real.log ((n:ℝ)⁻¹*(∑ i,y i))-∑ i,Real.log (y i)

noncomputable def finiteExpBarrierCentered (n : ℕ) (y : Fin n→ℝ) : ℝ :=
  (Real.sqrt (n:ℝ))⁻¹*(finiteExpBarrier n y-(n:ℝ)*Real.eulerMascheroniConstant)

theorem finite_exp_barrier_measurable (n : ℕ) : Measurable (finiteExpBarrierCentered n) := by
  unfold finiteExpBarrierCentered finiteExpBarrier
  fun_prop

theorem finite_exp_barrier_prefix_eq (n : ℕ) (ω : ℕ→ℝ) :
    finiteExpBarrierCentered n (fun i : Fin n=>ω i.val)=
      (Real.sqrt (n:ℝ))⁻¹*(barrierX (fun i z=>z i) n ω-(n:ℝ)*Real.eulerMascheroniConstant) := by
  unfold finiteExpBarrierCentered finiteExpBarrier barrierX meanX
  simp only [Fin.sum_univ_eq_sum_range]
  rw [Fin.sum_univ_eq_sum_range (fun j : ℕ=>Real.log (ω j)) n]

/-- CLT on the varying finite-dimensional product laws used in the actual
simplex normalization, not merely on an assumed infinite sequence. -/
theorem finite_exp_barrier_clt :
    TendstoInDistribution finiteExpBarrierCentered atTop (id : ℝ→ℝ)
      finiteExpLaw (gaussianReal 0 unitExpCostVariance.toNNReal) := by
  have h := actual_unit_exp_sequence_barrier_clt
  refine ⟨fun n=>(finite_exp_barrier_measurable n).aemeasurable,h.aemeasurable_limit,?_⟩
  convert h.tendsto using 2 with n
  apply Subtype.ext
  change (finiteExpLaw n).map (finiteExpBarrierCentered n)=_
  rw [←unit_exp_sequence_prefix_law n, Measure.map_map (finite_exp_barrier_measurable n) (by fun_prop)]
  congr 1
  funext ω
  exact finite_exp_barrier_prefix_eq n ω

/-- Identity between the multiplicative simplex barrier of normalized
coordinates and the raw log sample-mean barrier. -/
theorem normalized_finite_exp_barrier (n : ℕ) (hn : 0<n) (y : Fin n→ℝ)
    (hy : ∀ i,0<y i) :
    finiteExpBarrier n y =
      -∑ i, Real.log ((n:ℝ)*(y i/(∑ j,y j))) := by
  have hnR : 0<(n:ℝ) := by positivity
  have hS : 0<∑ j,y j := Finset.sum_pos (fun i _=>hy i) ⟨⟨0,hn⟩,Finset.mem_univ _⟩
  unfold finiteExpBarrier
  rw [Real.log_mul (inv_ne_zero hnR.ne') hS.ne', Real.log_inv]
  simp_rw [Real.log_mul hnR.ne' (div_ne_zero (hy _).ne' hS.ne'),
    Real.log_div (hy _).ne' hS.ne']
  simp [Finset.sum_add_distrib,Finset.sum_sub_distrib,nsmul_eq_mul]
  ring

#print axioms unit_exp_cost_variance_pos
#print axioms unit_exp_sequence_prefix_law
#print axioms finite_exp_barrier_clt
#print axioms normalized_finite_exp_barrier
end FPTGaussian
