import CutAlgebra
import Rotation
open Matrix BigOperators
namespace Gerling
noncomputable section
theorem dot_eq_dotProduct (v w : V) : dot v w=v ⬝ᵥ w := by
  simp [dot,dotProduct,Fin.sum_univ_succ]
  ring
theorem orthogonal_dot (O : OMat) (hO : Oᵀ*O=1) (v w : V) :
    dot (O.mulVec v) (O.mulVec w)=dot v w := by
  rw [dot_eq_dotProduct,dot_eq_dotProduct,Matrix.dotProduct_mulVec,Matrix.vecMul_mulVec,hO,Matrix.vecMul_one]
def vectorColumns (u v w : V) : OMat := fun i j => ![u i,v i,w i] j
theorem det_vectorColumns (u v w : V) : (vectorColumns u v w).det=triple u v w := by
  rw [Matrix.det_fin_three]
  simp [vectorColumns,triple,cross,dot,Matrix.cons_val_two,Matrix.vecHead,Matrix.vecTail,Function.comp_apply]
  ring
theorem columns_mulVec (O : OMat) (u v w : V) :
    vectorColumns (O.mulVec u) (O.mulVec v) (O.mulVec w)=O*vectorColumns u v w := by
  ext i j
  fin_cases j <;> simp [vectorColumns,Matrix.mulVec,dotProduct,Matrix.mul_apply]
theorem triple_matrix_covariance (O : OMat) (u v w : V) :
    triple (O.mulVec u) (O.mulVec v) (O.mulVec w)=O.det*triple u v w := by
  rw [←det_vectorColumns,columns_mulVec,Matrix.det_mul,det_vectorColumns]
theorem areaContribution_orthogonal_covariance (O : OMat) (hO : Oᵀ*O=1) (A : ℝ) (v n : V) (x : ℝ) :
    areaContribution A (O.mulVec v) (O.mulVec n) x=areaContribution A v n x := by
  unfold areaContribution
  rw [orthogonal_dot O hO]
theorem edgeContribution_orthogonal_covariance (O : OMat) (hO : Oᵀ*O=1) (L : ℝ) (v n t : V) (x : ℝ×ℝ) :
    edgeContribution L (O.mulVec v) (O.mulVec n) (O.mulVec t) x=O.det*edgeContribution L v n t x := by
  have hd : O.det*O.det=1 := by
    have h := congrArg Matrix.det hO
    rwa [Matrix.det_mul,Matrix.det_transpose,Matrix.det_one] at h
  have hd' : O.det=1 ∨ O.det=(-1) := by
    have h := mul_eq_zero.mp (show (O.det-1)*(O.det+1)=0 by nlinarith)
    exact h.imp (fun H=>by linarith) (fun H=>by linarith)
  unfold edgeContribution
  rw [orthogonal_dot O hO,orthogonal_dot O hO,triple_matrix_covariance]
  rcases hd' with h|h
  · rw [h,one_mul,one_mul]
  · simp [h,signInt_neg]
end
end Gerling

#print axioms Gerling.dot_eq_dotProduct
#print axioms Gerling.orthogonal_dot
#print axioms Gerling.vectorColumns
#print axioms Gerling.det_vectorColumns
#print axioms Gerling.columns_mulVec
#print axioms Gerling.triple_matrix_covariance
#print axioms Gerling.areaContribution_orthogonal_covariance
#print axioms Gerling.edgeContribution_orthogonal_covariance
