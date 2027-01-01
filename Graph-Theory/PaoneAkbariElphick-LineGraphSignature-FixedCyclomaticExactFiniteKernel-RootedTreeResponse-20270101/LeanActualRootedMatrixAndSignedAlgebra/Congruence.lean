import TreeMatrix
namespace Paone
open Matrix
variable {I:Type*} [Fintype I] [DecidableEq I]
noncomputable def rootCongruence (C:Matrix I I ℚ) (u:Matrix I Unit ℚ) : Matrix (Unit⊕I) (Unit⊕I) ℚ :=
  fromBlocks 1 0 (-(C⁻¹*u)) 1
theorem rootCongruence_det (C:Matrix I I ℚ) (u:Matrix I Unit ℚ) :
    (rootCongruence C u).det=1 := by
  simp [rootCongruence]
theorem root_schur_congruence (k:ℚ) (C:Matrix I I ℚ) (u:Matrix I Unit ℚ)
    (hC:C.det≠0) (hs:C.transpose=C) :
    (rootCongruence C u).transpose*rootMatrix k C u*rootCongruence C u=
      fromBlocks (fun _ _=>rootPivot k C u) 0 0 C := by
  have hi:C⁻¹ᵀ=C⁻¹:=by rw [Matrix.transpose_nonsing_inv,hs]
  have hc: C*C⁻¹=1:=Matrix.mul_nonsing_inv C (isUnit_iff_ne_zero.mpr hC)
  have hc': C⁻¹*C=1:=Matrix.nonsing_inv_mul C (isUnit_iff_ne_zero.mpr hC)
  unfold rootCongruence rootMatrix
  rw [Matrix.fromBlocks_transpose]
  simp only [Matrix.transpose_one,Matrix.transpose_zero,Matrix.transpose_neg,Matrix.transpose_mul,hi]
  rw [Matrix.mul_assoc,Matrix.fromBlocks_multiply]
  simp only [Matrix.mul_one,Matrix.mul_zero,zero_add,Matrix.mul_neg,
    ←Matrix.mul_assoc,hc,Matrix.one_mul,add_neg_cancel]
  rw [Matrix.fromBlocks_multiply]
  simp only [Matrix.one_mul,Matrix.mul_zero,Matrix.zero_mul,Matrix.mul_one,Matrix.neg_mul,
    zero_add,add_zero,Matrix.mul_assoc,hc',Matrix.mul_one,add_neg_cancel]
  congr 1
  ext i j
  cases i; cases j
  simp [rootPivot,sub_eq_add_neg,Matrix.mul_assoc]
end Paone
namespace Paone
open Matrix
theorem rootMatrix_symmetric {I:Type*} [Fintype I] [DecidableEq I]
    (k:ℚ) (C:Matrix I I ℚ) (u:Matrix I Unit ℚ) (h:C.transpose=C) :
    (rootMatrix k C u).transpose=rootMatrix k C u := by
  rw [rootMatrix,Matrix.fromBlocks_transpose,Matrix.transpose_transpose,h]
  rfl
theorem modelCons_symmetric (A B:MatrixModel) (hA:A.C.transpose=A.C) (hB:B.C.transpose=B.C) :
    (modelCons A B).C.transpose=(modelCons A B).C := by
  simp [modelCons,Matrix.fromBlocks_transpose,hA,hB]
mutual
theorem treeModel_symmetric (t:RootedTree) : (treeModel t).C.transpose=(treeModel t).C := by
  cases t with
  | node f=>exact rootMatrix_symmetric _ _ _ (forestModel_symmetric f)
theorem forestModel_symmetric (f:Forest) : (forestModel f).C.transpose=(forestModel f).C := by
  cases f with
  | nil=>rfl
  | cons t f=>exact modelCons_symmetric _ _ (treeModel_symmetric t) (forestModel_symmetric f)
end
theorem actual_tree_root_congruence (f:Forest) :
    (rootCongruence (forestModel f).C (forestModel f).u).transpose*
      rootMatrix ((forestResponse f).count-1) (forestModel f).C (forestModel f).u*rootCongruence (forestModel f).C (forestModel f).u=
      fromBlocks (fun _ _=>pivot (forestResponse f)) 0 0 (forestModel f).C := by
  have hf:=forestModel_correct f
  have h:=root_schur_congruence ((forestResponse f).count-1) (forestModel f).C (forestModel f).u hf.1 (forestModel_symmetric f)
  rw [h]
  congr 1
  ext i j
  cases i; cases j
  unfold rootPivot pivot
  rw [←hf.2]
  rfl
end Paone

#print axioms Paone.rootCongruence
#print axioms Paone.rootCongruence_det
#print axioms Paone.root_schur_congruence
#print axioms Paone.rootMatrix_symmetric
#print axioms Paone.modelCons_symmetric
#print axioms Paone.treeModel_symmetric
#print axioms Paone.forestModel_symmetric
#print axioms Paone.actual_tree_root_congruence
