import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Topology.Baire.CompleteMetrizable
import Mathlib.Topology.Order.IsLUB
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Choose

noncomputable section
open Filter Set Topology
open scoped InnerProductSpace
namespace Farthest
variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]

def cost (z x : H) := ‖x‖^2 - 2 * ⟪z,x⟫_ℝ

theorem cost_eq (z x : H) : cost z x = ‖z-x‖^2 - ‖z‖^2 := by
  unfold cost
  rw [norm_sub_sq_real]
  ring

theorem cost_bound (z x : H) (hx : ‖x‖ ≤ 1) : cost z x ≤ 1 + 2*‖z‖ := by
  have hi := (abs_real_inner_le_norm z x).trans
    (mul_le_mul_of_nonneg_left hx (norm_nonneg z))
  unfold cost
  nlinarith [(abs_le.mp hi).1, norm_nonneg x]

theorem move_cost (z u x : H) (hx : ‖x‖ ≤ 1) :
    cost z x ≤ cost u x + 2 * dist z u := by
  have hi := (abs_real_inner_le_norm (z-u) x).trans
    (mul_le_mul_of_nonneg_left hx (norm_nonneg (z-u)))
  rw [inner_sub_left] at hi
  unfold cost
  rw [dist_eq_norm]
  linarith [(abs_le.mp hi).1]

theorem tilt (z x y : H) (t : ℝ) :
    cost (z+t • (z-y)) y - cost (z+t • (z-y)) x =
    (1+t)*(cost z y-cost z x) + t * ‖x-y‖^2 := by
  unfold cost
  rw [inner_add_left, inner_add_left, real_inner_smul_left,
      real_inner_smul_left, inner_sub_left, inner_sub_left, real_inner_self_eq_norm_sq,
      norm_sub_sq_real, real_inner_comm y x]
  ring

end Farthest
#print axioms Farthest.cost_eq
#print axioms Farthest.cost_bound
#print axioms Farthest.move_cost
#print axioms Farthest.tilt
