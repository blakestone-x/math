import JordanCounts
open Matrix
open scoped BigOperators

namespace JordanPair
variable {ι : Type*} [Fintype ι] [DecidableEq ι]
theorem quadratic_linear_vanish (a b : ℝ) (ha : 0≤a)
    (h : ∀ z : ℝ, 0 ≤ a*z^2-b*z) : b=0 := by
  by_contra hb
  let z := b/(2*(a+1))
  have hq := h z
  have hp : 0 < a+1 := by linarith
  have hden : 0 < 2*(a+1) := by positivity
  have hz : 2*(a+1)*z=b := by dsimp [z]; field_simp
  have hz0 : z≠0 := div_ne_zero hb hden.ne'
  have hzz : 0 < z^2 := sq_pos_of_ne_zero hz0
  rw [← hz] at hq
  nlinarith [mul_nonneg ha (sq_nonneg z)]
theorem quadratic_compression_zero (A M : Matrix ι ι ℝ)
    (h : ∀ z : ℝ, (z^2•1-z•A+M).PosSemidef)
    (x : ι→ℝ) (hx : M *ᵥ x=0) : x ⬝ᵥ (A *ᵥ x)=0 := by
  apply quadratic_linear_vanish (x ⬝ᵥ x) _
  · unfold dotProduct
    exact Finset.sum_nonneg fun i _ => mul_self_nonneg (x i)
  · intro z
    have hq := (h z).dotProduct_mulVec_nonneg x
    simpa [Matrix.add_mulVec,Matrix.sub_mulVec,Matrix.smul_mulVec,dotProduct_add,dotProduct_sub,dotProduct_smul,hx,mul_comm] using hq
omit [Fintype ι] in
theorem quadratic_at_zero_psd (A M : Matrix ι ι ℝ) (h : ∀ z : ℝ, (z^2•1-z•A+M).PosSemidef) :
    M.PosSemidef := by simpa using h 0
end JordanPair

#print axioms JordanPair.quadratic_linear_vanish
#print axioms JordanPair.quadratic_compression_zero
#print axioms JordanPair.quadratic_at_zero_psd
#check JordanPair.companion_kernel_iff
#check JordanPair.exact_bipartite_jordan_ranks
#check JordanPair.gram_rank_padding
#check JordanPair.gram_companion_exact_witness
#check JordanPair.exact_jordan_partition_counts
#check JordanPair.square_sum_exact_order
#check JordanPair.quadratic_compression_zero
