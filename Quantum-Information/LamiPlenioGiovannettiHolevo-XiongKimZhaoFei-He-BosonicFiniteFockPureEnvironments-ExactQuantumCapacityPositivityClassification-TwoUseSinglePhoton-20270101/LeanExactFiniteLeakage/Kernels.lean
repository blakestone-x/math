import TensorBlocks
namespace BosonicTwoUse
open Matrix Finset
def nullVector (x y:ℝ) : Fin 3→ℝ := ![y,x,y]
def sqNorm {I:Type*} [Fintype I] (v:I→ℝ) : ℝ := ∑ i,v i^2
theorem nullVector_sqNorm (x y:ℝ) : sqNorm (nullVector x y)=2*y^2+x^2 := by
  simp [sqNorm,nullVector,Fin.sum_univ_three]; ring
theorem nullVector_nonzero (x y:ℝ) (hx:x≠0) : nullVector x y≠0 := by
  intro h
  have hh:=congrFun h (1:Fin 3)
  exact hx (by simpa [nullVector] using hh)
theorem blockG_transpose_null (x y s:ℝ) : (blockG x y s).transpose.mulVec (nullVector x y)=0 := by
  funext i
  fin_cases i <;> simp [blockG,nullVector,Matrix.mulVec,dotProduct,Fin.sum_univ_three] <;> ring
theorem blockG_kernel_zero (x y s:ℝ) (hx:x≠0) (hs:s≠0) (v:Fin 2→ℝ)
    (h:(blockG x y s).mulVec v=0) : v=0 := by
  have h0:=congrFun h (0:Fin 3)
  have h2:=congrFun h (2:Fin 3)
  simp [blockG,Matrix.mulVec,dotProduct,Fin.sum_univ_two,Matrix.smul_apply] at h0 h2
  funext i
  fin_cases i
  · exact by simpa [hs,hx] using h2
  · exact by simpa [hs,hx] using h0
theorem blockG_transpose_kernel (x y s:ℝ) (hx:x≠0) (hs:s≠0) (v:Fin 3→ℝ) :
    (blockG x y s).transpose.mulVec v=0↔∃ c:ℝ,v=c•nullVector x y := by
  constructor
  · intro h
    have h0:=congrFun h (0:Fin 2)
    have h1:=congrFun h (1:Fin 2)
    simp [blockG,Matrix.mulVec,dotProduct,Fin.sum_univ_three] at h0 h1
    have h0':y*v 1-x*v 2=0 := by
      apply (mul_eq_zero.mp (show s*(y*v 1-x*v 2)=0 by linarith)).resolve_left hs
    have h1':y*v 1-x*v 0=0 := by
      apply (mul_eq_zero.mp (show s*(y*v 1-x*v 0)=0 by linarith)).resolve_left hs
    refine ⟨v 1/x,?_⟩
    funext i
    fin_cases i
    · simp [nullVector,Pi.smul_apply,smul_eq_mul]; field_simp; nlinarith
    · simp [nullVector,Pi.smul_apply,smul_eq_mul]; field_simp
    · simp [nullVector,Pi.smul_apply,smul_eq_mul]; field_simp; nlinarith
  · rintro ⟨c,rfl⟩
    rw [Matrix.mulVec_smul,blockG_transpose_null,smul_zero]
theorem nullVector_dot_H (x y s:ℝ) :
    (fun j:Fin 2=>dotProduct (nullVector x y) (fun i=>blockH x y s i j))=![2*s*x*y,-2*s*x*y] := by
  funext j
  fin_cases j <;> simp [nullVector,blockH,dotProduct,Fin.sum_univ_three,Matrix.smul_apply] <;> ring
theorem nullVector_dot_H_sqNorm (x y s:ℝ) :
    sqNorm (fun j:Fin 2=>dotProduct (nullVector x y) (fun i=>blockH x y s i j))=8*s^2*x^2*y^2 := by
  rw [nullVector_dot_H]
  simp [sqNorm,Fin.sum_univ_two]
  ring
end BosonicTwoUse

#print axioms BosonicTwoUse.nullVector
#print axioms BosonicTwoUse.sqNorm
#print axioms BosonicTwoUse.nullVector_sqNorm
#print axioms BosonicTwoUse.nullVector_nonzero
#print axioms BosonicTwoUse.blockG_transpose_null
#print axioms BosonicTwoUse.blockG_kernel_zero
#print axioms BosonicTwoUse.blockG_transpose_kernel
#print axioms BosonicTwoUse.nullVector_dot_H
#print axioms BosonicTwoUse.nullVector_dot_H_sqNorm
