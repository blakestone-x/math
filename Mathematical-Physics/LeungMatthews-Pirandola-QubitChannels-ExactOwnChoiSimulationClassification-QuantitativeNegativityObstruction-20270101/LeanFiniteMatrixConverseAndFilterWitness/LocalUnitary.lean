import ProductObstruction
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
open Matrix BigOperators Complex
open scoped Kronecker
namespace OwnChoi
noncomputable section
def rankOne (v : QPair→ℂ) : Matrix QPair QPair ℂ := fun p q => v p * star (v q)
theorem partialTrace_rankOne (v : QPair→ℂ) :
    partialTrace (rankOne v)=pairMat v*(pairMat v)ᴴ := by
  ext i j
  rfl
theorem liftLeft_conjTranspose (U : Matrix Qubit Qubit ℂ) :
    (liftLeft U : Matrix QPair QPair ℂ)ᴴ=liftLeft Uᴴ := by
  simp [liftLeft,Matrix.conjTranspose_kronecker]
theorem liftLeft_one :
    (liftLeft (1 : Matrix Qubit Qubit ℂ) : Matrix QPair QPair ℂ)=1 := by
  simp [liftLeft]
theorem liftLeft_bell (U : Matrix Qubit Qubit ℂ) :
    (liftLeft U : Matrix QPair QPair ℂ).mulVec bellVector=pairVec U := by
  funext p
  rcases p with ⟨a,b⟩
  fin_cases a <;> fin_cases b <;>
    simp [liftLeft,Matrix.mulVec,dotProduct,bellVector,pairVec,Fintype.sum_prod_type,Fin.sum_univ_two]
theorem partialTranspose_liftLeft (J : Matrix QPair QPair ℂ) (A B : Matrix Qubit Qubit ℂ) :
    partialTranspose ((liftLeft A : Matrix QPair QPair ℂ)*J*liftLeft B) =
      liftLeft A*partialTranspose J*liftLeft B := by
  ext p q
  rcases p with ⟨a,b⟩; rcases q with ⟨c,d⟩
  fin_cases a <;> fin_cases b <;> fin_cases c <;> fin_cases d <;>
    simp [partialTranspose,Matrix.mul_apply,liftLeft,Fintype.sum_prod_type,Fin.sum_univ_two]
theorem partialTrace_liftLeft (J : Matrix QPair QPair ℂ) (A B : Matrix Qubit Qubit ℂ) :
    partialTrace ((liftLeft A : Matrix QPair QPair ℂ)*J*liftLeft B)=A*partialTrace J*B := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [partialTrace,Matrix.mul_apply,liftLeft,Fintype.sum_prod_type,Fin.sum_univ_two] <;> ring
def blockAt (J : Matrix QPair QPair ℂ) (b d : Qubit) : Matrix Qubit Qubit ℂ :=
    fun i j=>J (i,b) (j,d)
theorem traceLeft_block (J : Matrix QPair QPair ℂ) (b d : Qubit) :
    partialTraceLeft J b d=(blockAt J b d).trace := rfl
theorem blockAt_liftLeft (J : Matrix QPair QPair ℂ) (A B : Matrix Qubit Qubit ℂ) (b d : Qubit) :
    blockAt ((liftLeft A : Matrix QPair QPair ℂ)*J*liftLeft B) b d=A*blockAt J b d*B := by
  ext i j
  fin_cases i <;> fin_cases j <;> fin_cases b <;> fin_cases d <;>
    simp [blockAt,Matrix.mul_apply,liftLeft,Fintype.sum_prod_type,Fin.sum_univ_two]
theorem partialTraceLeft_local_invariant (J : Matrix QPair QPair ℂ) (U : Matrix Qubit Qubit ℂ)
    (hU : U*Uᴴ=1) :
    partialTraceLeft ((liftLeft Uᴴ : Matrix QPair QPair ℂ)*J*liftLeft U)=partialTraceLeft J := by
  ext i j
  rw [traceLeft_block,traceLeft_block,blockAt_liftLeft,Matrix.trace_mul_cycle,hU,Matrix.one_mul]
