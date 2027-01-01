import MarkedPSD
namespace Paone
open Matrix
structure MatrixModel where
  V : Type
  finiteV : Fintype V
  decidableV : DecidableEq V
  C : Matrix V V ℚ
  u : Matrix V Unit ℚ
instance modelFinite (M:MatrixModel) : Fintype M.V := M.finiteV
instance modelDecidable (M:MatrixModel) : DecidableEq M.V := M.decidableV
noncomputable def modelResponse (M:MatrixModel) : ℚ := (M.u.transpose*M.C⁻¹*M.u) () ()
def modelEmpty : MatrixModel where
  V:=Empty
  finiteV:=inferInstance
  decidableV:=inferInstance
  C:=0
  u:=0
def stackColumn {I J:Type*} (u:Matrix I Unit ℚ) (v:Matrix J Unit ℚ) : Matrix (I⊕J) Unit ℚ :=
  fun i j=>match i with | Sum.inl x=>u x j | Sum.inr y=>v y j
def modelCons (A B:MatrixModel) : MatrixModel where
  V:=A.V⊕B.V
  finiteV:=inferInstance
  decidableV:=inferInstance
  C:=fromBlocks A.C 0 0 B.C
  u:=stackColumn A.u B.u
def modelNode (k:ℕ) (A:MatrixModel) : MatrixModel where
  V:=Unit⊕A.V
  finiteV:=inferInstance
  decidableV:=inferInstance
  C:=rootMatrix ((k:ℚ)-1) A.C A.u
  u:=rootColumn
theorem modelEmpty_det : modelEmpty.C.det≠0 := by
  change (0:Matrix Empty Empty ℚ).det≠0
  simp
theorem modelEmpty_response : modelResponse modelEmpty=0 := by
  change (((0:Matrix Unit Empty ℚ)*((0:Matrix Empty Empty ℚ)⁻¹))*(0:Matrix Empty Unit ℚ)) () ()=0
  rw [Matrix.zero_mul,Matrix.zero_mul]
  rfl
theorem modelCons_det (A B:MatrixModel) (hA:A.C.det≠0) (hB:B.C.det≠0) : (modelCons A B).C.det≠0 := by
  change (fromBlocks A.C 0 0 B.C).det≠0
  rw [Matrix.det_fromBlocks_zero₂₁]
  exact mul_ne_zero hA hB
theorem modelCons_inverse (A B:MatrixModel) (hA:A.C.det≠0) (hB:B.C.det≠0) :
    (modelCons A B).C⁻¹=fromBlocks A.C⁻¹ 0 0 B.C⁻¹ := by
  apply Matrix.inv_eq_right_inv
  change (fromBlocks A.C 0 0 B.C)*(fromBlocks A.C⁻¹ 0 0 B.C⁻¹)=1
  simp [Matrix.fromBlocks_multiply,Matrix.mul_nonsing_inv _ (isUnit_iff_ne_zero.mpr hA),
    Matrix.mul_nonsing_inv _ (isUnit_iff_ne_zero.mpr hB)]
theorem modelCons_response (A B:MatrixModel) (hA:A.C.det≠0) (hB:B.C.det≠0) :
    modelResponse (modelCons A B)=modelResponse A+modelResponse B := by
  unfold modelResponse
  rw [modelCons_inverse A B hA hB]
  change ((stackColumn A.u B.u).transpose * fromBlocks A.C⁻¹ 0 0 B.C⁻¹ * stackColumn A.u B.u) () ()=_
  rw [Matrix.mul_assoc,Matrix.mul_assoc A.u.transpose,Matrix.mul_assoc B.u.transpose,Matrix.mul_apply,Fintype.sum_sum_type]
  congr 1
  · apply Finset.sum_congr rfl
    intro i _
    simp [stackColumn,Matrix.mul_apply,Fintype.sum_sum_type,Matrix.fromBlocks_apply₁₁,Matrix.fromBlocks_apply₁₂]
  · apply Finset.sum_congr rfl
    intro i _
    simp [stackColumn,Matrix.mul_apply,Fintype.sum_sum_type,Matrix.fromBlocks_apply₂₁,Matrix.fromBlocks_apply₂₂]
