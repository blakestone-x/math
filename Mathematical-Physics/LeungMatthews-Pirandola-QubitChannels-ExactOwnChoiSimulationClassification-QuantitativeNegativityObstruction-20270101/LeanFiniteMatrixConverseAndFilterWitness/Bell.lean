import PartialTrace
import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FinCases
open Matrix BigOperators Complex
namespace OwnChoi
noncomputable section
abbrev Qubit := Fin 2
abbrev QPair := Qubit×Qubit
def partialTranspose {ι κ : Type*} (J : Matrix (ι×κ) (ι×κ) ℂ) : Matrix (ι×κ) (ι×κ) ℂ :=
    fun x y => J (x.1,y.2) (y.1,x.2)
def partialTraceLeft (J : Matrix QPair QPair ℂ) : Matrix Qubit Qubit ℂ :=
    fun i j => ∑ a, J (a,i) (a,j)
def bellVector : QPair → ℂ := fun x => if x.1=x.2 then 1 else 0
theorem bell_component_equations (J : Matrix QPair QPair ℂ) (lam : ℂ)
    (h : (partialTranspose J).mulVec bellVector=lam • bellVector) :
    J (0,0) (0,0)+J (0,1) (1,0)=lam ∧
    J (1,0) (0,1)+J (1,1) (1,1)=lam ∧
    J (0,0) (0,1)+J (0,1) (1,1)=0 ∧
    J (1,0) (0,0)+J (1,1) (1,0)=0 := by
  have hc (a b : Qubit) := congrFun h (a,b)
  refine ⟨?_,?_,?_,?_⟩
  · simpa [partialTranspose,Matrix.mulVec,dotProduct,bellVector,Fintype.sum_prod_type,Fin.sum_univ_two] using hc 0 0
  · simpa [partialTranspose,Matrix.mulVec,dotProduct,bellVector,Fintype.sum_prod_type,Fin.sum_univ_two] using hc 1 1
  · simpa [partialTranspose,Matrix.mulVec,dotProduct,bellVector,Fintype.sum_prod_type,Fin.sum_univ_two] using hc 0 1
  · simpa [partialTranspose,Matrix.mulVec,dotProduct,bellVector,Fintype.sum_prod_type,Fin.sum_univ_two] using hc 1 0
theorem bell_eigenvector_unital (J : Matrix QPair QPair ℂ) (lam : ℝ)
    (hJ : J.IsHermitian)
    (hA : partialTrace J=(1/2:ℂ) • (1 : Matrix Qubit Qubit ℂ))
    (hBell : (partialTranspose J).mulVec bellVector=(lam:ℂ) • bellVector) :
    partialTraceLeft J=(1/2:ℂ) • (1 : Matrix Qubit Qubit ℂ) := by
  obtain ⟨h00,h11,h01,h10⟩ := bell_component_equations J lam hBell
  have ha (a b : Qubit) := congr_fun (congr_fun hA a) b
  have hA00 : J (0,0) (0,0)+J (0,1) (0,1)=1/2 := by simpa [partialTrace,Fin.sum_univ_two,Matrix.one_apply] using ha 0 0
  have hA11 : J (1,0) (1,0)+J (1,1) (1,1)=1/2 := by simpa [partialTrace,Fin.sum_univ_two,Matrix.one_apply] using ha 1 1
  have hA01 : J (0,0) (1,0)+J (0,1) (1,1)=0 := by simpa [partialTrace,Fin.sum_univ_two,Matrix.one_apply] using ha 0 1
  have hA10 : J (1,0) (0,0)+J (1,1) (0,1)=0 := by simpa [partialTrace,Fin.sum_univ_two,Matrix.one_apply] using ha 1 0
  have herm (a b : QPair) : (starRingEnd ℂ) (J a b)=J b a := congr_fun (congr_fun hJ b) a
  have hdiag : J (0,0) (0,0)=J (1,1) (1,1) := by
    have h1 := congrArg (starRingEnd ℂ) h00
    rw [map_add,herm,herm,Complex.conj_ofReal] at h1
    linear_combination h1-h11
  have hB01 : J (0,0) (0,1)+J (1,0) (1,1)=0 := by
    have h1 := congrArg (starRingEnd ℂ) h10
    rw [map_add,herm,herm,map_zero] at h1
    linear_combination h01+h1-hA01
  have hB10 : J (0,1) (0,0)+J (1,1) (1,0)=0 := by
    have h1 := congrArg (starRingEnd ℂ) hB01
    rwa [map_add,herm,herm,map_zero] at h1
  ext a b
  fin_cases a <;> fin_cases b <;> simp [partialTraceLeft,Fin.sum_univ_two]
  · linear_combination hA11+hdiag
  · exact hB01
  · exact hB10
  · linear_combination hA00-hdiag
end
end OwnChoi

#print axioms OwnChoi.Qubit
#print axioms OwnChoi.QPair
#print axioms OwnChoi.partialTranspose
#print axioms OwnChoi.partialTraceLeft
#print axioms OwnChoi.bellVector
#print axioms OwnChoi.bell_component_equations
#print axioms OwnChoi.bell_eigenvector_unital
