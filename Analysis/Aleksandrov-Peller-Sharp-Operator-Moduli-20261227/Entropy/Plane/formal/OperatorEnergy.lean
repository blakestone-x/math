import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Tactic.Linarith

/-!
Local energy estimates in the metric tree argument.

`M` need only be a linear contraction between real inner product spaces,
with `N` satisfying the adjoint identity. No inverse or completeness is used.
For complex data one can use the real inner product given by the real part
of the complex inner product.
-/

namespace Packing

open scoped InnerProductSpace

variable {E F : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [NormedAddCommGroup F] [InnerProductSpace ℝ F]
variable (M : F →ₗ[ℝ] E) (N : E →ₗ[ℝ] F)
    (hM : ∀ y, ‖M y‖ ≤ ‖y‖)
    (hN : ∀ x y, ⟪x, M y⟫_ℝ = ⟪N x, y⟫_ℝ)

include hM hN

/-- Stronger version of the success step of (B), by contracting the difference. -/
theorem input_energy_sharp (x : E) (v : F) :
    ‖x - M (N x) + M v‖ ^ 2 ≤ ‖x‖ ^ 2 - ‖N x‖ ^ 2 + ‖v‖ ^ 2 := by
  have hc := pow_le_pow_left₀ (norm_nonneg (M (N x - v))) (hM (N x - v)) 2
  rw [norm_sub_sq_real (N x) v] at hc
  rw [sub_add_eq_add_sub, ← sub_sub_eq_add_sub, ← map_sub, norm_sub_sq_real, hN, inner_sub_right,
    real_inner_self_eq_norm_sq]
  linarith only [hc]

/-- The pointwise input estimate (B) on a successful transition. -/
theorem input_energy (x : E) (v : F) :
    ‖x - M (N x) + M v‖ ^ 2 ≤ ‖x‖ ^ 2 - (1 / 2) * ‖N x‖ ^ 2 + 3 * ‖v‖ ^ 2 := by
  linarith only [input_energy_sharp M N hM hN x v, sq_nonneg ‖N x‖, sq_nonneg ‖v‖]

/-- Pointwise estimate used for (C), retaining the one martingale cross term. -/
theorem increment_energy (z Δ : E) :
    ‖z - M (N z) + Δ‖ ^ 2 ≤
      ‖z‖ ^ 2 - (1 / 2) * ‖N z‖ ^ 2 + 2 * ⟪z, Δ⟫_ℝ + 3 * ‖Δ‖ ^ 2 := by
  have hc := pow_le_pow_left₀ (norm_nonneg (M (N z))) (hM (N z)) 2
  have hy := sq_nonneg ‖M (N z) + (2 : ℝ) • Δ‖
  rw [norm_add_sq_real, real_inner_smul_right, norm_smul, Real.norm_of_nonneg
    (by norm_num : (0 : ℝ) ≤ 2)] at hy
  rw [norm_add_sq_real, norm_sub_sq_real, inner_sub_left, hN, real_inner_self_eq_norm_sq]
  linarith only [hc, hy]

/-- The estimate (B), including the inactive case of the binary transition. -/
theorem input_energy_step (x : E) (v : F) (a : ℝ) (ha : a = 0 ∨ a = 1) :
    ‖x - a • M (N x) + a • M v‖ ^ 2 ≤
      ‖x‖ ^ 2 - (1 / 2) * a * ‖N x‖ ^ 2 + 3 * a * ‖v‖ ^ 2 := by
  rcases ha with rfl | rfl
  · simp
  · simpa only [one_smul, mul_one] using input_energy M N hM hN x v

/-- The increment estimate used for (C), including the inactive transition. -/
theorem increment_energy_step (z Δ : E) (a : ℝ) (ha : a = 0 ∨ a = 1) :
    ‖z - a • M (N z) + Δ‖ ^ 2 ≤
      ‖z‖ ^ 2 - (1 / 2) * a * ‖N z‖ ^ 2 + 2 * ⟪z, Δ⟫_ℝ + 3 * ‖Δ‖ ^ 2 := by
  rcases ha with rfl | rfl
  · rw [zero_smul, sub_zero, norm_add_sq_real]
    linarith only [sq_nonneg ‖Δ‖]
  · simpa only [one_smul, mul_one] using increment_energy M N hM hN z Δ

#print axioms input_energy_sharp
#print axioms input_energy
#print axioms increment_energy
#print axioms input_energy_step
#print axioms increment_energy_step

end Packing
