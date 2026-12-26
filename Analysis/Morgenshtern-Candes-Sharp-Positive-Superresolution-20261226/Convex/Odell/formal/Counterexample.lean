import Representation
import Mathlib.Topology.ContinuousMap.ZeroAtInfty

/-!
# A quotient of a real C(K) for countable compact metrizable K
which is not c₀-saturated

Here c₀ is the usual space of real null sequences with the supremum norm.
We prove its nonembeddability into a Hilbert space by choosing signs one
at a time so that the squared image norm increases by at least a constant.
-/

open Set Filter Topology TopologicalSpace
open scoped RealInnerProductSpace
noncomputable section
namespace Predictor

set_option maxHeartbeats 1200000

abbrev NullSeq := ZeroAtInftyContinuousMap ℕ ℝ

/-- Every infinite-dimensional closed subspace contains a closed subspace
isomorphic as a real Banach space to c₀. -/
def Saturated (V : Type*) [NormedAddCommGroup V] [NormedSpace ℝ V] : Prop :=
  ∀ M : Submodule ℝ V, IsClosed (M : Set V) → ¬ FiniteDimensional ℝ M →
    ∃ L : Submodule ℝ M, IsClosed (L : Set M) ∧ Nonempty (NullSeq ≃L[ℝ] L)

def coordinate (k : ℕ) : NullSeq where
  toFun := fun i => if i = k then 1 else 0
  continuous_toFun := continuous_of_discreteTopology
  zero_at_infty' := by
    rw [Filter.cocompact_eq_cofinite, Nat.cofinite_eq_atTop]
    apply tendsto_const_nhds.congr'
    filter_upwards [eventually_gt_atTop k] with n hn
    simp [ne_of_gt hn]

theorem coordinateOne (k : ℕ) : coordinate k k = 1 := by
  change (if k = k then (1:ℝ) else 0) = 1
  simp

theorem coordinateZero {i k : ℕ} (hi : i ≠ k) : coordinate k i = 0 := by
  change (if i = k then (1:ℝ) else 0) = 0
  simp [hi]

theorem coordinateLower (k : ℕ) : 1 ≤ ‖coordinate k‖ := by
  have h : ‖coordinate k k‖ ≤ ‖coordinate k‖ :=
    (coordinate k).toBCF.norm_coe_le_norm k
  rwa [coordinateOne, norm_one] at h

theorem signs {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]
    (T : NullSeq →L[ℝ] H) {c : ℝ} (hc : 0 < c) (h : ∀ k, c ≤ ‖T (coordinate k)‖)
    (n : ℕ) : ∃ v : NullSeq, (∀ i, |v i| ≤ 1) ∧ (∀ i ≥ n, v i = 0) ∧
      n*c^2 ≤ ‖T v‖^2 := by
  induction n with
  | zero =>
    exact ⟨0, by simp⟩
  | succ n ih =>
    obtain ⟨v, hv, hz, hv'⟩ := ih
    have hsq := (sq_le_sq₀ hc.le (norm_nonneg _)).mpr (h n)
    rcases le_total 0 ⟪T v,T (coordinate n)⟫ with hp|hm
    · refine ⟨v + coordinate n, ?_, ?_, ?_⟩
      · intro i
        by_cases hi : i = n
        · rw [hi, add_apply, hz n le_rfl, coordinateOne]
          simp
        · rw [add_apply, coordinateZero hi, add_zero]
          exact hv i
      · intro i hi
        rw [add_apply, hz i (by omega),
            coordinateZero (by omega), add_zero]
      · rw [map_add, norm_add_sq_real, Nat.cast_succ]
        linarith
    · refine ⟨v - coordinate n, ?_, ?_, ?_⟩
      · intro i
        by_cases hi : i = n
        · rw [hi, sub_apply, hz n le_rfl, coordinateOne]
          simp
        · rw [sub_apply, coordinateZero hi, sub_zero]
          exact hv i
      · intro i hi
        rw [sub_apply, hz i (by omega),
            coordinateZero (by omega), sub_zero]
      · rw [map_sub, norm_sub_sq_real, Nat.cast_succ]
        linarith

