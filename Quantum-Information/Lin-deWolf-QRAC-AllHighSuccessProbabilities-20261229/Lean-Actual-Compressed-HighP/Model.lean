import Mathlib.Analysis.Matrix.Order
import Mathlib.LinearAlgebra.Matrix.Block
import Mathlib.Tactic
namespace QRAC
open Matrix
open scoped MatrixOrder ComplexOrder Kronecker BigOperators
variable {n m Y : Type*} [Fintype n] [DecidableEq n]

structure Density (n : Type*) [Fintype n] where
  mat : Matrix n n ℂ
  psd : mat.PosSemidef
  trace_one : mat.trace=1

structure POVM (n Y : Type*) [Fintype Y] [DecidableEq n] where
  effect : Y→Matrix n n ℂ
  psd : ∀ y,(effect y).PosSemidef
  total : ∑ y,effect y=1

noncomputable def prob (A B : Matrix n n ℂ) : ℝ := (A*B).trace.re

theorem psd_factor (A : Matrix n n ℂ) (hA : A.PosSemidef) :
    ∃ U : Matrix n n ℂ,A=Uᴴ*U := by
  let V : Matrix n n ℂ:=hA.isHermitian.eigenvectorUnitary
  let D : Matrix n n ℂ:=diagonal (fun i=>(Real.sqrt (hA.isHermitian.eigenvalues i):ℂ))
  have hD : Dᴴ=D := by
    ext i j
    by_cases h:i=j
    · subst j; simp [D,Matrix.conjTranspose_apply]
    · simp [D,Matrix.conjTranspose_apply,Matrix.diagonal,h,Ne.symm h]
  have hDD : D*D=diagonal (RCLike.ofReal ∘ hA.isHermitian.eigenvalues) := by
    change diagonal (fun i=>(Real.sqrt (hA.isHermitian.eigenvalues i):ℂ))*diagonal (fun i=>(Real.sqrt (hA.isHermitian.eigenvalues i):ℂ))=_
    rw [diagonal_mul_diagonal]
    congr 1
    funext i
    simp only [Function.comp_apply,←Complex.ofReal_mul]
    exact congrArg Complex.ofReal (Real.mul_self_sqrt (hA.eigenvalues_nonneg i))
  have hspec : A=V*diagonal (RCLike.ofReal ∘ hA.isHermitian.eigenvalues)*Vᴴ := by
    calc
      A = _ := hA.isHermitian.spectral_theorem
      _ = _ := by rw [Unitary.conjStarAlgAut_apply,star_eq_conjTranspose]
  refine ⟨D*Vᴴ,?_⟩
  rw [conjTranspose_mul,conjTranspose_conjTranspose,hD]
  calc
    A = V*diagonal (RCLike.ofReal ∘ hA.isHermitian.eigenvalues)*Vᴴ := hspec
    _ = _ := by rw [←hDD]; noncomm_ring

theorem trace_product_nonneg (A B : Matrix n n ℂ) (hA : A.PosSemidef) (hB : B.PosSemidef) :
    0≤(A*B).trace := by
  obtain ⟨U,hU⟩:=psd_factor A hA
  rw [hU,Matrix.mul_assoc,Matrix.trace_mul_comm]
  exact (hB.mul_mul_conjTranspose_same U).trace_nonneg

theorem prob_nonneg (A B : Matrix n n ℂ) (hA : A.PosSemidef) (hB : B.PosSemidef) :
    0≤prob A B := (Complex.nonneg_iff.mp (trace_product_nonneg A B hA hB)).1

theorem prob_im_zero (A B : Matrix n n ℂ) (hA : A.PosSemidef) (hB : B.PosSemidef) :
    (A*B).trace.im=0 := (Complex.nonneg_iff.mp (trace_product_nonneg A B hA hB)).2.symm

omit [DecidableEq n] in theorem prob_add_left (A B C : Matrix n n ℂ) : prob (A+B) C=prob A C+prob B C := by
  simp [prob,Matrix.add_mul,Matrix.trace_add]

omit [DecidableEq n] in theorem prob_add_right (A B C : Matrix n n ℂ) : prob A (B+C)=prob A B+prob A C := by
  simp [prob,Matrix.mul_add,Matrix.trace_add]

theorem prob_smul_right (A B : Matrix n n ℂ) (l : ℝ) : prob A (l • B)=l*prob A B := by
  unfold prob
  rw [mul_smul_comm]
  have he : (l • (A*B)).trace=l • (A*B).trace := Matrix.trace_smul l (A*B)
  rw [he]
  simp

omit [DecidableEq n] in theorem prob_sum_left {Z : Type*} (s : Finset Z) (A : Z→Matrix n n ℂ) (B : Matrix n n ℂ) :
    prob (∑ z∈s,A z) B=∑ z∈s,prob (A z) B := by
  classical
  induction s using Finset.induction_on with
  | empty => simp [prob]
  | insert z s hz ih => rw [Finset.sum_insert hz,Finset.sum_insert hz,prob_add_left,ih]

theorem povm_prob_total [Fintype Y] (Q : POVM n Y) (ρ : Density n) :
    ∑ y,prob (Q.effect y) ρ.mat=1 := by
  rw [←prob_sum_left,Q.total]
  simp [prob,ρ.trace_one]

variable {X B : Type*} [Fintype Y] [Fintype X]

noncomputable def eventError (Q : POVM n Y) (ρ : Density n) (bad : Y→Prop) [DecidablePred bad] : ℝ :=
  ∑ y∈Finset.univ.filter bad,prob (Q.effect y) ρ.mat

theorem eventError_nonneg (Q : POVM n Y) (ρ : Density n) (bad : Y→Prop) [DecidablePred bad] :
    0≤eventError Q ρ bad :=
  Finset.sum_nonneg (fun y _=>prob_nonneg _ _ (Q.psd y) ρ.psd)

end QRAC

#print axioms QRAC.Density
#print axioms QRAC.POVM
#print axioms QRAC.prob
#print axioms QRAC.psd_factor
#print axioms QRAC.trace_product_nonneg
#print axioms QRAC.prob_nonneg
#print axioms QRAC.prob_im_zero
#print axioms QRAC.prob_add_left
#print axioms QRAC.prob_add_right
#print axioms QRAC.prob_smul_right
#print axioms QRAC.prob_sum_left
#print axioms QRAC.povm_prob_total
#print axioms QRAC.eventError
#print axioms QRAC.eventError_nonneg
