import Operator

noncomputable section
namespace TensorGap
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- Center the exposure estimate at the one-dimensional projection. -/
theorem centered {M : E → ℝ} {L : ℝ}
    (lower : ∀ x : E, ‖x‖ ≤ M x)
    (tri : ∀ x y, M (x+y) ≤ M x + M y)
    (sc : ∀ (t : ℝ) x, M (t • x) = |t| * M x)
    (P : E →L[ℝ] E) (f : E →L[ℝ] ℝ) (b : E)
    (mb : M b = 1) (cap : ∀ x, |f x| ≤ ‖x‖)
    (expose : ∀ x, ‖x‖ ≤ 1 → M (P x - b)^2 ≤ L * (1 - f x)) :
    ∀ x, ‖x‖ ≤ 1 → M (P x - f x • b)^2 ≤ 2*(L+1) * (1-|f x|) := by
  have h : ∀ x, ‖x‖ ≤ 1 → 0 ≤ f x →
      M (P x - f x • b)^2 ≤ 2*(L+1) * (1-f x) := by
    intro x hx hf
    have h1 : f x ≤ 1 := (le_abs_self _).trans ((cap x).trans hx)
    have hr : M (P x - f x • b) ≤ M (P x-b) + (1-f x) := by
      have e : P x - f x • b = P x - b + (1-f x) • b := by module
      rw [e]
      refine (tri _ _).trans ?_
      rw [sc, mb, mul_one, abs_of_nonneg (sub_nonneg.mpr h1)]
    have hp := (norm_nonneg _).trans (lower (P x - f x • b))
    have sq := pow_le_pow_left₀ hp hr 2
    nlinarith [expose x hx, sq_nonneg (M (P x - b)-(1-f x))]
  intro x hx
  by_cases hf : 0 ≤ f x
  · rw [abs_of_nonneg hf]
    exact h x hx hf
  · have bad := h (-x) (by simpa using hx) (by rw [map_neg]; linarith)
    have n : M (-(P x - f x • b)) = M (P x - f x • b) := by
      simpa using sc (-1) (P x - f x • b)
    rw [map_neg, map_neg, neg_smul, ← neg_sub', n] at bad
    rw [abs_of_neg (lt_of_not_ge hf)]
    exact bad

end TensorGap
#print axioms TensorGap.centered