theorem noLowerBound {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]
    (T : NullSeq →L[ℝ] H) {c : ℝ} (hc : 0 < c)
    (h : ∀ k, c ≤ ‖T (coordinate k)‖) : False := by
  obtain ⟨n, hn⟩ := exists_nat_gt (‖T‖^2 / c^2)
  rw [div_lt_iff₀ (sq_pos_of_pos hc)] at hn
  obtain ⟨v, hv, -, hv'⟩ := signs T hc h n
  have hv1 : ‖v‖ ≤ 1 := by
    rw [← ZeroAtInftyContinuousMap.norm_toBCF_eq_norm,
        BoundedContinuousFunction.norm_le zero_le_one]
    intro i
    rw [Real.norm_eq_abs]
    exact hv i
  have hle := (T.le_opNorm v).trans (mul_le_of_le_one_right (norm_nonneg _) hv1)
  exact (not_lt_of_ge ((sq_le_sq₀ (norm_nonneg _) (norm_nonneg _)).mpr hle))
    (hn.trans_le hv')

theorem notSaturated {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
    (J : Square →ₗᵢ[ℝ] V) : ¬ Saturated V := by
  let M := J.toLinearMap.range
  let I : Square ≃ₗᵢ[ℝ] M := J.equivRange
  have hM : IsClosed (M : Set V) :=
    J.isometry.isUniformInducing.isComplete_range.isClosed
  have hInf : ¬FiniteDimensional ℝ M := by
    intro h
    exact squareInfinite (Module.Finite.of_injective I.toLinearEquiv.toLinearMap I.injective)
  intro hs
  obtain ⟨L, -, ⟨U⟩⟩ := hs M hM hInf
  let S := I.symm.toContinuousLinearEquiv.toContinuousLinearMap
  let T := S.comp (L.subtypeL.comp U.toContinuousLinearMap)
  let C := ‖U.symm.toContinuousLinearMap‖
  have hC : 0 ≤ C := norm_nonneg U.symm.toContinuousLinearMap
  refine noLowerBound T (show 0 < (C+1)⁻¹ by positivity) ?_
  intro k
  have hle : ‖coordinate k‖ ≤ C * ‖U (coordinate k)‖ := by
    have hx : ‖U.symm (U (coordinate k))‖ ≤ C * ‖U (coordinate k)‖ :=
      U.symm.toContinuousLinearMap.le_opNorm _
    rwa [U.symm_apply_apply] at hx
  have heq : ‖T (coordinate k)‖ = ‖U (coordinate k)‖ :=
    I.symm.norm_map (U (coordinate k) : M)
  rw [heq, ← one_div, div_le_iff₀ (show 0 < C+1 by positivity)]
  nlinarith [coordinateLower k, norm_nonneg (U (coordinate k))]

/-- Negative answer to the countable compact case of Odell's Problem 4.
The quotient contains an isometric copy of real ℓ². -/
theorem odell :
    ∃ K : Set (ℕ → ℝ), ∃ _ : CompactSpace K, K.Countable ∧
      MetrizableSpace K ∧ T2Space K ∧
      ∃ N : Submodule ℝ C(K,ℝ), ∃ _ : IsClosed (N : Set C(K,ℝ)),
        Nonempty (Square →ₗᵢ[ℝ] (C(K,ℝ) ⧸ N)) ∧ ¬ Saturated (C(K,ℝ) ⧸ N) := by
  obtain ⟨K, hK, hc, hm, ht, N, hN, ⟨J⟩⟩ := squareInQuotient
  exact ⟨K, hK, hc, hm, ht, N, hN, ⟨J⟩, notSaturated J⟩

end Predictor

#print axioms Predictor.coordinateOne
#print axioms Predictor.coordinateZero
#print axioms Predictor.coordinateLower
#print axioms Predictor.signs
#print axioms Predictor.noLowerBound
#print axioms Predictor.notSaturated
#print axioms Predictor.odell
