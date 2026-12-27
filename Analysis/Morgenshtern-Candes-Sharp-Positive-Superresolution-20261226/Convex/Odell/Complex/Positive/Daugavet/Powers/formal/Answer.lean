import Bridge

noncomputable section
namespace TensorGap
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- The real norm comparison step, for every dimension, with an explicit gap. -/
theorem obstruction {M : E → ℝ} {C L : ℝ} (hC : 1 ≤ C) (hL : 0 ≤ L)
    (lower : ∀ x : E, ‖x‖ ≤ M x)
    (upper : ∀ x : E, M x ≤ C * ‖x‖)
    (tri : ∀ x y, M (x+y) ≤ M x + M y)
    (sc : ∀ (t : ℝ) x, M (t • x) = |t| * M x)
    (P : E →L[ℝ] E) (f : E →L[ℝ] ℝ) (b : E)
    (split : ∀ x, M x = max (M (P x)) (M (x-P x)))
    (pb : P b = b) (mb : M b = 1) (fb : f b = 1)
    (cap : ∀ x, |f x| ≤ ‖x‖)
    (expose : ∀ x, ‖x‖ ≤ 1 → M (P x-b)^2 ≤ L * (1-f x)) :
    ‖-(f.smulRight b)‖ = 1 ∧
    ‖ContinuousLinearMap.id ℝ E + (-(f.smulRight b))‖ ≤ 2 - min (1/(2*(L+1))) (1/C) ∧
    ‖ContinuousLinearMap.id ℝ E + (-(f.smulRight b))‖ < 1 + ‖-(f.smulRight b)‖ :=
  rank_one hC (by positivity) lower upper tri sc P f b split pb mb fb cap
    (centered lower tri sc P f b mb cap expose)

end TensorGap
#print axioms TensorGap.obstruction