theorem modelNode_det (k:ℕ) (A:MatrixModel) (hA:A.C.det≠0)
    (hp:(k:ℚ)-1-modelResponse A≠0) : (modelNode k A).C.det≠0 :=
  rootMatrix_nonsingular _ _ _ hA hp
theorem modelNode_response (k:ℕ) (A:MatrixModel) (hA:A.C.det≠0)
    (hp:(k:ℚ)-1-modelResponse A≠0) :
    modelResponse (modelNode k A)=((k:ℚ)-1-modelResponse A)⁻¹ := by
  unfold modelResponse
  change ((rootColumn (I:=A.V)).transpose * (rootMatrix ((k:ℚ)-1) A.C A.u)⁻¹ * (rootColumn (I:=A.V))) () ()=_
  simp only [rootColumn,Matrix.mul_apply,Fintype.sum_sum_type]
  simp
  simpa [rootColumn,rootPivot,Matrix.mul_apply] using root_inverse_response _ _ _ hA hp
mutual
def treeModel : RootedTree→MatrixModel
  | .node f=>modelNode (forestResponse f).count (forestModel f)
def forestModel : Forest→MatrixModel
  | .nil=>modelEmpty
  | .cons t f=>modelCons (treeModel t) (forestModel f)
end
mutual
theorem treeModel_correct (t:RootedTree) : (treeModel t).C.det≠0 ∧
    modelResponse (treeModel t)=(treeResponse t).rho := by
  cases t with
  | node f=>
    obtain ⟨hC,hr⟩:=forestModel_correct f
    have hp : ((forestResponse f).count:ℚ)-1-modelResponse (forestModel f)≠0 := by rw [hr]; exact root_pivot_nonzero f
    refine ⟨modelNode_det _ _ hC hp,?_⟩
    change modelResponse (modelNode (forestResponse f).count (forestModel f))=(combine (forestResponse f)).rho
    rw [modelNode_response _ _ hC hp,hr]
    rfl
theorem forestModel_correct (f:Forest) : (forestModel f).C.det≠0 ∧
    modelResponse (forestModel f)=(forestResponse f).rho := by
  cases f with
  | nil=>exact ⟨modelEmpty_det,modelEmpty_response⟩
  | cons t f=>
    obtain ⟨ht,hrt⟩:=treeModel_correct t
    obtain ⟨hf,hrf⟩:=forestModel_correct f
    refine ⟨modelCons_det _ _ ht hf,?_⟩
    change modelResponse (modelCons (treeModel t) (forestModel f))=(appendResponse (treeResponse t) (forestResponse f)).rho
    rw [modelCons_response _ _ ht hf,hrt,hrf]
    rfl
end
theorem actual_root_matrix_response (t:RootedTree) :
    (treeModel t).C.det≠0 ∧ HasParity (modelResponse (treeModel t)) 1 ∧
    (treeResponse t).sig≤0 ∧
    ((treeResponse t).sig=0→modelResponse (treeModel t)=1) ∧
    ((treeResponse t).sig= -1→modelResponse (treeModel t)<0→modelResponse (treeModel t)= -1) := by
  obtain ⟨hC,hr⟩:=treeModel_correct t
  rw [hr]
  exact ⟨hC,all_tree_good t⟩
end Paone

#print axioms Paone.MatrixModel
#print axioms Paone.modelFinite
#print axioms Paone.modelDecidable
#print axioms Paone.modelResponse
#print axioms Paone.modelEmpty
#print axioms Paone.stackColumn
#print axioms Paone.modelCons
#print axioms Paone.modelNode
#print axioms Paone.modelEmpty_det
#print axioms Paone.modelEmpty_response
#print axioms Paone.modelCons_det
#print axioms Paone.modelCons_inverse
#print axioms Paone.modelCons_response
#print axioms Paone.modelNode_det
#print axioms Paone.modelNode_response
#print axioms Paone.treeModel
#print axioms Paone.forestModel
#print axioms Paone.treeModel_correct
#print axioms Paone.forestModel_correct
#print axioms Paone.actual_root_matrix_response
