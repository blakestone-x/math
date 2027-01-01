import Chains

namespace SP71
open Matrix
variable {I : Type*} [Fintype I] [DecidableEq I]
theorem paired_height (r:I→I) (hr:Function.Involutive r) (U V:Matrix I I ℂ) (K:ℝ)
    (hK:0≤K) (hU:∀ i j,‖U i j‖≤K) (hV:∀ i j,‖V i j‖≤K) (i j:I) :
    ‖paired r U V i j‖≤Fintype.card I*K^2 := by
  rw [paired_entry r hr]
  calc
    ‖∑ k,U i (r k)*V j k‖≤∑ k,‖U i (r k)*V j k‖ := norm_sum_le _ _
    _≤∑ _ : I,K^2 := by
      apply Finset.sum_le_sum
      intro k _
      rw [norm_mul,pow_two]
      exact mul_le_mul (hU _ _) (hV _ _) (norm_nonneg _) hK
    _=Fintype.card I*K^2 := by simp
end SP71

#print axioms SP71.paired_height
