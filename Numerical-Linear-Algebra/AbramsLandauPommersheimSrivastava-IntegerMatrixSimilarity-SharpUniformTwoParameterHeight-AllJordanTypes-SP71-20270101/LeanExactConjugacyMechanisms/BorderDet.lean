import Border

namespace SP71
open Matrix
variable {I F:Type*} [Fintype I] [DecidableEq I] [Field F]
theorem det_smul_nonsing_inv (D:Matrix I I F) (hD:D.det≠0) :
    D.det • D⁻¹=D.adjugate := by
  calc
    D.det • D⁻¹ = D⁻¹*(D.det • (1:Matrix I I F)) := by simp
    _ = D⁻¹*(D*D.adjugate) := by rw [Matrix.mul_adjugate]
    _ = D.adjugate := by
      rw [←Matrix.mul_assoc,Matrix.nonsing_inv_mul _ (isUnit_iff_ne_zero.mpr hD),Matrix.one_mul]
theorem bordered_det_field (D:Matrix I I F) (v:Matrix I Unit F) (u:Matrix Unit I F) (a:Matrix Unit Unit F)
    (hD:D.det≠0) :
    (Matrix.fromBlocks D v u a).det=D.det*a () ()-(u*D.adjugate*v) () () := by
  letI := Matrix.invertibleOfIsUnitDet D (isUnit_iff_ne_zero.mpr hD)
  rw [Matrix.det_fromBlocks₁₁,Matrix.det_eq_elem_of_subsingleton (a-u*⅟D*v) (),Matrix.invOf_eq_nonsing_inv]
  have h : (D.det • (u*D⁻¹*v))=u*D.adjugate*v := by
    calc
      D.det • (u*D⁻¹*v)=(D.det • (u*D⁻¹))*v := by rw [Matrix.smul_mul]
      _=(u*(D.det • D⁻¹))*v := by rw [Matrix.mul_smul]
      _=u*D.adjugate*v := by rw [det_smul_nonsing_inv D hD]
  have he:=congrArg (fun M:Matrix Unit Unit F=>M () ()) h
  change D.det*(u*D⁻¹*v) () ()=(u*D.adjugate*v) () () at he
  simp only [Matrix.sub_apply]
  rw [mul_sub,he]
end SP71

#print axioms SP71.det_smul_nonsing_inv
#print axioms SP71.bordered_det_field
