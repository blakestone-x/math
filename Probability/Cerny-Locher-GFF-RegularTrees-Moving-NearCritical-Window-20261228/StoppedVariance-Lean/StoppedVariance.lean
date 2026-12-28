import Mathlib.Probability.Martingale.OptionalStopping
import Mathlib.Probability.CondVar
import Mathlib.MeasureTheory.Function.ConditionalExpectation.Indicator
import Mathlib.Tactic

open MeasureTheory ProbabilityTheory Filter Finset
open scoped MeasureTheory ProbabilityTheory ENNReal NNReal BigOperators
namespace StoppedVariance
set_option linter.unusedSectionVars false

variable {Ω : Type*} [m : MeasurableSpace Ω] {μ : Measure Ω} [IsProbabilityMeasure μ]
variable {F : Filtration ℕ m} {M : ℕ→Ω→ℝ}

theorem second_moment_increment {M : ℕ→Ω→ℝ} {F : Filtration ℕ m}
    (hM : Martingale M F μ) (h₂ : ∀ k,MemLp (M k) 2 μ) (i j : ℕ) (hij : i≤j) :
    (∫ ω, M j ω^2 ∂μ) =
      (∫ ω, M i ω^2 ∂μ) + ∫ ω,(M j ω-M i ω)^2 ∂μ := by
  have hc := hM.condExp_ae_eq hij
  have hvar := condVar_ae_eq_condExp_sq_sub_sq_condExp (F.le i) (h₂ j)
  have hvar' : Var[M j; μ | F i] =ᵐ[μ] μ[(M j-M i)^2 | F i] := by
    apply condExp_congr_ae
    filter_upwards [hc] with ω he
    simp [Pi.sub_apply,Pi.pow_apply,he]
  have hR : (μ[(M j)^2 | F i] - μ[(M j) | F i]^2 : Ω→ℝ) =ᵐ[μ]
      μ[(M j)^2 | F i] - (M i)^2 := by
    filter_upwards [hc] with ω he
    simp [Pi.sub_apply,Pi.pow_apply,he]
  have hm := integral_congr_ae (hvar'.symm.trans (hvar.trans hR))
  rw [integral_condExp (F.le i)] at hm
  have hint : Integrable ((M i)^2) μ := (h₂ i).integrable_sq
  rw [integral_sub' integrable_condExp hint,integral_condExp (F.le i)] at hm
  change (∫ x,(M j x-M i x)^2 ∂μ) =
    (∫ x,M j x^2 ∂μ) - ∫ x,M i x^2 ∂μ at hm
  linarith


noncomputable def increment (M : ℕ→Ω→ℝ) (A : ℕ→Set Ω) (i : ℕ) : Ω→ℝ :=
  (A i).indicator (M (i+1)-M i)

noncomputable def predictableSum (M : ℕ→Ω→ℝ) (A : ℕ→Set Ω) (n : ℕ) : Ω→ℝ :=
  ∑ i ∈ range n, increment M A i

theorem predictable_succ (M : ℕ→Ω→ℝ) (A : ℕ→Set Ω) (n : ℕ) :
    predictableSum M A (n+1)-predictableSum M A n=increment M A n := by
  simp [predictableSum,sum_range_succ]

theorem increment_memLp (h₂ : ∀ k,MemLp (M k) 2 μ) {A : ℕ→Set Ω}
    (hA : ∀ i,MeasurableSet[F i] (A i)) (i : ℕ) :
    MemLp (increment M A i) 2 μ :=
  MemLp.indicator (F.le i _ (hA i)) ((h₂ (i+1)).sub (h₂ i))

theorem predictable_memLp (h₂ : ∀ k,MemLp (M k) 2 μ) {A : ℕ→Set Ω}
    (hA : ∀ i,MeasurableSet[F i] (A i)) (n : ℕ) :
    MemLp (predictableSum M A n) 2 μ := by
  induction n with
  | zero => simp [predictableSum,MemLp.zero]
  | succ n ih =>
    rw [predictableSum,sum_range_succ]
    exact ih.add (increment_memLp h₂ hA n)

theorem increment_stronglyMeasurable (hM : Martingale M F μ) {A : ℕ→Set Ω}
    (hA : ∀ i,MeasurableSet[F i] (A i)) (i : ℕ) :
    StronglyMeasurable[F (i+1)] (increment M A i) :=
  ((hM.stronglyMeasurable (i+1)).sub ((hM.stronglyMeasurable i).mono (F.mono (by omega)))).indicator
    (F.mono (Nat.le_succ _) _ (hA i))

theorem predictable_adapted (hM : Martingale M F μ) {A : ℕ→Set Ω}
    (hA : ∀ i,MeasurableSet[F i] (A i)) :
    StronglyAdapted F (predictableSum M A) := by
  intro n
  induction n with
  | zero => simpa only [predictableSum,sum_range_zero] using (stronglyMeasurable_const : StronglyMeasurable[F 0] (fun _ : Ω=> (0:ℝ)))
  | succ n ih =>
    rw [predictableSum,sum_range_succ]
    exact (ih.mono (F.mono (by omega))).add (increment_stronglyMeasurable hM hA n)

theorem increment_condExp_zero (hM : Martingale M F μ) {A : ℕ→Set Ω}
    (hA : ∀ i,MeasurableSet[F i] (A i)) (i : ℕ) :
    μ[increment M A i | F i] =ᵐ[μ] 0 := by
  have h := hM.condExp_ae_eq (Nat.le_succ i)
  have ha := condExp_sub (m:=F i) (hM.integrable (i+1)) (hM.integrable i)
  rw [condExp_of_stronglyMeasurable (F.le i) (hM.stronglyMeasurable i) (hM.integrable i)] at ha
  have hb : μ[M (i+1)-M i | F i]=ᵐ[μ] 0 := by
    filter_upwards [ha,h] with ω h1 h2
    simp [Pi.sub_apply,h2] at h1
    exact h1
  rw [increment]
  refine (condExp_indicator ((hM.integrable (i+1)).sub (hM.integrable i)) (hA i)).trans ?_
  filter_upwards [hb] with ω he
  by_cases hω : ω∈A i <;> simp [Set.indicator,hω,he]

theorem predictable_martingale (hM : Martingale M F μ) (h₂ : ∀ k,MemLp (M k) 2 μ)
    {A : ℕ→Set Ω} (hA : ∀ i,MeasurableSet[F i] (A i)) :
    Martingale (predictableSum M A) F μ := by
  apply martingale_of_condExp_sub_eq_zero_nat (predictable_adapted hM hA)
    (fun i=>(predictable_memLp h₂ hA i).integrable (by norm_num))
  intro i
  rw [predictable_succ]
  exact increment_condExp_zero hM hA i

theorem predictable_isometry (hM : Martingale M F μ) (h₂ : ∀ k,MemLp (M k) 2 μ)
    {A : ℕ→Set Ω} (hA : ∀ i,MeasurableSet[F i] (A i)) (n : ℕ) :
    (∫ ω,(predictableSum M A n ω)^2 ∂μ) =
      ∑ i ∈ range n,∫ ω,(increment M A i ω)^2 ∂μ := by
  induction n with
  | zero => simp [predictableSum]
  | succ n ih =>
    rw [second_moment_increment (predictable_martingale hM h₂ hA) (predictable_memLp h₂ hA)
      n (n+1) (by omega),ih,sum_range_succ]
    have he : (fun ω => predictableSum M A (n+1) ω-predictableSum M A n ω) =
        increment M A n := predictable_succ M A n
    congr 1
    apply integral_congr_ae
    filter_upwards [] with ω
    rw [←he]

end StoppedVariance

namespace StoppedVariance
set_option linter.unusedSectionVars false
variable {Ω : Type*} [m : MeasurableSpace Ω] {μ : Measure Ω} [IsProbabilityMeasure μ]
variable {F : Filtration ℕ m} {M : ℕ→Ω→ℝ}

noncomputable def variance (μ : Measure Ω) (F : Filtration ℕ m) (M : ℕ→Ω→ℝ) (i : ℕ) : Ω→ℝ :=
  μ[(M (i+1)-M i)^2 | F i]

theorem indicator_variance (h₂ : ∀ k,MemLp (M k) 2 μ)
    {A : ℕ→Set Ω} (hA : ∀ i,MeasurableSet[F i] (A i)) (i : ℕ) :
    (∫ ω,(increment M A i ω)^2 ∂μ) = ∫ ω in A i, variance μ F M i ω ∂μ := by
  have he : (fun ω=>(increment M A i ω)^2) = (A i).indicator ((M (i+1)-M i)^2) := by
    funext ω
    by_cases hω : ω∈A i <;> simp [increment,Set.indicator,hω]
  rw [he,integral_indicator (F.le i _ (hA i)),variance,setIntegral_condExp (F.le i)]
  · exact ((h₂ (i+1)).sub (h₂ i)).integrable_sq
  · exact hA i

theorem predictable_variance_isometry (hM : Martingale M F μ) (h₂ : ∀ k,MemLp (M k) 2 μ)
    {A : ℕ→Set Ω} (hA : ∀ i,MeasurableSet[F i] (A i)) (n : ℕ) :
    (∫ ω,(predictableSum M A n ω)^2 ∂μ) =
      ∑ i ∈ range n,∫ ω in A i, variance μ F M i ω ∂μ := by
  rw [predictable_isometry hM h₂ hA]
  apply sum_congr rfl
  intro i hi
  exact indicator_variance h₂ hA i

def stoppingInterval (τ σ : Ω→ℕ∞) (i : ℕ) : Set Ω :=
  {ω | τ ω ≤ i ∧ i < σ ω}

theorem stopping_interval_measurable {τ σ : Ω→ℕ∞}
    (hτ : IsStoppingTime F τ) (hσ : IsStoppingTime F σ) (i : ℕ) :
    MeasurableSet[F i] (stoppingInterval τ σ i) := by
  unfold stoppingInterval
  refine (hτ i).inter ?_
  convert (hσ i).compl using 1
  ext x
  simp
  rfl

/-- Exact optional orthogonality during an actual bounded random interval, with conditional
variance, not just deterministic-window variance. -/
theorem stopping_variance_isometry (hM : Martingale M F μ) (h₂ : ∀ k,MemLp (M k) 2 μ)
    {τ σ : Ω→ℕ∞} (hτ : IsStoppingTime F τ) (hσ : IsStoppingTime F σ) (hle : τ≤σ)
    (N : ℕ) (hbdd : ∀ ω,σ ω≤N) :
    (∫ ω,(stoppedValue M σ ω-stoppedValue M τ ω)^2 ∂μ) =
      ∑ i ∈ range (N+1), ∫ ω in stoppingInterval τ σ i, variance μ F M i ω ∂μ := by
  have he : stoppedValue M σ-stoppedValue M τ=predictableSum M (stoppingInterval τ σ) (N+1) := by
    rw [stoppedValue_sub_eq_sum' hle hbdd]
    rfl
  calc
    _ = ∫ ω,(predictableSum M (stoppingInterval τ σ) (N+1) ω)^2 ∂μ := by
      apply integral_congr_ae
      filter_upwards [] with ω
      exact congrArg (fun a : Ω→ℝ=> (a ω)^2) he
    _ = _ := predictable_variance_isometry hM h₂ (stopping_interval_measurable hτ hσ) (N+1)

end StoppedVariance

namespace StoppedVariance
set_option linter.unusedSectionVars false
variable {Ω : Type*} [m : MeasurableSpace Ω] {μ : Measure Ω} [IsProbabilityMeasure μ]
variable {F : Filtration ℕ m} {M : ℕ→Ω→ℝ}

noncomputable instance intervalDecidable (τ σ : Ω→ℕ∞) (ω : Ω) (i : ℕ) : Decidable (ω∈stoppingInterval τ σ i) := Classical.propDecidable _

theorem stopping_count {τ σ : Ω→ℕ∞} (N ℓ : ℕ)
    (hbdd : ∀ ω,σ ω≤N) (hle : τ≤σ)
    (hlen : ∀ ω, σ ω≤τ ω+ℓ) (ω : Ω) :
    ((range (N+1)).filter (fun i=>ω∈stoppingInterval τ σ i)).card≤ℓ := by
  have hs : σ ω≠⊤ := ne_top_of_le_ne_top (by simp) (hbdd ω)
  have ht : τ ω≠⊤ := ne_top_of_le_ne_top hs (hle ω)
  lift σ ω to ℕ using hs with s hσ
  lift τ ω to ℕ using ht with t hτ
  have hN : s≤N := by
    have h := hbdd ω; rw [←hσ] at h; exact_mod_cast h
  have hℓ : s≤t+ℓ := by
    have h := hlen ω; rw [←hσ,←hτ] at h; exact_mod_cast h
  rw [show (range (N+1)).filter (fun i=>ω∈stoppingInterval τ σ i)=Ico t s by
    ext i
    simp [stoppingInterval,←hσ,←hτ]
    omega]
  rw [Nat.card_Ico]
  omega

/-- Stopped occupation estimate without assuming the conditioned martingale law:
transfer predictable integrals to the deterministic terminal martingale, then count the
at-most-ℓ occupied indices pathwise. -/
theorem stopped_occupation_bound (hM : Martingale M F μ) (hM0 : ∀ i ω,0≤M i ω)
    {τ σ : Ω→ℕ∞} (hτ : IsStoppingTime F τ) (hσ : IsStoppingTime F σ) (hle : τ≤σ)
    (N ℓ : ℕ) (hbdd : ∀ ω,σ ω≤N) (hlen : ∀ ω,σ ω≤τ ω+ℓ) :
    (∑ i ∈ range (N+1), ∫ ω in stoppingInterval τ σ i,M i ω ∂μ) ≤
      (ℓ:ℝ)*(∫ ω,M 0 ω ∂μ) := by
  have he : (∑ i ∈ range (N+1), ∫ ω in stoppingInterval τ σ i,M i ω ∂μ) =
      ∑ i ∈ range (N+1), ∫ ω in stoppingInterval τ σ i,M N ω ∂μ := by
    apply sum_congr rfl
    intro i hi
    exact hM.setIntegral_eq (by have := mem_range.mp hi; omega)
      (stopping_interval_measurable hτ hσ i)
  rw [he]
  simp_rw [←integral_indicator (F.le _ _ (stopping_interval_measurable hτ hσ _))]
  rw [←integral_finset_sum]
  · have hm : (∫ ω,M N ω ∂μ)=(∫ ω,M 0 ω ∂μ) := by
      simpa using (hM.setIntegral_eq (Nat.zero_le N) (MeasurableSet.univ : MeasurableSet[F 0] Set.univ)).symm
    -- use the terminal expectation rather than comparing M_N to M_0 pointwise
    rw [←hm,←integral_const_mul]
    apply integral_mono_of_nonneg
    · exact Eventually.of_forall (fun ω=>sum_nonneg fun i hi=>Set.indicator_nonneg (fun _ _=>hM0 N _) _)
    · exact (hM.integrable N).const_mul ℓ
    · filter_upwards [] with ω
      rw [Finset.sum_indicator_eq_sum_filter]
      simp only [sum_const,nsmul_eq_mul]
      exact mul_le_mul_of_nonneg_right (by exact_mod_cast stopping_count N ℓ hbdd hle hlen ω) (hM0 N ω)
  · intro i hi
    exact (hM.integrable N).indicator (F.le i _ (stopping_interval_measurable hτ hσ i))

end StoppedVariance

namespace StoppedVariance
set_option linter.unusedSectionVars false
variable {Ω : Type*} [m : MeasurableSpace Ω] {μ : Measure Ω} [IsProbabilityMeasure μ]
variable {F : Filtration ℕ m} {M : ℕ→Ω→ℝ}

/-- Exact finite stopped increment estimate under a bounded-mass part of the variance and
an integrated exceptional tail, as used in the rare-survival Aldous argument. -/
theorem stopping_tail_variance_bound (hM : Martingale M F μ) (h₂ : ∀ k,MemLp (M k) 2 μ)
    (hM0 : ∀ i ω,0≤M i ω) {τ σ : Ω→ℕ∞}
    (hτ : IsStoppingTime F τ) (hσ : IsStoppingTime F σ) (hle : τ≤σ)
    (N ℓ : ℕ) (hbdd : ∀ ω,σ ω≤N) (hlen : ∀ ω,σ ω≤τ ω+ℓ)
    {K : ℝ} (hK : 0≤K) (H : ℕ→Ω→ℝ) (hH : ∀ i,Integrable (H i) μ)
    (hH0 : ∀ i,0≤ᵐ[μ] H i)
    (hvar : ∀ i, variance μ F M i ≤ᵐ[μ] K • M i + H i) :
    (∫ ω,(stoppedValue M σ ω-stoppedValue M τ ω)^2 ∂μ) ≤
      K*(ℓ:ℝ)*(∫ ω,M 0 ω ∂μ) + ∑ i ∈ range (N+1), ∫ ω,H i ω ∂μ := by
  rw [stopping_variance_isometry hM h₂ hτ hσ hle N hbdd]
  have hterm : ∀ i, (∫ ω in stoppingInterval τ σ i,variance μ F M i ω ∂μ) ≤
      K*(∫ ω in stoppingInterval τ σ i,M i ω ∂μ)+(∫ ω,H i ω ∂μ) := by
    intro i
    have hm : MeasurableSet (stoppingInterval τ σ i) :=
      F.le i _ (stopping_interval_measurable hτ hσ i)
    calc
      _ ≤ ∫ ω in stoppingInterval τ σ i,(K*M i ω+H i ω) ∂μ := by
        apply integral_mono_ae integrable_condExp.integrableOn ((hM.integrable i).const_mul K |>.add (hH i)).integrableOn
        exact ae_restrict_of_ae (hvar i)
      _ = K*(∫ ω in stoppingInterval τ σ i,M i ω ∂μ) + ∫ ω in stoppingInterval τ σ i,H i ω ∂μ := by
        rw [integral_add ((hM.integrable i).const_mul K).integrableOn (hH i).integrableOn,integral_const_mul]
      _ ≤ _ := add_le_add (le_refl _) (setIntegral_le_integral (hH i) (hH0 i))
  calc
    _ ≤ ∑ i ∈ range (N+1), (K*(∫ ω in stoppingInterval τ σ i,M i ω ∂μ)+(∫ ω,H i ω ∂μ)) :=
      sum_le_sum fun i _=>hterm i
    _ = K*(∑ i ∈ range (N+1), ∫ ω in stoppingInterval τ σ i,M i ω ∂μ) +
        ∑ i ∈ range (N+1), ∫ ω,H i ω ∂μ := by rw [sum_add_distrib, mul_sum]
    _ ≤ _ := by
      rw [mul_assoc]
      exact add_le_add (mul_le_mul_of_nonneg_left
        (stopped_occupation_bound hM hM0 hτ hσ hle N ℓ hbdd hlen) hK) (le_refl _)

end StoppedVariance

namespace StoppedVariance
set_option linter.unusedSectionVars false
variable {Ω : Type*} [m : MeasurableSpace Ω] {μ : Measure Ω} [IsProbabilityMeasure μ]
variable {F : Filtration ℕ m} {M : ℕ→Ω→ℝ}

/-- Conditional probability on a rare event is bounded by unconditional second moments
and the explicit event mass, without assuming any conditional martingale property. -/
theorem rare_stopped_increment (hM : Martingale M F μ) (h₂ : ∀ k,MemLp (M k) 2 μ)
    (hM0 : ∀ i ω,0≤M i ω) {τ σ : Ω→ℕ∞}
    (hτ : IsStoppingTime F τ) (hσ : IsStoppingTime F σ) (hle : τ≤σ)
    (N ℓ : ℕ) (hbdd : ∀ ω,σ ω≤N) (hlen : ∀ ω,σ ω≤τ ω+ℓ)
    {K : ℝ} (hK : 0≤K) (H : ℕ→Ω→ℝ) (hH : ∀ i,Integrable (H i) μ)
    (hH0 : ∀ i,0≤ᵐ[μ] H i)
    (hvar : ∀ i, variance μ F M i ≤ᵐ[μ] K • M i + H i)
    (E : Set Ω) (hE : 0<μ.real E) (r : ℝ) (hr : 0<r) :
    μ.real (E ∩ {ω | r≤|stoppedValue M σ ω-stoppedValue M τ ω|}) / μ.real E ≤
      (K*(ℓ:ℝ)*(∫ ω,M 0 ω ∂μ) + ∑ i ∈ range (N+1), ∫ ω,H i ω ∂μ)/(r^2*μ.real E) := by
  let D := stoppedValue M σ-stoppedValue M τ
  have hD : MemLp D 2 μ :=
    (memLp_stoppedValue hσ h₂ hbdd).sub (memLp_stoppedValue hτ h₂ (fun ω=>(hle ω).trans (hbdd ω)))
  have hMark := mul_meas_ge_le_integral_of_nonneg
    (Eventually.of_forall (fun ω=>sq_nonneg (D ω))) hD.integrable_sq (r^2)
  have hsub : E ∩ {ω | r≤|stoppedValue M σ ω-stoppedValue M τ ω|} ⊆ {ω | r^2≤D ω^2} := by
    intro ω hω
    have h : r≤|D ω| := hω.2
    rw [Set.mem_setOf_eq,←sq_abs (D ω)]
    exact pow_le_pow_left₀ hr.le h 2
  have hm := measureReal_mono (μ:=μ) hsub
  have hh := mul_le_mul_of_nonneg_left hm (sq_nonneg r)
  have hbound := stopping_tail_variance_bound hM h₂ hM0 hτ hσ hle N ℓ hbdd hlen hK H hH hH0 hvar
  change (r^2)*μ.real {ω | r^2≤D ω^2}≤∫ ω,D ω^2 ∂μ at hMark
  have hB := hh.trans (hMark.trans hbound)
  apply (div_le_div_iff₀ hE (mul_pos (sq_pos_of_pos hr) hE)).2
  nlinarith [mul_le_mul_of_nonneg_right hB hE.le]

end StoppedVariance

#print axioms StoppedVariance.second_moment_increment
#print axioms StoppedVariance.predictable_succ
#print axioms StoppedVariance.increment_memLp
#print axioms StoppedVariance.predictable_memLp
#print axioms StoppedVariance.increment_stronglyMeasurable
#print axioms StoppedVariance.predictable_adapted
#print axioms StoppedVariance.increment_condExp_zero
#print axioms StoppedVariance.predictable_martingale
#print axioms StoppedVariance.predictable_isometry
#print axioms StoppedVariance.indicator_variance
#print axioms StoppedVariance.predictable_variance_isometry
#print axioms StoppedVariance.stopping_interval_measurable
#print axioms StoppedVariance.stopping_variance_isometry
#print axioms StoppedVariance.stopping_count
#print axioms StoppedVariance.stopped_occupation_bound
#print axioms StoppedVariance.stopping_tail_variance_bound
#print axioms StoppedVariance.rare_stopped_increment
