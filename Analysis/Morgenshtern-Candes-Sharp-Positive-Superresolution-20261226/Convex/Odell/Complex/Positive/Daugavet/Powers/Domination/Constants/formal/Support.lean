import Perturb

noncomputable section
open Filter Set Topology
open scoped InnerProductSpace
namespace Farthest
variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]

variable [CompleteSpace H] {K : Set H}

/-- One global support inequality on the entire Hilbert image. -/
theorem support (hk : K.Nonempty) (hb : ∀ x ∈ K, ‖x‖ ≤ 1)
    (hc : IsClosed K) {δ : ℝ} (hd : 0 < δ) :
    ∃ y ∈ K, ∃ w : H, ‖w‖ ≤ 1 + δ ∧
      ∀ x ∈ K, ‖x - y‖^2 ≤ 2 * ⟪w,y-x⟫_ℝ := by
  obtain ⟨z,hz,y,hy,h⟩ := perturb hk hb hc 0 hd
  rw [dist_zero_left] at hz
  refine ⟨y,hy,y-z,(norm_sub_le y z).trans (add_le_add (hb _ hy) hz.le),?_⟩
  intro x hx
  rw [norm_sub_sq_real, inner_sub_left, inner_sub_right,
      inner_sub_right, real_inner_self_eq_norm_sq, real_inner_comm y x]
  linarith [h x hx]

end Farthest
#print axioms Farthest.support
