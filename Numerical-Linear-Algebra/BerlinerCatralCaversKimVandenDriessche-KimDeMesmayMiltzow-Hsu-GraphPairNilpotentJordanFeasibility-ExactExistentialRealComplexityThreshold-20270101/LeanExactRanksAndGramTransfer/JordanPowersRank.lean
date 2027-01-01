import JordanKernel
open Matrix
open scoped BigOperators

namespace JordanPair
variable {ι : Type*} [Fintype ι] [DecidableEq ι]
theorem rank_neg_real (A : Matrix ι ι ℝ) : (-A).rank=A.rank := by
  have h : (-A).mulVecLin = -A.mulVecLin := by ext x i; simp
  rw [Matrix.rank,Matrix.rank,h,LinearMap.range_neg]
theorem companion_pow_rank (N : Matrix ι ι ℝ) (k : ℕ) :
    (companion (gramA N) (gramB N)^k).rank=(triangular N^k).rank := by
  rw [companion_pow,rank_mul_eq_left_of_isUnit_det _ _ (by rw [change_det]; exact isUnit_one),
    rank_mul_eq_right_of_isUnit_det _ _ (by rw [changeInv_det]; exact isUnit_one)]
omit [DecidableEq ι] in
theorem lowerLeft_rank (M : Matrix ι ι ℝ) : (lowerLeft M).rank=M.rank := by
  unfold lowerLeft
  rw [block_off_rank,Matrix.rank_zero,zero_add]
theorem gramB_rank (N : Matrix ι ι ℝ) : (gramB N).rank=N.rank := by
  rw [gramB,rank_neg_real,Matrix.rank_transpose_mul_self]
theorem squarezero_ranks (N : Matrix ι ι ℝ) (hN : N*N=0) :
    (companion (gramA N) (gramB N)).rank = Fintype.card ι+N.rank ∧
    (companion (gramA N) (gramB N)^2).rank = (N+Nᵀ).rank ∧
    (companion (gramA N) (gramB N)^3).rank = N.rank ∧
    companion (gramA N) (gramB N)^4 = 0 := by
  refine ⟨?_,?_,?_,companion_four N hN⟩
  · rw [companion_rank,gramB_rank]
  · rw [companion_pow_rank,triangular_sq N hN,lowerLeft_rank]
  · rw [companion_pow_rank,triangular_cube N hN,lowerLeft_rank,Matrix.rank_self_mul_transpose]
variable {L V : Type*} [Fintype L] [Fintype V] [DecidableEq L] [DecidableEq V]
def bipartiteN (X : Matrix L V ℝ) : Matrix (L⊕V) (L⊕V) ℝ := fromBlocks 0 X 0 0
omit [DecidableEq L] [DecidableEq V] in
theorem bipartiteN_square (X : Matrix L V ℝ) : bipartiteN X*bipartiteN X=0 := by
  simp [bipartiteN,fromBlocks_multiply,fromBlocks_zero]
omit [DecidableEq L] [DecidableEq V] in
theorem bipartiteN_rank (X : Matrix L V ℝ) : (bipartiteN X).rank=X.rank := by
  unfold bipartiteN
  rw [block_off_rank,Matrix.rank_zero,add_zero]
omit [Fintype L] [Fintype V] [DecidableEq L] [DecidableEq V] in
theorem bipartiteA (X : Matrix L V ℝ) : gramA (bipartiteN X)=fromBlocks 0 X Xᵀ 0 := by
  simp [gramA,bipartiteN,fromBlocks_transpose,fromBlocks_add]
omit [DecidableEq L] [DecidableEq V] in
theorem bipartiteB (X : Matrix L V ℝ) : gramB (bipartiteN X)=fromBlocks 0 0 0 (-(Xᵀ*X)) := by
  simp [gramB,bipartiteN,fromBlocks_transpose,fromBlocks_multiply,fromBlocks_neg]
omit [DecidableEq L] [DecidableEq V] in
theorem bipartiteA_rank (X : Matrix L V ℝ) : (gramA (bipartiteN X)).rank=2*X.rank := by
  rw [bipartiteA,block_off_rank,Matrix.rank_transpose]
  omega
theorem exact_bipartite_jordan_ranks (X : Matrix L V ℝ) :
    (companion (gramA (bipartiteN X)) (gramB (bipartiteN X))).rank = Fintype.card L+Fintype.card V+X.rank ∧
    (companion (gramA (bipartiteN X)) (gramB (bipartiteN X))^2).rank = 2*X.rank ∧
    (companion (gramA (bipartiteN X)) (gramB (bipartiteN X))^3).rank = X.rank ∧
    companion (gramA (bipartiteN X)) (gramB (bipartiteN X))^4=0 := by
  have h := squarezero_ranks (bipartiteN X) (bipartiteN_square X)
  change _ ∧ (_ = (gramA (bipartiteN X)).rank) ∧ _ at h
  simpa only [Fintype.card_sum,bipartiteN_rank,bipartiteA_rank] using h
end JordanPair

#print axioms JordanPair.rank_neg_real
#print axioms JordanPair.companion_pow_rank
#print axioms JordanPair.lowerLeft_rank
#print axioms JordanPair.gramB_rank
#print axioms JordanPair.squarezero_ranks
#print axioms JordanPair.bipartiteN
#print axioms JordanPair.bipartiteN_square
#print axioms JordanPair.bipartiteN_rank
#print axioms JordanPair.bipartiteA
#print axioms JordanPair.bipartiteB
#print axioms JordanPair.bipartiteA_rank
#print axioms JordanPair.exact_bipartite_jordan_ranks
