import Witness
import Mathlib.LinearAlgebra.Matrix.ToLinearEquiv
open Matrix BigOperators
namespace Gerling
noncomputable section
abbrev OMat := Matrix (Fin 3) (Fin 3) ℝ
theorem positive_dot_self_of_ne_zero (v : V) (hv : v≠0) : 0<dot v v := by
  by_contra! h
  unfold dot at h
  have h0 : v 0=0 := by nlinarith [sq_nonneg (v 0),sq_nonneg (v 1),sq_nonneg (v 2)]
  have h1 : v 1=0 := by nlinarith [sq_nonneg (v 0),sq_nonneg (v 1),sq_nonneg (v 2)]
  have h2 : v 2=0 := by nlinarith [sq_nonneg (v 0),sq_nonneg (v 1),sq_nonneg (v 2)]
  apply hv
  funext i
  fin_cases i <;> assumption
theorem odd_rotation_fixed_vector (R : OMat) (hR : Rᵀ*R=1) (hd : R.det=1) :
    ∃ v : V,dot v v=1 ∧ R.mulVec v=v := by
  have h : Rᵀ*(R-1)=-(R-1)ᵀ := by rw [Matrix.mul_sub,hR,Matrix.mul_one,Matrix.transpose_sub,Matrix.transpose_one,neg_sub]
  have hdet := congrArg Matrix.det h
  rw [Matrix.det_mul,Matrix.det_transpose,hd,one_mul,Matrix.det_neg,Matrix.det_transpose] at hdet
  norm_num at hdet
  have hz : (R-1).det=0 := by linarith
  obtain ⟨z,hz0,hRz⟩:=Matrix.exists_mulVec_eq_zero_iff.mpr hz
  rw [Matrix.sub_mulVec,Matrix.one_mulVec] at hRz
  have hzR : R.mulVec z=z := sub_eq_zero.mp hRz
  have hp := positive_dot_self_of_ne_zero z hz0
  let v := (Real.sqrt (dot z z))⁻¹ • z
  refine ⟨v,?_,?_⟩
  · dsimp [v]
    rw [dot_smul_left,dot_smul_right]
    field_simp [(Real.sqrt_pos.mpr hp).ne']
    rw [Real.sq_sqrt hp.le]
  · dsimp [v]
    rw [Matrix.mulVec_smul,hzR]
theorem two_reversing_common_axis (O₁ O₂ : OMat) (h₁ : O₁ᵀ*O₁=1) (h₂ : O₂ᵀ*O₂=1)
    (hd₁ : O₁.det = -1) (hd₂ : O₂.det = -1) :
    ∃ v w : V,dot v v=1 ∧ O₁.mulVec v=w ∧ O₂.mulVec v=w := by
  let R := O₂ᵀ*O₁
  have h₂' : O₂*O₂ᵀ=1 := mul_eq_one_comm.mp h₂
  have hR : Rᵀ*R=1 := by
    dsimp [R]
    rw [Matrix.transpose_mul,Matrix.transpose_transpose,Matrix.mul_assoc,←Matrix.mul_assoc O₂ O₂ᵀ,h₂',Matrix.one_mul,h₁]
  have hdR : R.det=1 := by dsimp [R]; rw [Matrix.det_mul,Matrix.det_transpose,hd₁,hd₂]; norm_num
  obtain ⟨v,hv,hRv⟩:=odd_rotation_fixed_vector R hR hdR
  have he := congrArg (fun z : V=>O₂.mulVec z) hRv
  change O₂.mulVec ((O₂ᵀ*O₁).mulVec v)=O₂.mulVec v at he
  rw [Matrix.mulVec_mulVec,←Matrix.mul_assoc,h₂',Matrix.one_mul] at he
  exact ⟨v,O₁.mulVec v,hv,rfl,he.symm⟩
theorem explicit_no_two_reversing_flag_consistency (O₁ O₂ : OMat)
    (h₁ : O₁ᵀ*O₁=1) (h₂ : O₂ᵀ*O₂=1) (hd₁ : O₁.det = -1) (hd₂ : O₂.det = -1)
    (hA : ∀ v w : V,dot v v=1 → O₁.mulVec v=w → O₂.mulVec v=w →
      ∀ x,areaFlag faceArea unitNormal v x=areaFlag faceArea unitNormal w x)
    (hE : ∀ v : V,dot v v=1 → O₁.mulVec v=v → O₂.mulVec v=v →
      ∀ x,edgeFlag edgeLength v unitNormal x = -edgeFlag edgeLength v unitNormal x) : False := by
  obtain ⟨v,w,hv,h₁w,h₂w⟩:=two_reversing_common_axis O₁ O₂ h₁ h₂ hd₁ hd₂
  have hproj := areaFlag_separates_projection faceArea unitNormal v w area_exact_independent (hA v w hv h₁w h₂w)
  have he := same_normal_projections_axis_equal unitNormal v w unitNormal_span hproj
  rw [←he] at h₁w h₂w
  apply explicit_edgeFlag_nonzero v hv
  intro x
  have h := hE v hv h₁w h₂w x
  linarith
end
end Gerling

#print axioms Gerling.OMat
#print axioms Gerling.positive_dot_self_of_ne_zero
#print axioms Gerling.odd_rotation_fixed_vector
#print axioms Gerling.two_reversing_common_axis
#print axioms Gerling.explicit_no_two_reversing_flag_consistency
