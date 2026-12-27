import Mathlib.Analysis.Normed.Operator.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Module

/-!
Uniform failure of the Daugavet equation from a maximum decomposition.
The ambient norm is any intermediate norm. M is the larger norm.
No assumption that the intermediate norm respects the projections.
-/
noncomputable section
namespace TensorGap
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

theorem uniform {M : E → ℝ} {C δ : ℝ}
    (hC : 1 ≤ C)
    (lower : ∀ x : E, ‖x‖ ≤ M x)
    (upper : ∀ x : E, M x ≤ C * ‖x‖)
    (tri : ∀ x y, M (x+y) ≤ M x + M y)
    (sc : ∀ (t : ℝ) x, 0 ≤ t → M (t • x) = t * M x)
    (P R : E →L[ℝ] E)
    (split : ∀ x, M x = max (M (P x)) (M (x-P x)))
    (fixed : ∀ x, P (R x) = R x)
    (cap : ∀ x, M (R x) ≤ ‖x‖)
    (close : ∀ x, ‖x‖ ≤ 1 → 1-δ ≤ M (R x) → M (P x-R x) ≤ 1) :
    ‖ContinuousLinearMap.id ℝ E - R‖ ≤ 2 - min δ (1/C) := by
  have hp : 0 < C := by linarith
  let t := 1/C
  have ht : 0 ≤ t := by unfold t; positivity
  have ht' : t ≤ 1 := by
    unfold t
    exact (div_le_iff₀ hp).mpr (by linarith)
  have htc : t*C = 1 := div_mul_cancel₀ _ hp.ne'
  have he : min δ (1/C) ≤ 1 := (min_le_right _ _).trans ht'
  apply ContinuousLinearMap.opNorm_le_of_unit_norm (by linarith)
  intro x hx
  change ‖x - R x‖ ≤ _
  have bound := cap x
  have hδ := min_le_left δ (1/C)
  have hε := min_le_right δ t
  by_cases h : 1-δ ≤ M (R x)
  · have A : M (P (t • x - R x)) ≤ 1 := by
      rw [map_sub, map_smul, fixed]
      have e : t • P x - R x = t • (P x - R x) + (1-t) • (-R x) := by module
      rw [e]
      have n : M (-R x) ≤ 1 := by
        rw [← map_neg]
        exact (cap (-x)).trans (by rw [norm_neg, hx])
      refine (tri _ _).trans ?_
      rw [sc t _ ht, sc (1-t) _ (by linarith)]
      have a := mul_le_mul_of_nonneg_left (close x hx.le h) ht
      have b := mul_le_mul_of_nonneg_left n (sub_nonneg.mpr ht')
      linarith
    have B : M ((t • x - R x) - P (t • x - R x)) ≤ 1 := by
      rw [map_sub, map_smul, fixed, sub_sub_sub_cancel_right, ← smul_sub, sc t _ ht]
      have b : M (x-P x) ≤ C := by
        have a : M (x-P x) ≤ M x := by
          exact (le_max_right _ _).trans (split x).symm.le
        exact a.trans ((upper x).trans (by rw [hx, mul_one]))
      exact (mul_le_mul_of_nonneg_left b ht).trans htc.le
    have D : ‖t • x - R x‖ ≤ 1 :=
      (lower _).trans ((split _).le.trans (max_le A B))
    have e : x - R x = t • x - R x + (1-t) • x := by module
    rw [e]
    refine (norm_add_le _ _).trans ?_
    rw [norm_smul, Real.norm_of_nonneg (sub_nonneg.mpr ht'), hx, mul_one]
    linarith
  · have hr := lower (R x)
    linarith [norm_sub_le x (R x)]

end TensorGap
#print axioms TensorGap.uniform
