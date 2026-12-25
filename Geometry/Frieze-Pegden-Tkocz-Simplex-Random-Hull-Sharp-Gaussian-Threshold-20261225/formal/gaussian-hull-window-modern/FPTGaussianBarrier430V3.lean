module

public import Mathlib.Probability.CentralLimitTheorem
public import Mathlib.Probability.Moments.Variance
public import Mathlib.MeasureTheory.Function.ConvergenceInDistribution
public import Mathlib.Analysis.SpecialFunctions.Log.Basic
public import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.FunProp

@[expose] public section

open MeasureTheory ProbabilityTheory Filter Finset Set
open scoped ENNReal Topology BigOperators

namespace FPTGaussian

/-- Quadratic logarithmic remainder on x≥1/2, using only two elementary
supporting-line inequalities of log. -/
theorem log_remainder_quadratic (x : ℝ) (hx : 1/2≤x) :
    |Real.log x-(x-1)|≤2*(x-1)^2 := by
  have hp : 0<x := by linarith
  have hu := Real.log_le_sub_one_of_pos hp
  have hl := Real.log_le_sub_one_of_pos (inv_pos.mpr hp)
  rw [Real.log_inv] at hl
  rw [abs_of_nonpos (by linarith : Real.log x-(x-1)≤0)]
  have he : x-1-(1-x⁻¹)=(x-1)^2/x := by
    field_simp [hp.ne']
  calc
    _≤x-1-(1-x⁻¹) := by linarith
    _=(x-1)^2/x := he
    _≤_ := by
      apply (div_le_iff₀ hp).mpr
      nlinarith [mul_nonneg (sq_nonneg (x-1)) (sub_nonneg.mpr hx)]

variable {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P]
  (X : ℕ→Ω→ℝ)

noncomputable def meanX (n : ℕ) (ω : Ω) : ℝ :=
  (n:ℝ)⁻¹*(∑ k∈Finset.range n,X k ω)

noncomputable def costX (i : ℕ) (ω : Ω) : ℝ :=
  X i ω - 1 - Real.log (X i ω)

noncomputable def barrierX (n : ℕ) (ω : Ω) : ℝ :=
  (n:ℝ)*Real.log (meanX X n ω) - ∑ i∈Finset.range n,Real.log (X i ω)

noncomputable def remainderX (n : ℕ) (ω : Ω) : ℝ :=
  Real.sqrt (n:ℝ)*(Real.log (meanX X n ω)-(meanX X n ω-1))

/-- For any square-integrable iid real sequence of mean one, the sample
mean has exactly variance v/n. -/
theorem meanX_moments (hLp : MemLp (X 0) 2 P) (hμ : ∫ ω,X 0 ω ∂P=1)
    (hI : iIndepFun X P) (hIdent : ∀ i,IdentDistrib (X i) (X 0) P P)
    (n : ℕ) (hn : 0<n) :
    MemLp (meanX X n) 2 P ∧ (∫ ω,meanX X n ω ∂P)=1 ∧
      variance (meanX X n) P=variance (X 0) P/(n:ℝ) := by
  have hnR : 0<(n:ℝ) := by positivity
  have hXi (i : ℕ) := (hIdent i).memLp_iff.mpr hLp
  have hS : MemLp (∑ i∈Finset.range n,X i) 2 P :=
    memLp_finset_sum' _ fun i _=>hXi i
  have hmean (i : ℕ) : ∫ ω,X i ω ∂P=1 := (hIdent i).integral_eq.trans hμ
  have hSumMean : ∫ ω,(∑ i∈Finset.range n,X i) ω ∂P=(n:ℝ) := by
    simp only [Finset.sum_apply]
    rw [integral_finset_sum _ (fun i _=>(hXi i).integrable one_le_two)]
    simp [hmean]
  have hSumVar : variance (∑ i∈Finset.range n,X i) P=(n:ℝ)*variance (X 0) P := by
    rw [IndepFun.variance_sum (fun i _=>hXi i) (fun i _ j _ hij=>hI.indepFun hij)]
    simp [(hIdent _).variance_eq,nsmul_eq_mul]
  refine ⟨by simpa [meanX,Finset.sum_apply] using hS.const_mul ((n:ℝ)⁻¹),?_,?_⟩
  · unfold meanX
    rw [integral_const_mul]
    simp only [←Finset.sum_apply,hSumMean,inv_mul_cancel₀ hnR.ne']
  · unfold meanX
    rw [show (fun ω=> (n:ℝ)⁻¹*(∑ k∈Finset.range n,X k ω))=
      (fun ω=> (n:ℝ)⁻¹*(∑ k∈Finset.range n,X k) ω) by funext ω; simp only [Finset.sum_apply],
      variance_const_mul,hSumVar]
    field_simp [hnR.ne']

/-- The nonlinear logarithm contributes o_P(1) after sqrt(n) scaling. -/
theorem remainderX_tendstoInMeasure (hLp : MemLp (X 0) 2 P) (hμ : ∫ ω,X 0 ω ∂P=1)
    (hI : iIndepFun X P) (hIdent : ∀ i,IdentDistrib (X i) (X 0) P P) :
    TendstoInMeasure P (remainderX X) atTop (fun _=>0) := by
  rw [tendstoInMeasure_iff_norm]
  intro ε hε
  let v := variance (X 0) P
  have hv : 0≤v := variance_nonneg _ _
  have hbound : ∀ᶠ n : ℕ in atTop,
      P {ω | ε≤‖remainderX X n ω-(0:ℝ)‖} ≤
        ENNReal.ofReal (4*v/(n:ℝ))+ENNReal.ofReal (2*v/(ε*Real.sqrt (n:ℝ))) := by
    filter_upwards [eventually_ge_atTop (1:ℕ)] with n hn
    have hnR : 0<(n:ℝ) := by exact_mod_cast (show 0<n by omega)
    have hs : 0<Real.sqrt (n:ℝ) := Real.sqrt_pos.mpr hnR
    obtain ⟨hM,hMmean,hMvar⟩ := meanX_moments P X hLp hμ hI hIdent n (by omega)
    let t := Real.sqrt (ε/(2*Real.sqrt (n:ℝ)))
    have ht : 0<t := Real.sqrt_pos.mpr (by positivity)
    let A : Set Ω := {ω | 1/2≤|meanX X n ω-1|}
    let B : Set Ω := {ω | t≤|meanX X n ω-1|}
    have hsub : {ω | ε≤‖remainderX X n ω-(0:ℝ)‖}⊆A∪B := by
      intro ω hω
      by_cases hhalf : 1/2≤meanX X n ω
      · right
        have hrem := log_remainder_quadratic _ hhalf
        change ε≤‖remainderX X n ω-(0:ℝ)‖ at hω
        rw [sub_zero,Real.norm_eq_abs] at hω
        unfold remainderX at hω
        rw [abs_mul,abs_of_nonneg hs.le] at hω
        have hsq : ε≤Real.sqrt (n:ℝ)*(2*(meanX X n ω-1)^2) :=
          hω.trans (mul_le_mul_of_nonneg_left hrem hs.le)
        have ht2 : t^2=ε/(2*Real.sqrt (n:ℝ)) := Real.sq_sqrt (by positivity)
        change t≤|meanX X n ω-1|
        apply (sq_le_sq₀ ht.le (abs_nonneg _)).mp
        rw [sq_abs,ht2]
        apply (div_le_iff₀ (by positivity : 0<2*Real.sqrt (n:ℝ))).mpr
        nlinarith
      · left
        change 1/2≤|meanX X n ω-1|
        have hlt : meanX X n ω<1/2 := lt_of_not_ge hhalf
        rw [abs_of_nonpos (by linarith)]
        linarith
    have hA := meas_ge_le_variance_div_sq hM (by norm_num : 0<(1:ℝ)/2)
    have hB := meas_ge_le_variance_div_sq hM ht
    rw [hMmean,hMvar] at hA hB
    have hA' : P A≤ENNReal.ofReal (4*v/(n:ℝ)) := by
      convert hA using 2
      unfold v
      ring
    have hB' : P B≤ENNReal.ofReal (2*v/(ε*Real.sqrt (n:ℝ))) := by
      have hs2 : (Real.sqrt (n:ℝ))^2=n := Real.sq_sqrt hnR.le
      have ht2 : t^2=ε/(2*Real.sqrt (n:ℝ)) := Real.sq_sqrt (by positivity)
      rw [ht2] at hB
      convert hB using 2
      unfold v
      field_simp [hnR.ne',hs.ne',hε.ne']
      nlinarith [hs2]
    exact ((measure_mono hsub).trans (measure_union_le _ _)).trans (add_le_add hA' hB')
  have h1 := ENNReal.tendsto_ofReal (tendsto_const_div_atTop_nhds_zero_nat (4*v))
  have hsqrt : Tendsto (fun n : ℕ=>Real.sqrt (n:ℝ)) atTop atTop :=
    Real.tendsto_sqrt_atTop.comp tendsto_natCast_atTop_atTop
  have h2' : Tendsto (fun n : ℕ=>ε*Real.sqrt (n:ℝ)) atTop atTop :=
    (tendsto_const_mul_atTop_of_pos hε).mpr hsqrt
  have h2 := ENNReal.tendsto_ofReal ((tendsto_inv_atTop_zero.comp h2').const_mul (2*v))
  have h2'' : Tendsto (fun n : ℕ=>ENNReal.ofReal (2*v/(ε*Real.sqrt (n:ℝ)))) atTop (𝓝 0) := by
    simpa [div_eq_mul_inv] using h2
  have hsum := h1.add h2''
  simp only [ENNReal.ofReal_zero,zero_add] at hsum
  exact tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds hsum
    (Eventually.of_forall fun _=>zero_le _) hbound

/-- Generic logarithmic simplex barrier Gaussian limit. Square-integrable
iid positive coordinates of mean one with square-integrable log have
asymptotic normal barrier fluctuations with variance Var(X−1−log X).
The unit exponential case is the FPT barrier. Uses Mathlib's checked CLT
and Slutsky theorem in Lean 4.30.0-rc1, not available in 4.19.0. -/
theorem iid_log_barrier_clt (hLp : MemLp (X 0) 2 P) (hlog : MemLp (fun ω=>Real.log (X 0 ω)) 2 P)
    (hμ : ∫ ω,X 0 ω ∂P=1) (hI : iIndepFun X P)
    (hIdent : ∀ i,IdentDistrib (X i) (X 0) P P) :
    TendstoInDistribution (fun n : ℕ=>fun ω=> (Real.sqrt (n:ℝ))⁻¹*
      (barrierX X n ω-(n:ℝ)*(∫ ω,costX X 0 ω ∂P)))
      atTop (id : ℝ→ℝ) (fun _=>P) (gaussianReal 0 (variance (costX X 0) P).toNNReal) := by
  let C := costX X
  have hC0 : MemLp (C 0) 2 P := (hLp.sub (memLp_const 1)).sub hlog
  have hCM : Measurable (fun z : ℝ=>z-1-Real.log z) := by fun_prop
  have hCI : iIndepFun C P := hI.comp (fun _ z=>z-1-Real.log z) (fun _=>hCM)
  have hCIdent (i : ℕ) : IdentDistrib (C i) (C 0) P P :=
    (hIdent i).comp hCM
  have hCLT := tendstoInDistribution_inv_sqrt_mul_sum_sub
    (HasLaw.id (μ:=gaussianReal 0 (variance (C 0) P).toNNReal))
      hC0 hCI hCIdent
  have hR := remainderX_tendstoInMeasure P X hLp hμ hI hIdent
  have hRmeas (n : ℕ) : AEMeasurable (remainderX X n) P := by
    have hmean : AEMeasurable (meanX X n) P :=
      .const_mul (Finset.aemeasurable_fun_sum _ fun i _=>(hIdent i).aemeasurable_fst) _
    unfold remainderX
    exact .const_mul ((Real.measurable_log.comp_aemeasurable hmean).sub (hmean.sub_const _)) _
  have h := hCLT.add_of_tendstoInMeasure_const hR hRmeas
  refine h.congr (fun n=>ae_of_all _ fun ω=>?_ ) (ae_of_all _ fun ω=>by simp)
  change (Real.sqrt (n:ℝ))⁻¹*((∑ i∈Finset.range n,C i ω)-(n:ℝ)*(∫ ω,C 0 ω ∂P))+
    remainderX X n ω =
      (Real.sqrt (n:ℝ))⁻¹*(barrierX X n ω-(n:ℝ)*(∫ ω,C 0 ω ∂P))
  by_cases hn : n=0
  · simp [hn,remainderX,barrierX,meanX]
  · have hnR : 0<(n:ℝ) := by positivity
    have hs : 0<Real.sqrt (n:ℝ) := Real.sqrt_pos.mpr hnR
    have hs2 : (Real.sqrt (n:ℝ))^2=n := Real.sq_sqrt hnR.le
    unfold C costX remainderX barrierX meanX
    simp only [Finset.sum_sub_distrib,Finset.sum_const,Finset.card_range,nsmul_eq_mul,mul_one]
    field_simp [hnR.ne',hs.ne']
    rw [hs2]
    ring

#print axioms FPTGaussian.iid_log_barrier_clt
end FPTGaussian
