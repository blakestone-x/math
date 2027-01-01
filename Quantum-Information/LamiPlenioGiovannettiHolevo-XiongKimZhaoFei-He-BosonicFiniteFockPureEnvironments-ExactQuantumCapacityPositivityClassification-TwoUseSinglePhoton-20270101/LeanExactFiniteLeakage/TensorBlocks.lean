import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Data.Matrix.Mul
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic




namespace BosonicTwoUse
open Matrix
def V0 (t r:ℝ) : Matrix (Fin 3) (Fin 3) ℝ := !![0,-t,0;r,0,0;0,0,0]
def V1 (a b:ℝ) : Matrix (Fin 3) (Fin 3) ℝ := !![0,0,-a;0,b,0;a,0,0]
abbrev PairOccupation:=Fin 3×Fin 3
def G (t r a b s:ℝ) : Matrix PairOccupation PairOccupation ℝ :=
  fun i j=>s*(V1 a b i.1 j.1*V0 t r i.2 j.2+V0 t r i.1 j.1*V1 a b i.2 j.2)
def H (t r a b s:ℝ) : Matrix PairOccupation PairOccupation ℝ :=
  fun i j=>s*(V1 a b i.1 j.1*V0 t r i.2 j.2-V0 t r i.1 j.1*V1 a b i.2 j.2)
def occ2 : Fin 3→PairOccupation := ![(2,0),(1,1),(0,2)]
def occ1 : Fin 2→PairOccupation := ![(1,0),(0,1)]
def occ3 : Fin 2→PairOccupation := ![(2,1),(1,2)]
def occ0 : Fin 1→PairOccupation := ![(0,0)]
def blockG (x y s:ℝ) : Matrix (Fin 3) (Fin 2) ℝ := s • !![0,-x;y,y;-x,0]
def blockH (x y s:ℝ) : Matrix (Fin 3) (Fin 2) ℝ := s • !![0,-x;y,-y;x,0]
def Gextreme (u s:ℝ) : Matrix (Fin 2) (Fin 1) ℝ := s • !![u;u]
def Hextreme (u s:ℝ) : Matrix (Fin 2) (Fin 1) ℝ := s • !![u;-u]
theorem receiver2_G (t r a b s:ℝ) : (G t r a b s).submatrix occ2 occ1=blockG (a*t) (b*r) s := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [G,V0,V1,occ2,occ1,blockG,Matrix.smul_apply,mul_comm]
theorem receiver2_H (t r a b s:ℝ) : (H t r a b s).submatrix occ2 occ1=blockH (a*t) (b*r) s := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [H,V0,V1,occ2,occ1,blockH,Matrix.smul_apply,mul_comm]
theorem discarded2_G (t r a b s:ℝ) : (G t r a b s).transpose.submatrix occ2 occ1=blockG (a*r) (-b*t) s := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [G,V0,V1,occ2,occ1,blockG,Matrix.smul_apply,mul_comm]
theorem discarded2_H (t r a b s:ℝ) : (H t r a b s).transpose.submatrix occ2 occ1=blockH (a*r) (-b*t) s := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [H,V0,V1,occ2,occ1,blockH,Matrix.smul_apply,mul_comm]
theorem receiver3_G (t r a b s:ℝ) : (G t r a b s).submatrix occ3 occ0=Gextreme (a*r) s := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [G,V0,V1,occ3,occ0,Gextreme,Matrix.smul_apply,mul_comm]
theorem receiver3_H (t r a b s:ℝ) : (H t r a b s).submatrix occ3 occ0=Hextreme (a*r) s := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [H,V0,V1,occ3,occ0,Hextreme,Matrix.smul_apply,mul_comm]
theorem discarded3_G (t r a b s:ℝ) : (G t r a b s).transpose.submatrix occ3 occ0=Gextreme (a*t) s := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [G,V0,V1,occ3,occ0,Gextreme,Matrix.smul_apply,mul_comm]
theorem discarded3_H (t r a b s:ℝ) : (H t r a b s).transpose.submatrix occ3 occ0=Hextreme (a*t) s := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [H,V0,V1,occ3,occ0,Hextreme,Matrix.smul_apply,mul_comm]
def photonNumber (i:PairOccupation) : ℕ := i.1.val+i.2.val
theorem G_total (t r a b s:ℝ) (i j:PairOccupation) (h:photonNumber i+photonNumber j≠3) : G t r a b s i j=0 := by
  rcases i with ⟨i₁,i₂⟩; rcases j with ⟨j₁,j₂⟩
  fin_cases i₁ <;> fin_cases i₂ <;> fin_cases j₁ <;> fin_cases j₂ <;>
    simp_all [photonNumber,G,V0,V1]
theorem H_total (t r a b s:ℝ) (i j:PairOccupation) (h:photonNumber i+photonNumber j≠3) : H t r a b s i j=0 := by
  rcases i with ⟨i₁,i₂⟩; rcases j with ⟨j₁,j₂⟩
  fin_cases i₁ <;> fin_cases i₂ <;> fin_cases j₁ <;> fin_cases j₂ <;>
    simp_all [photonNumber,H,V0,V1]
end BosonicTwoUse

#print axioms BosonicTwoUse.V0
#print axioms BosonicTwoUse.V1
#print axioms BosonicTwoUse.PairOccupation
#print axioms BosonicTwoUse.G
#print axioms BosonicTwoUse.H
#print axioms BosonicTwoUse.occ2
#print axioms BosonicTwoUse.occ1
#print axioms BosonicTwoUse.occ3
#print axioms BosonicTwoUse.occ0
#print axioms BosonicTwoUse.blockG
#print axioms BosonicTwoUse.blockH
#print axioms BosonicTwoUse.Gextreme
#print axioms BosonicTwoUse.Hextreme
#print axioms BosonicTwoUse.receiver2_G
#print axioms BosonicTwoUse.receiver2_H
#print axioms BosonicTwoUse.discarded2_G
#print axioms BosonicTwoUse.discarded2_H
#print axioms BosonicTwoUse.receiver3_G
#print axioms BosonicTwoUse.receiver3_H
#print axioms BosonicTwoUse.discarded3_G
#print axioms BosonicTwoUse.discarded3_H
#print axioms BosonicTwoUse.photonNumber
#print axioms BosonicTwoUse.G_total
#print axioms BosonicTwoUse.H_total