theorem maxEntangled_eigenvector_unital (J : Matrix QPair QPair ℂ) (v : QPair→ℂ) (lam : ℝ)
    (hJ : J.IsHermitian) (hA : partialTrace J=(1/2:ℂ) • (1 : Matrix Qubit Qubit ℂ))
    (hv : partialTrace (rankOne v)=(1/2:ℂ) • (1 : Matrix Qubit Qubit ℂ))
    (hK : (partialTranspose J).mulVec v=(lam:ℂ) • v) :
    partialTraceLeft J=(1/2:ℂ) • (1 : Matrix Qubit Qubit ℂ) := by
  let U := (Real.sqrt 2 : ℂ) • pairMat v
  have hU : U*Uᴴ=1 := by
    rw [partialTrace_rankOne] at hv
    have hs : (Real.sqrt 2:ℂ)*(Real.sqrt 2:ℂ)=2 := by exact_mod_cast Real.mul_self_sqrt (by norm_num : 0≤(2:ℝ))
    simp only [U,Matrix.conjTranspose_smul,Matrix.mul_smul,Matrix.smul_mul,smul_smul,hv]
    have hst : star (Real.sqrt 2:ℂ) = (Real.sqrt 2:ℂ) := Complex.conj_ofReal _
    rw [←mul_assoc,hst,hs]
    norm_num
  have hU' : Uᴴ*U=1 := mul_eq_one_comm.mp hU
  let V := (liftLeft U : Matrix QPair QPair ℂ)
  have hV' : Vᴴ*V=1 := by
    change (liftLeft U : Matrix QPair QPair ℂ)ᴴ*liftLeft U=1
    rw [liftLeft_conjTranspose]
    unfold liftLeft
    rw [←Matrix.mul_kronecker_mul,Matrix.one_mul,hU']
    exact liftLeft_one
  let J' := Vᴴ*J*V
  have hJ' : J'.IsHermitian := Matrix.isHermitian_conjTranspose_mul_mul V hJ
  have hA' : partialTrace J'=(1/2:ℂ) • (1 : Matrix Qubit Qubit ℂ) := by
    change partialTrace ((liftLeft U : Matrix QPair QPair ℂ)ᴴ*J*liftLeft U)=_
    rw [liftLeft_conjTranspose,partialTrace_liftLeft,hA,Matrix.mul_smul Uᴴ (1/2:ℂ) (1:Matrix Qubit Qubit ℂ),Matrix.mul_one,Matrix.smul_mul (1/2:ℂ) Uᴴ U,hU']
  have hbell : V.mulVec bellVector=(Real.sqrt 2:ℂ) • v := by
    change (liftLeft U : Matrix QPair QPair ℂ).mulVec bellVector=_
    rw [liftLeft_bell]
    rfl
  have hBell' : (partialTranspose J').mulVec bellVector=(lam:ℂ) • bellVector := by
    change (partialTranspose ((liftLeft U : Matrix QPair QPair ℂ)ᴴ*J*liftLeft U)).mulVec bellVector=_
    rw [liftLeft_conjTranspose,partialTranspose_liftLeft,←liftLeft_conjTranspose]
    change (Vᴴ*partialTranspose J*V).mulVec bellVector=_
    rw [←Matrix.mulVec_mulVec,←Matrix.mulVec_mulVec,hbell,Matrix.mulVec_smul,hK,Matrix.mulVec_smul,Matrix.mulVec_smul]
    have he : (Real.sqrt 2:ℂ) • Vᴴ.mulVec v=bellVector := by
      rw [←Matrix.mulVec_smul,←hbell,Matrix.mulVec_mulVec,hV',Matrix.one_mulVec]
    rw [smul_comm (Real.sqrt 2:ℂ) (lam:ℂ),he]
  have hB := bell_eigenvector_unital J' lam hJ' hA' hBell'
  rw [show J'= (liftLeft Uᴴ : Matrix QPair QPair ℂ)*J*liftLeft U by simp [J',V,liftLeft_conjTranspose],
    partialTraceLeft_local_invariant J U hU] at hB
  exact hB
end
end OwnChoi

#print axioms OwnChoi.rankOne
#print axioms OwnChoi.partialTrace_rankOne
#print axioms OwnChoi.liftLeft_conjTranspose
#print axioms OwnChoi.liftLeft_one
#print axioms OwnChoi.liftLeft_bell
#print axioms OwnChoi.partialTranspose_liftLeft
#print axioms OwnChoi.partialTrace_liftLeft
#print axioms OwnChoi.blockAt
#print axioms OwnChoi.traceLeft_block
#print axioms OwnChoi.blockAt_liftLeft
#print axioms OwnChoi.partialTraceLeft_local_invariant
#print axioms OwnChoi.maxEntangled_eigenvector_unital
