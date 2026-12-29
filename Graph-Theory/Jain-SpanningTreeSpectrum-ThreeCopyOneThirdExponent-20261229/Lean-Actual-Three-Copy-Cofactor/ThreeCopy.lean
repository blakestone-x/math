import Mathlib.LinearAlgebra.Matrix.Kronecker
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Tactic
namespace Jain
open Matrix
open scoped BigOperators Kronecker
variable {I A:Type*} [Fintype I] [DecidableEq I] [Fintype A] [DecidableEq A]
abbrev Full (I A:Type*) := (Fin 3 × I) ⊕ A

def basis3 : Matrix (Fin 3) (Fin 3) ℚ := fun i j=>if j=0 then (if i=0 then 1 else if i=1 then -1 else 0) else if j=1 then (if i=2 then -2 else 1) else 1
def inverse3 : Matrix (Fin 3) (Fin 3) ℚ := fun i j=>if i=0 then (if j=0 then 1/2 else if j=1 then -1/2 else 0) else if i=1 then (if j=2 then -1/3 else 1/6) else 1/3

theorem basis_inv : basis3*inverse3=1 := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp only [mul_apply,Fin.sum_univ_three,basis3,inverse3,one_apply,Fin.ext_iff] <;> norm_num

def lap3 : Matrix (Fin 3) (Fin 3) ℚ := fun i j=>if i=2 ∨ j=2 then 0 else if i=j then 1 else -1
def diag3 : Matrix (Fin 3) (Fin 3) ℚ := fun i j=>if i=0 ∧ j=0 then 2 else 0
theorem lap_basis : lap3*basis3=basis3*diag3 := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp only [mul_apply,Fin.sum_univ_three,basis3,lap3,diag3,Fin.ext_iff] <;> norm_num

def pathBasis : Matrix (Fin 3 × I) (Fin 3 × I) ℚ := basis3 ⊗ₖ (1:Matrix I I ℚ)
def pathInverse : Matrix (Fin 3 × I) (Fin 3 × I) ℚ := inverse3 ⊗ₖ (1:Matrix I I ℚ)

def fullBasis : Matrix (Full I A) (Full I A) ℚ := fromBlocks pathBasis 0 0 1
def fullInverse : Matrix (Full I A) (Full I A) ℚ := fromBlocks pathInverse 0 0 1

theorem path_basis_inv : (pathBasis:Matrix (Fin 3 × I) _ ℚ)*pathInverse=1 := by
  rw [pathBasis,pathInverse,←mul_kronecker_mul,basis_inv]
  simp

theorem full_basis_inv : (fullBasis:Matrix (Full I A) _ ℚ)*fullInverse=1 := by
  simp [fullBasis,fullInverse,fromBlocks_multiply,path_basis_inv,fromBlocks_one]

def pathBlock (T E:Matrix I I ℚ) : Matrix (Fin 3 × I) (Fin 3 × I) ℚ :=
  (1:Matrix (Fin 3) (Fin 3) ℚ)⊗ₖT+lap3⊗ₖE

def targetPath (T E:Matrix I I ℚ) : Matrix (Fin 3 × I) (Fin 3 × I) ℚ :=
  (1:Matrix (Fin 3) (Fin 3) ℚ)⊗ₖT+diag3⊗ₖE

def repeatB (B:Matrix I A ℚ) : Matrix (Fin 3 × I) A ℚ := fun x a=>B x.2 a
def repeatC (C:Matrix A I ℚ) : Matrix A (Fin 3 × I) ℚ := fun a x=>C a x.2
def targetB (B:Matrix I A ℚ) : Matrix (Fin 3 × I) A ℚ := fun x a=>if x.1=2 then B x.2 a else 0
def targetC (C:Matrix A I ℚ) : Matrix A (Fin 3 × I) ℚ := fun a x=>if x.1=2 then 3*C a x.2 else 0

