import JordanCore
open Matrix
open scoped BigOperators

namespace JordanPair
open LinearMap
variable {ι κ μ ν : Type*} [Fintype ι] [Fintype κ] [Fintype μ] [Fintype ν]
variable {K : Type*} [Field K]
noncomputable def blockRangeEquiv (A : Matrix ι μ K) (D : Matrix κ ν K) :
    LinearMap.range (fromBlocks A 0 0 D).mulVecLin ≃ₗ[K] LinearMap.range A.mulVecLin × LinearMap.range D.mulVecLin where
  toFun x := ⟨⟨fun i => x.val (Sum.inl i),by
    obtain ⟨y,hy⟩ := x.property
    refine ⟨fun i => y (Sum.inl i),?_⟩
    rw [← hy]
    ext i
    simp [fromBlocks_mulVec,Function.comp_def]⟩,
    ⟨fun i => x.val (Sum.inr i),by
    obtain ⟨y,hy⟩ := x.property
    refine ⟨fun i => y (Sum.inr i),?_⟩
    rw [← hy]
    ext i
    simp [fromBlocks_mulVec,Function.comp_def]⟩⟩
  invFun p := ⟨Sum.elim p.1.val p.2.val,by
    obtain ⟨a,ha⟩ := p.1.property
    obtain ⟨d,hd⟩ := p.2.property
    refine ⟨Sum.elim a d,?_⟩
    rw [← ha,← hd]
    ext i
    rcases i with i|i <;> simp [fromBlocks_mulVec,Function.comp_def]⟩
  left_inv x := by ext i; cases i <;> rfl
  right_inv p := by ext i <;> rfl
  map_add' p q := by ext i <;> rfl
  map_smul' c p := by ext i <;> rfl
omit [Fintype ι] [Fintype κ] in
theorem block_diag_rank (A : Matrix ι μ K) (D : Matrix κ ν K) :
    (fromBlocks A 0 0 D).rank = A.rank+D.rank := by
  unfold Matrix.rank
  rw [(blockRangeEquiv A D).finrank_eq,Module.finrank_prod]
omit [Fintype ι] [Fintype κ] in
theorem block_off_rank (A : Matrix ι ν K) (D : Matrix κ μ K) :
    (fromBlocks 0 A D 0).rank=A.rank+D.rank := by
  have he : fromBlocks 0 A D 0 = (fromBlocks A 0 0 D).submatrix _root_.id (Equiv.sumComm μ ν) := by
    ext i j; cases i <;> cases j <;> rfl
  rw [he]
  have hr := Matrix.rank_submatrix (fromBlocks A 0 0 D) (Equiv.refl (ι⊕κ)) (Equiv.sumComm μ ν)
  exact hr.trans (block_diag_rank A D)
end JordanPair

#print axioms JordanPair.blockRangeEquiv
#print axioms JordanPair.block_diag_rank
#print axioms JordanPair.block_off_rank
