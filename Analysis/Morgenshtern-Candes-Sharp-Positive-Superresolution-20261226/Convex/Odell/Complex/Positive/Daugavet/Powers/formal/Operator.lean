import Exposure

noncomputable section
namespace TensorGap
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- Uniform strict gap for the concrete real rank-one map. -/
theorem rank_one {M : E → ℝ} {C L : ℝ}
    (hC : 1 ≤ C) (hL : 0 < L)
    (lower : ∀ x : E, ‖x‖ ≤ M x)
    (upper : ∀ x : E, M x ≤ C * ‖x‖)
    (tri : ∀ x y, M (x+y) ≤ M x + M y)
    (sc : ∀ (t : ℝ) x, M (t • x) = |t| * M x)
    (P : E →L[ℝ] E) (f : E →L[ℝ] ℝ) (b : E)
    (split : ∀ x, M x = max (M (P x)) (M (x-P x)))
    (pb : P b = b) (mb : M b = 1) (fb : f b = 1)
    (cap : ∀ x, |f x| ≤ ‖x‖)
    (expose : ∀ x, ‖x‖ ≤ 1 → M (P x - f x • b)^2 ≤ L * (1-|f x|)) :
    ‖-(f.smulRight b)‖ = 1 ∧
    ‖ContinuousLinearMap.id ℝ E + (-(f.smulRight b))‖ ≤ 2 - min (1/L) (1/C) ∧
    ‖ContinuousLinearMap.id ℝ E + (-(f.smulRight b))‖ < 1 + ‖-(f.smulRight b)‖ := by
  have nb : ‖b‖ = 1 := by
    have a := cap b
    rw [fb, abs_one] at a
    exact le_antisymm ((lower b).trans mb.le) a
  have nr : ‖-(f.smulRight b)‖ = 1 := by
    rw [norm_neg]
    apply le_antisymm
    · apply ContinuousLinearMap.opNorm_le_of_unit_norm (by norm_num : (0:ℝ) ≤ 1)
      intro x hx
      rw [ContinuousLinearMap.smulRight_apply, norm_smul, nb, mul_one, Real.norm_eq_abs]
      exact (cap x).trans hx.le
    · have h := (f.smulRight b).le_opNorm b
      rw [ContinuousLinearMap.smulRight_apply, fb, one_smul, nb, mul_one] at h
      exact h
  have hc : ∀ x, M (f.smulRight b x) = |f x| := by
    intro x
    rw [ContinuousLinearMap.smulRight_apply, sc, mb, mul_one]
  have gap : ‖ContinuousLinearMap.id ℝ E + (-(f.smulRight b))‖ ≤ 2 - min (1/L) (1/C) := by
    rw [← sub_eq_add_neg]
    apply gap_of_sq hC hL lower upper tri _ P _ split
    · intro x
      rw [ContinuousLinearMap.smulRight_apply, map_smul, pb]
    · intro x
      rw [hc]
      exact cap x
    · intro x hx
      rw [hc, ContinuousLinearMap.smulRight_apply]
      exact expose x hx
    · intro t x ht
      rw [sc, abs_of_nonneg ht]
  refine ⟨nr,gap,?_⟩
  have cp : 0 < C := by linarith
  have pos : 0 < min (1/L) (1/C) := by positivity
  linarith

end TensorGap
#print axioms TensorGap.rank_one