def cofactorQ (T E:Matrix I I ℚ) (B:Matrix I A ℚ) (C:Matrix A I ℚ) (D:Matrix A A ℚ) : Matrix (Full I A) (Full I A) ℚ :=
  fromBlocks (pathBlock T E) (repeatB B) (repeatC C) D

def blockQ (T E:Matrix I I ℚ) (B:Matrix I A ℚ) (C:Matrix A I ℚ) (D:Matrix A A ℚ) : Matrix (Full I A) (Full I A) ℚ :=
  fromBlocks (targetPath T E) (targetB B) (targetC C) D

theorem path_intertwine (T E:Matrix I I ℚ) : pathBlock T E*pathBasis=pathBasis*targetPath T E := by
  unfold pathBlock pathBasis targetPath
  rw [add_mul,mul_add,←mul_kronecker_mul,←mul_kronecker_mul,←mul_kronecker_mul,←mul_kronecker_mul]
  simp [lap_basis]

omit [Fintype A] [DecidableEq A] in theorem B_intertwine (B:Matrix I A ℚ) : pathBasis*targetB B=repeatB B := by
  ext x a
  obtain ⟨k,i⟩:=x
  simp only [mul_apply,Fintype.sum_prod_type,pathBasis,kronecker_apply,targetB,repeatB]
  simp_rw [one_apply]
  fin_cases k <;> simp [basis3,ite_mul,mul_ite]

omit [Fintype A] [DecidableEq A] in theorem C_intertwine (C:Matrix A I ℚ) : repeatC C*pathBasis=targetC C := by
  ext a x
  obtain ⟨k,i⟩:=x
  simp only [mul_apply,Fintype.sum_prod_type,pathBasis,kronecker_apply,repeatC,targetC]
  simp_rw [one_apply]
  fin_cases k <;> simp [Fin.sum_univ_three,basis3] ; ring

theorem intertwine (T E:Matrix I I ℚ) (B:Matrix I A ℚ) (C:Matrix A I ℚ) (D:Matrix A A ℚ) :
    cofactorQ T E B C D*fullBasis=fullBasis*blockQ T E B C D := by
  simp [cofactorQ,fullBasis,blockQ,fromBlocks_multiply,path_intertwine,B_intertwine,C_intertwine]

theorem det_equal (T E:Matrix I I ℚ) (B:Matrix I A ℚ) (C:Matrix A I ℚ) (D:Matrix A A ℚ) :
    (cofactorQ T E B C D).det=(blockQ T E B C D).det := by
  have he := congrArg Matrix.det (intertwine T E B C D)
  simp only [det_mul] at he
  have hInv := congrArg Matrix.det (full_basis_inv (I:=I) (A:=A))
  simp only [det_mul,det_one] at hInv
  have hn:(fullBasis : Matrix (Full I A) _ ℚ).det≠0 := by intro h; rw [h,zero_mul] at hInv; contradiction
  exact mul_right_cancel₀ hn (he.trans (mul_comm _ _))

end Jain

#print axioms Jain.Full
#print axioms Jain.basis3
#print axioms Jain.inverse3
#print axioms Jain.basis_inv
#print axioms Jain.lap3
#print axioms Jain.diag3
#print axioms Jain.lap_basis
#print axioms Jain.pathBasis
#print axioms Jain.pathInverse
#print axioms Jain.fullBasis
#print axioms Jain.fullInverse
#print axioms Jain.path_basis_inv
#print axioms Jain.full_basis_inv
#print axioms Jain.pathBlock
#print axioms Jain.targetPath
#print axioms Jain.repeatB
#print axioms Jain.repeatC
#print axioms Jain.targetB
#print axioms Jain.targetC
#print axioms Jain.cofactorQ
#print axioms Jain.blockQ
#print axioms Jain.path_intertwine
#print axioms Jain.B_intertwine
#print axioms Jain.C_intertwine
#print axioms Jain.intertwine
#print axioms Jain.det_equal
