import Mathlib.LinearAlgebra.Matrix.SchurComplement
import Mathlib.LinearAlgebra.Matrix.Rank
import Mathlib.LinearAlgebra.Matrix.PosDef
import Mathlib.Data.Real.StarOrdered
import Mathlib.RingTheory.PowerSeries.Basic
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.LinearAlgebra.Prod
import Mathlib.LinearAlgebra.Pi
import Mathlib.Tactic
open Matrix
open scoped BigOperators
namespace JordanPair
variable {ι : Type*} [Fintype ι] [DecidableEq ι]
variable {R : Type*} [CommRing R]
def companion (A B : Matrix ι ι R) : Matrix (ι⊕ι) (ι⊕ι) R := fromBlocks A B 1 0
def gramA (N : Matrix ι ι R) : Matrix ι ι R := N+Nᵀ
def gramB (N : Matrix ι ι R) : Matrix ι ι R := -(Nᵀ*N)
def triangular (N : Matrix ι ι R) : Matrix (ι⊕ι) (ι⊕ι) R := fromBlocks Nᵀ 0 1 N
def changeBasis (N : Matrix ι ι R) : Matrix (ι⊕ι) (ι⊕ι) R := fromBlocks 1 (-N) 0 1
def changeInv (N : Matrix ι ι R) : Matrix (ι⊕ι) (ι⊕ι) R := fromBlocks 1 N 0 1
theorem change_left_inv (N : Matrix ι ι R) : changeInv N * changeBasis N=1 := by
  simp [changeBasis,changeInv,fromBlocks_multiply,fromBlocks_one]
theorem change_right_inv (N : Matrix ι ι R) : changeBasis N * changeInv N=1 := by
  simp [changeBasis,changeInv,fromBlocks_multiply,fromBlocks_one]
theorem change_det (N : Matrix ι ι R) : (changeBasis N).det=1 := by simp [changeBasis]
theorem changeInv_det (N : Matrix ι ι R) : (changeInv N).det=1 := by simp [changeInv]
theorem companion_intertwine (N : Matrix ι ι R) :
    changeBasis N * companion (gramA N) (gramB N) = triangular N * changeBasis N := by
  simp [changeBasis,companion,gramA,gramB,triangular,fromBlocks_multiply,add_assoc,add_comm]
theorem companion_similarity (N : Matrix ι ι R) :
    companion (gramA N) (gramB N) = changeInv N * triangular N * changeBasis N := by
  rw [Matrix.mul_assoc,← companion_intertwine,← Matrix.mul_assoc,change_left_inv,Matrix.one_mul]
theorem companion_pow (N : Matrix ι ι R) (k : ℕ) :
    companion (gramA N) (gramB N)^k = changeInv N * triangular N^k * changeBasis N := by
  induction k with
  | zero => simp [change_left_inv]
  | succ k ih =>
    rw [pow_succ,ih,companion_similarity N,pow_succ]
    calc
      _ = changeInv N * triangular N^k * (changeBasis N * changeInv N) * triangular N * changeBasis N := by simp [Matrix.mul_assoc]
      _ = _ := by simp [change_right_inv,Matrix.mul_assoc]
def lowerLeft (M : Matrix ι ι R) : Matrix (ι⊕ι) (ι⊕ι) R := fromBlocks 0 0 M 0
theorem triangular_sq (N : Matrix ι ι R) (hn : N*N=0) :
    triangular N ^ 2 = lowerLeft (N+Nᵀ) := by
  have ht : Nᵀ*Nᵀ=0 := by rw [← transpose_mul,hn,transpose_zero]
  simp [pow_two,triangular,lowerLeft,fromBlocks_multiply,hn,ht,add_comm]
theorem triangular_cube (N : Matrix ι ι R) (hn : N*N=0) :
    triangular N ^ 3 = lowerLeft (N*Nᵀ) := by
  have ht : Nᵀ*Nᵀ=0 := by rw [← transpose_mul,hn,transpose_zero]
  rw [show (3:ℕ)=2+1 by decide,pow_succ,triangular_sq N hn]
  simp [triangular,lowerLeft,fromBlocks_multiply,Matrix.add_mul,ht]
theorem triangular_four (N : Matrix ι ι R) (hn : N*N=0) :
    triangular N ^ 4 = 0 := by
  rw [show (4:ℕ)=2+2 by decide,pow_add,triangular_sq N hn]
  simp [lowerLeft,fromBlocks_multiply,fromBlocks_zero]
theorem companion_four (N : Matrix ι ι R) (hn : N*N=0) :
    companion (gramA N) (gramB N)^4=0 := by
  rw [companion_pow,triangular_four N hn,Matrix.mul_zero,Matrix.zero_mul]
theorem pencil_factor (N : Matrix ι ι R) (z : R) :
    z^2•1-z•gramA N-gramB N = (z•1-Nᵀ)*(z•1-N) := by
  simp only [gramA,gramB,Matrix.sub_mul,Matrix.mul_sub,Matrix.smul_mul,Matrix.mul_smul,Matrix.one_mul,Matrix.mul_one,smul_add,pow_two,sub_neg_eq_add]
  simp only [smul_sub,smul_smul]
  abel
end JordanPair

#print axioms JordanPair.companion
#print axioms JordanPair.gramA
#print axioms JordanPair.gramB
#print axioms JordanPair.triangular
#print axioms JordanPair.changeBasis
#print axioms JordanPair.changeInv
#print axioms JordanPair.change_left_inv
#print axioms JordanPair.change_right_inv
#print axioms JordanPair.change_det
#print axioms JordanPair.changeInv_det
#print axioms JordanPair.companion_intertwine
#print axioms JordanPair.companion_similarity
#print axioms JordanPair.companion_pow
#print axioms JordanPair.lowerLeft
#print axioms JordanPair.triangular_sq
#print axioms JordanPair.triangular_cube
#print axioms JordanPair.triangular_four
#print axioms JordanPair.companion_four
#print axioms JordanPair.pencil_factor
