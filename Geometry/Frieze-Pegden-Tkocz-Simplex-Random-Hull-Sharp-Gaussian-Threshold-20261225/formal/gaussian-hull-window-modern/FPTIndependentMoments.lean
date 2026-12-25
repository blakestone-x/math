module

public import Mathlib.Probability.Independence.Integration
public import Mathlib.Data.Nat.Choose.Sum
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.NormNum
public import Mathlib.Tactic.Linarith

@[expose] public section

open MeasureTheory ProbabilityTheory
open Finset
open scoped BigOperators

namespace FPT

noncomputable def rawMoment {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω)
    (X : Ω → ℝ) (n : ℕ) : ℝ := ∫ z, X z ^ n ∂μ

/-- Exact binomial moment formula under actual Mathlib independence. -/
theorem independent_add_moment {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω)
    (X Y : Ω → ℝ) (hX : Measurable X) (hY : Measurable Y)
    (hIndep : IndepFun X Y μ) (n : ℕ)
    (hIX : ∀ i ≤ n, Integrable (fun z => X z ^ i) μ)
    (hIY : ∀ i ≤ n, Integrable (fun z => Y z ^ i) μ) :
    rawMoment μ (fun z => X z + Y z) n =
      ∑ i ∈ Finset.range (n+1), (n.choose i : ℝ) * rawMoment μ X i * rawMoment μ Y (n-i) := by
  unfold rawMoment
  have hterm (i : ℕ) (hi : i ∈ Finset.range (n+1)) :
      Integrable (fun z => (n.choose i : ℝ) * (X z ^ i * Y z ^ (n-i))) μ := by
    have hi' : i ≤ n := by simpa [Finset.mem_range, Nat.lt_succ_iff] using hi
    have hI : IndepFun (fun z => X z ^ i) (fun z => Y z ^ (n-i)) μ :=
      hIndep.comp (measurable_id.pow_const i) (measurable_id.pow_const (n-i))
    exact (hI.integrable_mul (hIX i hi') (hIY (n-i) (Nat.sub_le _ _))).const_mul _
  rw [show (fun z => (X z+Y z)^n) =
    fun z => ∑ i ∈ Finset.range (n+1), (n.choose i : ℝ)*(X z^i*Y z^(n-i)) by
      ext z
      rw [add_pow]
      apply Finset.sum_congr rfl
      intro i hi
      ring]
  rw [integral_finset_sum _ hterm]
  apply Finset.sum_congr rfl
  intro i hi
  have hI : IndepFun (fun z => X z ^ i) (fun z => Y z ^ (n-i)) μ :=
    hIndep.comp (measurable_id.pow_const i) (measurable_id.pow_const (n-i))
  rw [integral_const_mul, hI.integral_fun_mul_eq_mul_integral (hX.pow_const i).aemeasurable.aestronglyMeasurable
    (hY.pow_const (n-i)).aemeasurable.aestronglyMeasurable]
  ring

/-- All moments up to the prescribed order remain integrable under an independent sum. -/
theorem independent_add_pow_integrable {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω)
    (X Y : Ω → ℝ) (hIndep : IndepFun X Y μ) (n : ℕ)
    (hIX : ∀ i ≤ n, Integrable (fun z => X z ^ i) μ)
    (hIY : ∀ i ≤ n, Integrable (fun z => Y z ^ i) μ) :
    Integrable (fun z => (X z+Y z)^n) μ := by
  have hterm (i : ℕ) (hi : i ∈ Finset.range (n+1)) :
      Integrable (fun z => (n.choose i : ℝ) * (X z ^ i * Y z ^ (n-i))) μ := by
    have hi' : i ≤ n := by simpa [Finset.mem_range, Nat.lt_succ_iff] using hi
    have hI : IndepFun (fun z => X z ^ i) (fun z => Y z ^ (n-i)) μ :=
      hIndep.comp (measurable_id.pow_const i) (measurable_id.pow_const (n-i))
    exact (hI.integrable_mul (hIX i hi') (hIY (n-i) (Nat.sub_le _ _))).const_mul _
  rw [show (fun z => (X z+Y z)^n) =
    fun z => ∑ i ∈ Finset.range (n+1), (n.choose i : ℝ)*(X z^i*Y z^(n-i)) by
      ext z
      rw [add_pow]
      apply Finset.sum_congr rfl
      intro i hi
      ring]
  exact integrable_finset_sum _ hterm

theorem rawMoment_zero {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω)
    [IsProbabilityMeasure μ] (X : Ω → ℝ) : rawMoment μ X 0 = 1 := by
  simp [rawMoment]

/-- Two centered independent random variables, each satisfying the same
kurtosis bound K≥3, have sum satisfying that bound exactly. -/
theorem independent_add_centered_kurtosis {Ω : Type*} [MeasurableSpace Ω]
    (μ : Measure Ω) [IsProbabilityMeasure μ]
    (X Y : Ω → ℝ) (hX : Measurable X) (hY : Measurable Y)
    (hIndep : IndepFun X Y μ) (K : ℝ) (hK : 3 ≤ K)
    (hIX : ∀ i ≤ 4, Integrable (fun z => X z ^ i) μ)
    (hIY : ∀ i ≤ 4, Integrable (fun z => Y z ^ i) μ)
    (hMX : rawMoment μ X 1 = 0) (hMY : rawMoment μ Y 1 = 0)
    (hKX : rawMoment μ X 4 ≤ K * (rawMoment μ X 2)^2)
    (hKY : rawMoment μ Y 4 ≤ K * (rawMoment μ Y 2)^2) :
    rawMoment μ (fun z => X z+Y z) 1 = 0 ∧
    rawMoment μ (fun z => X z+Y z) 2 = rawMoment μ X 2 + rawMoment μ Y 2 ∧
    rawMoment μ (fun z => X z+Y z) 4 ≤ K * (rawMoment μ (fun z => X z+Y z) 2)^2 := by
  have h1 := independent_add_moment μ X Y hX hY hIndep 1
    (fun i hi => hIX i (by omega)) (fun i hi => hIY i (by omega))
  have h2 := independent_add_moment μ X Y hX hY hIndep 2
    (fun i hi => hIX i (by omega)) (fun i hi => hIY i (by omega))
  have h4 := independent_add_moment μ X Y hX hY hIndep 4 hIX hIY
  norm_num [Finset.sum_range_succ, rawMoment_zero, Nat.choose, hMX, hMY] at h1 h2 h4
  refine ⟨h1, ?_, ?_⟩
  · linarith
  · have hx0 : 0 ≤ rawMoment μ X 2 := integral_nonneg fun z => sq_nonneg (X z)
    have hy0 : 0 ≤ rawMoment μ Y 2 := integral_nonneg fun z => sq_nonneg (Y z)
    have hcross : 0 ≤ (K-3) * (rawMoment μ X 2 * rawMoment μ Y 2) :=
      mul_nonneg (sub_nonneg.mpr hK) (mul_nonneg hx0 hy0)
    rw [show rawMoment μ (fun z => X z+Y z) 2 = rawMoment μ X 2+rawMoment μ Y 2 by linarith]
    nlinarith

#print axioms FPT.independent_add_moment
#print axioms FPT.independent_add_pow_integrable
#print axioms FPT.independent_add_centered_kurtosis
/-- Every finite sum of jointly independent centered variables preserves the
uniform kurtosis bound K≥3. This is a genuine finite-family probability
theorem, with all required moments integrable. -/
theorem independent_sum_centered_kurtosis {Ω ι : Type*} [MeasurableSpace Ω]
    (μ : Measure Ω) [IsProbabilityMeasure μ] (X : ι → Ω → ℝ)
    (hX : ∀ i, Measurable (X i)) (hIndep : iIndepFun X μ)
    (K : ℝ) (hK : 3 ≤ K)
    (hInt : ∀ i k, k ≤ 4 → Integrable (fun z => X i z^k) μ)
    (hMean : ∀ i, rawMoment μ (X i) 1 = 0)
    (hFourth : ∀ i, rawMoment μ (X i) 4 ≤ K*(rawMoment μ (X i) 2)^2)
    (s : Finset ι) :
    (∀ k ≤ 4, Integrable (fun z => (∑ i ∈ s, X i z)^k) μ) ∧
    rawMoment μ (fun z => ∑ i ∈ s, X i z) 1 = 0 ∧
    rawMoment μ (fun z => ∑ i ∈ s, X i z) 2 = ∑ i ∈ s, rawMoment μ (X i) 2 ∧
    rawMoment μ (fun z => ∑ i ∈ s, X i z) 4 ≤
      K*(rawMoment μ (fun z => ∑ i ∈ s, X i z) 2)^2 := by
  classical
  induction s using Finset.induction_on with
  | empty =>
    simp only [Finset.sum_empty]
    refine ⟨fun k hk => integrable_const _, ?_, ?_, ?_⟩ <;> norm_num [rawMoment]
  | insert j s hj ih =>
    obtain ⟨hIS,hMS,hVS,hKS⟩ := ih
    let S : Ω → ℝ := fun z => ∑ i ∈ s, X i z
    have hS : Measurable S := Finset.measurable_sum s (fun i _ => hX i)
    have hJ : IndepFun (X j) S μ := by
      simpa only [S, ← Finset.sum_apply] using (hIndep.indepFun_finset_sum_of_notMem hX hj).symm
    have hp := independent_add_centered_kurtosis μ (X j) S (hX j) hS hJ K hK
      (hInt j) hIS (hMean j) hMS (hFourth j) hKS
    simp only [Finset.sum_insert hj]
    change (∀ k ≤ 4, Integrable (fun z => (X j z + S z)^k) μ) ∧
      rawMoment μ (fun z => X j z + S z) 1 = 0 ∧
      rawMoment μ (fun z => X j z + S z) 2 =
        rawMoment μ (X j) 2 + ∑ i ∈ s, rawMoment μ (X i) 2 ∧ _
    refine ⟨?_, hp.1, ?_, hp.2.2⟩
    · intro k hk
      exact independent_add_pow_integrable μ (X j) S hJ k
        (fun i hi => hInt j i (hi.trans hk)) (fun i hi => hIS i (hi.trans hk))
    · rw [hp.2.1]
      exact congrArg _ hVS

#print axioms FPT.independent_sum_centered_kurtosis
end FPT
