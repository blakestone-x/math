import Pak.Forcing
namespace Pak
open MvPolynomial
namespace Layout
variable {d e n M : ℕ} (L : Layout d e n M)
noncomputable def Xtag (t : ℕ) : H :=
  X (C n M-t) * X (C n M+t)
noncomputable def edgeMatrix (j : Fin e) : Matrix (Fin 2) (Fin 2) H :=
  !![X (C n M-L.u j), X (C n M+L.v j); X (C n M-L.v j), X (C n M+L.u j)]

theorem edgeMatrix_index (j : Fin e) (i k : Fin 2) :
    L.edgeMatrix j i k = X (L.index (.inr (j,i)) (.inr (j,k))) := by
  have hb := block_indices n M j (L.u j) (L.v j)
  fin_cases i <;> fin_cases k <;>
    simp [edgeMatrix, index, offset, column, hb]

theorem edge_det (j : Fin e) :
    (L.edgeMatrix j).det = Xtag (n:=n) (M:=M) (L.u j) - Xtag (n:=n) (M:=M) (L.v j) := by
  rw [Matrix.det_fin_two]
  simp [edgeMatrix, Xtag]
  ring

noncomputable def blockMat : Matrix (Idx d e) (Idx d e) H :=
  Matrix.fromBlocks (Matrix.diagonal fun i => X (L.targetDummy i)) 0 0
    ((Matrix.blockDiagonal L.edgeMatrix).submatrix (Equiv.prodComm _ _) (Equiv.prodComm _ _))

theorem mask_eq_blocks :
    @masked (Idx d e) L.index good (Classical.decRel _) = L.blockMat := by
  classical
  ext i j
  cases i <;> cases j
  · rename_i i j
    by_cases h : i=j
    · subst j; simp [masked, blockMat, good, targetDummy]
    · simp [masked, blockMat, good, h]
  · simp [masked, blockMat, good]
  · simp [masked, blockMat, good]
  · rename_i i j
    rcases i with ⟨i,k⟩
    rcases j with ⟨j,l⟩
    by_cases h : i=j
    · subst j
      simp [masked, blockMat, good, Matrix.blockDiagonal_apply, edgeMatrix_index]
    · simp [masked, blockMat, good, Matrix.blockDiagonal_apply, h]

theorem blockMat_det :
    L.blockMat.det = (∏ i, X (L.targetDummy i)) *
      ∏ j, (Xtag (n:=n) (M:=M) (L.u j) - Xtag (n:=n) (M:=M) (L.v j)) := by
  classical
  unfold blockMat
  rw [Matrix.det_fromBlocks_zero₂₁, Matrix.det_diagonal,
    Matrix.det_submatrix_equiv_self, Matrix.det_blockDiagonal]
  simp only [edge_det]

theorem exact_block_coefficient (α : Fin M → ℕ) :
    coeff (L.target α) (Matrix.det (fun i j => X (L.index i j) : Matrix (Idx d e) (Idx d e) H)) =
    coeff (L.target α) ((∏ i, X (L.targetDummy i)) *
      ∏ j, (Xtag (n:=n) (M:=M) (L.u j) - Xtag (n:=n) (M:=M) (L.v j))) := by
  classical
  rw [@det_coeff_mask (Idx d e) _ _ L.index (L.target α) good (Classical.decRel _)
    (fun σ h => L.all_forced α σ h), L.mask_eq_blocks, L.blockMat_det]
end Layout
end Pak

#print axioms Pak.Layout.Xtag
#print axioms Pak.Layout.edgeMatrix
#print axioms Pak.Layout.edgeMatrix_index
#print axioms Pak.Layout.edge_det
#print axioms Pak.Layout.blockMat
#print axioms Pak.Layout.mask_eq_blocks
#print axioms Pak.Layout.blockMat_det
#print axioms Pak.Layout.exact_block_coefficient
