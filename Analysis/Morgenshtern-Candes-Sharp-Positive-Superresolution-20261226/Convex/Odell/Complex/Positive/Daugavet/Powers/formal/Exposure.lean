import Gap
import Mathlib.Tactic.NormNum

noncomputable section
namespace TensorGap
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

theorem gap_of_sq {M : E → ℝ} {C L : ℝ}
    (hC : 1 ≤ C) (hL : 0 < L)
    (lower : ∀ x : E, ‖x‖ ≤ M x)
    (upper : ∀ x : E, M x ≤ C * ‖x‖)
    (tri : ∀ x y, M (x+y) ≤ M x + M y)
    (sc : ∀ (t : ℝ) x, 0 ≤ t → M (t • x) = t * M x)
    (P R : E →L[ℝ] E)
    (split : ∀ x, M x = max (M (P x)) (M (x-P x)))
    (fixed : ∀ x, P (R x) = R x)
    (cap : ∀ x, M (R x) ≤ ‖x‖)
    (expose : ∀ x, ‖x‖ ≤ 1 → M (P x-R x)^2 ≤ L * (1-M (R x))) :
    ‖ContinuousLinearMap.id ℝ E - R‖ ≤ 2 - min (1/L) (1/C) := by
  apply uniform hC lower upper tri sc P R split fixed cap
  intro x hx h
  have a : L * (1-M (R x)) ≤ L * (1/L) :=
    mul_le_mul_of_nonneg_left (by linarith) hL.le
  rw [mul_one_div, div_self hL.ne'] at a
  nlinarith [expose x hx]


end TensorGap
#print axioms TensorGap.gap_of_sq
