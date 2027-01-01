import TreeRecurrence


namespace Paone
open Matrix
variable {I:Type*} [Fintype I] [DecidableEq I]
def rootMatrix (k:ℚ) (C:Matrix I I ℚ) (u:Matrix I Unit ℚ) : Matrix (Unit⊕I) (Unit⊕I) ℚ :=
  fromBlocks (fun _ _=>k) u.transpose u C
noncomputable def rootPivot (k:ℚ) (C:Matrix I I ℚ) (u:Matrix I Unit ℚ) : ℚ :=
  k-(u.transpose*C⁻¹*u) () ()
theorem rootMatrix_det (k:ℚ) (C:Matrix I I ℚ) (u:Matrix I Unit ℚ) (hC:C.det≠0) :
    (rootMatrix k C u).det=C.det*rootPivot k C u := by
  letI := Matrix.invertibleOfIsUnitDet C (isUnit_iff_ne_zero.mpr hC)
  rw [rootMatrix,Matrix.det_fromBlocks₂₂,Matrix.det_eq_elem_of_subsingleton _ (),Matrix.invOf_eq_nonsing_inv]
  rfl
theorem rootMatrix_nonsingular (k:ℚ) (C:Matrix I I ℚ) (u:Matrix I Unit ℚ)
    (hC:C.det≠0) (hp:rootPivot k C u≠0) : (rootMatrix k C u).det≠0 := by
  rw [rootMatrix_det k C u hC]
  exact mul_ne_zero hC hp
noncomputable def rootSolution (k:ℚ) (C:Matrix I I ℚ) (u:Matrix I Unit ℚ) : Matrix (Unit⊕I) Unit ℚ :=
  fun i _=>match i with
    | Sum.inl _=>(rootPivot k C u)⁻¹
    | Sum.inr j=>-(C⁻¹*u) j ()*(rootPivot k C u)⁻¹
def rootColumn : Matrix (Unit⊕I) Unit ℚ:=fun i _=>match i with | Sum.inl _=>1 | Sum.inr _=>0
theorem root_solution (k:ℚ) (C:Matrix I I ℚ) (u:Matrix I Unit ℚ)
    (hC:C.det≠0) (hp:rootPivot k C u≠0) :
    rootMatrix k C u*rootSolution k C u=rootColumn := by
  ext i j
  cases j
  cases i with
  | inl i=>
    cases i
    simp only [rootMatrix,rootSolution,rootColumn,Matrix.mul_apply,Fintype.sum_sum_type,
      Matrix.fromBlocks_apply₁₁,Matrix.fromBlocks_apply₁₂,Finset.univ_unique,Finset.sum_singleton,Matrix.transpose_apply]
    change k*(rootPivot k C u)⁻¹+∑ j:I,u j ()*(-(C⁻¹*u) j ()*(rootPivot k C u)⁻¹)=1
    have h : ∀ j:I,u j ()*(-(C⁻¹*u) j ()*(rootPivot k C u)⁻¹)=
      -(u j ()*(C⁻¹*u) j ())* (rootPivot k C u)⁻¹:=by intro j; ring
    simp_rw [h,←Finset.sum_mul,Finset.sum_neg_distrib]
    have he : (u.transpose*C⁻¹*u) () () =∑ j,u j ()*(C⁻¹*u) j () := by
      rw [Matrix.mul_assoc,Matrix.mul_apply]
      rfl
    have hprod : rootPivot k C u*(rootPivot k C u)⁻¹=1:=mul_inv_cancel₀ hp
    have hpiv : rootPivot k C u=k-∑ j,u j ()*(C⁻¹*u) j ():=by rw [rootPivot,he]
    nth_rw 1 [hpiv] at hprod
    rw [sub_mul] at hprod
    linarith
  | inr i=>
    simp only [rootMatrix,rootSolution,rootColumn,Matrix.mul_apply,Fintype.sum_sum_type,
      Matrix.fromBlocks_apply₂₁,Matrix.fromBlocks_apply₂₂,Finset.univ_unique,Finset.sum_singleton]
    change u i ()*(rootPivot k C u)⁻¹+∑ j:I,C i j*(-(C⁻¹*u) j ()*(rootPivot k C u)⁻¹)=0
    have h : ∀ j:I,C i j*(-(C⁻¹*u) j ()*(rootPivot k C u)⁻¹)=
      -(C i j*(C⁻¹*u) j ())* (rootPivot k C u)⁻¹:=by intro j; ring
    simp_rw [h,←Finset.sum_mul,Finset.sum_neg_distrib]
    have he : (∑ j,C i j*(C⁻¹*u) j ())=u i () := by
      change (C*(C⁻¹*u)) i ()=u i ()
      rw [←Matrix.mul_assoc,Matrix.mul_nonsing_inv _ (isUnit_iff_ne_zero.mpr hC),Matrix.one_mul]
    rw [he]
    ring
theorem root_inverse_response (k:ℚ) (C:Matrix I I ℚ) (u:Matrix I Unit ℚ)
    (hC:C.det≠0) (hp:rootPivot k C u≠0) :
    (rootMatrix k C u)⁻¹ (Sum.inl ()) (Sum.inl ())=(rootPivot k C u)⁻¹ := by
  have hdet:=rootMatrix_nonsingular k C u hC hp
  have he:=root_solution k C u hC hp
  have h:=congrArg (fun M:Matrix (Unit⊕I) Unit ℚ=>(rootMatrix k C u)⁻¹*M) he
  change (rootMatrix k C u)⁻¹*(rootMatrix k C u*rootSolution k C u)=
    (rootMatrix k C u)⁻¹*rootColumn at h
  rw [←Matrix.mul_assoc,Matrix.nonsing_inv_mul _ (isUnit_iff_ne_zero.mpr hdet),Matrix.one_mul] at h
  have he':=congrArg (fun M:Matrix (Unit⊕I) Unit ℚ=>M (Sum.inl ()) ()) h
  simp [rootSolution,rootColumn,Matrix.mul_apply,Fintype.sum_sum_type] at he'
  exact he'.symm
end Paone

#print axioms Paone.rootMatrix
#print axioms Paone.rootPivot
#print axioms Paone.rootMatrix_det
#print axioms Paone.rootMatrix_nonsingular
#print axioms Paone.rootSolution
#print axioms Paone.rootColumn
#print axioms Paone.root_solution
#print axioms Paone.root_inverse_response
