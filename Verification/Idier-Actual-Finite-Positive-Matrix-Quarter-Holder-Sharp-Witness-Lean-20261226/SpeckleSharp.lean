import Mathlib.Analysis.Matrix.Order
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

open Matrix
open scoped MatrixOrder
namespace SpeckleSharp
noncomputable section
set_option maxHeartbeats 1200000
set_option linter.unusedSimpArgs false
set_option linter.unreachableTactic false
set_option linter.unusedTactic false
set_option linter.unnecessarySeqFocus false

def Q : Matrix (Fin 3) (Fin 3) ℝ := !![1,0,0;0,1,0;0,0,0]

def R₁ (t : ℝ) : Matrix (Fin 3) (Fin 3) ℝ :=
  !![t^2/8,0,t/8;0,t^2/8,0;t/8,0,1/2]

def R₂ (t : ℝ) : Matrix (Fin 3) (Fin 3) ℝ :=
  !![3*t^2/8,-t^2/8,3*t/40;-t^2/8,3*t^2/32,t/10;3*t/40,t/10,1/2]

def A₁ (t : ℝ) := R₁ t * Q
def A₂ (t : ℝ) := R₂ t * Q
def C₁ (t : ℝ) := A₁ t * (A₁ t)ᴴ
def C₂ (t : ℝ) := A₂ t * (A₂ t)ᴴ

theorem R₁_herm (t : ℝ) : (R₁ t).IsHermitian := by
  ext i j; fin_cases i <;> fin_cases j <;> norm_num [R₁, conjTranspose_apply]

theorem R₂_herm (t : ℝ) : (R₂ t).IsHermitian := by
  ext i j; fin_cases i <;> fin_cases j <;> norm_num [R₂, conjTranspose_apply]

theorem R₁_psd (t : ℝ) : (R₁ t).PosSemidef := by
  apply Matrix.posSemidef_iff_dotProduct_mulVec.mpr
  refine ⟨R₁_herm t, fun x => ?_⟩
  simp only [R₁, dotProduct, mulVec, Fin.sum_univ_three]
  simp
  nlinarith [sq_nonneg (t * x 0 + x 2), sq_nonneg (t * x 1), sq_nonneg (x 2)]

theorem R₂_psd (t : ℝ) : (R₂ t).PosSemidef := by
  apply Matrix.posSemidef_iff_dotProduct_mulVec.mpr
  refine ⟨R₂_herm t, fun x => ?_⟩
  simp only [R₂, dotProduct, mulVec, Fin.sum_univ_three]
  simp
  nlinarith [sq_nonneg (t*x 0-t*x 1/3+x 2/5),
    sq_nonneg (t*x 1+12*x 2/5), sq_nonneg (x 2)]

theorem R₁_le_one (t : ℝ) (ht : 0 ≤ t) (ht' : t ≤ 1) : R₁ t ≤ 1 := by
  apply Matrix.le_iff.mpr
  apply Matrix.posSemidef_iff_dotProduct_mulVec.mpr
  refine ⟨?_, fun x => ?_⟩
  · ext i j; fin_cases i <;> fin_cases j <;>
      norm_num [R₁, conjTranspose_apply, Matrix.one_apply]
  · have htsq : 0 ≤ 1-t^2 := by nlinarith
    simp only [R₁, dotProduct, mulVec, Fin.sum_univ_three]
    simp [Matrix.one_apply]
    nlinarith [mul_nonneg htsq (sq_nonneg (x 0)), mul_nonneg htsq (sq_nonneg (x 1)),
      sq_nonneg (t*x 0-x 2), sq_nonneg (x 0), sq_nonneg (x 1), sq_nonneg (x 2)]

theorem R₂_le_one (t : ℝ) (ht : 0 ≤ t) (ht' : t ≤ 1) : R₂ t ≤ 1 := by
  apply Matrix.le_iff.mpr
  apply Matrix.posSemidef_iff_dotProduct_mulVec.mpr
  refine ⟨?_, fun x => ?_⟩
  · ext i j; fin_cases i <;> fin_cases j <;>
      norm_num [R₂, conjTranspose_apply, Matrix.one_apply]
  · have htsq : 0 ≤ 1-t^2 := by nlinarith
    simp only [R₂, dotProduct, mulVec, Fin.sum_univ_three]
    simp [Matrix.one_apply]
    nlinarith [mul_nonneg htsq (sq_nonneg (x 0)), mul_nonneg htsq (sq_nonneg (x 1)),
      sq_nonneg (t*x 0+t*x 1), sq_nonneg (t*x 0-x 2), sq_nonneg (t*x 1-x 2),
      sq_nonneg (x 0), sq_nonneg (x 1), sq_nonneg (x 2)]

theorem A₁_entries (t : ℝ) :
    A₁ t = !![t^2/8,0,0;0,t^2/8,0;t/8,0,0] := by
  ext i j; fin_cases i <;> fin_cases j <;>
    norm_num [A₁,R₁,Q,Matrix.mul_apply,Fin.sum_univ_three] <;> try simp [Matrix.cons_val_two, Matrix.vecHead, Matrix.vecTail] <;> ring

theorem A₂_entries (t : ℝ) :
    A₂ t = !![3*t^2/8,-t^2/8,0;-t^2/8,3*t^2/32,0;3*t/40,t/10,0] := by
  ext i j; fin_cases i <;> fin_cases j <;>
    norm_num [A₂,R₂,Q,Matrix.mul_apply,Fin.sum_univ_three] <;> try simp [Matrix.cons_val_two, Matrix.vecHead, Matrix.vecTail] <;> ring

theorem C₁_entries (t : ℝ) :
    C₁ t = !![t^4/64,0,t^3/64;0,t^4/64,0;t^3/64,0,t^2/64] := by
  rw [C₁,A₁_entries]
  ext i j; fin_cases i <;> fin_cases j <;>
    norm_num [Matrix.mul_apply,Fin.sum_univ_three,conjTranspose_apply] <;> try simp [Matrix.cons_val_two, Matrix.vecHead, Matrix.vecTail] <;> ring

theorem C₂_entries (t : ℝ) :
    C₂ t = !![10*t^4/64,-15*t^4/256,t^3/64;
              -15*t^4/256,25*t^4/1024,0;
              t^3/64,0,t^2/64] := by
  rw [C₂,A₂_entries]
  ext i j; fin_cases i <;> fin_cases j <;>
    norm_num [Matrix.mul_apply,Fin.sum_univ_three,conjTranspose_apply] <;> try simp [Matrix.cons_val_two, Matrix.vecHead, Matrix.vecTail] <;> ring

theorem covariance_difference (t : ℝ) :
    C₁ t - C₂ t = (t^4/64) • (!![-9,15/4,0;15/4,-9/16,0;0,0,0] : Matrix (Fin 3) (Fin 3) ℝ) := by
  rw [C₁_entries,C₂_entries]
  ext i j; fin_cases i <;> fin_cases j <;>
    norm_num [Matrix.cons_val_two, Matrix.vecHead, Matrix.vecTail] <;> ring

theorem factor_difference_21 (t : ℝ) :
    (A₁ t - A₂ t) 2 1 = -t/10 := by
  rw [A₁_entries,A₂_entries]
  norm_num [Matrix.cons_val_two, Matrix.vecHead, Matrix.vecTail]
  ring

theorem covariance_difference_00 (t : ℝ) :
    (C₁ t-C₂ t) 0 0 = -9*t^4/64 := by
  rw [covariance_difference]
  norm_num [Matrix.cons_val_two, Matrix.vecHead, Matrix.vecTail]
  <;> ring

#print axioms R₁_psd
#print axioms R₂_psd
#print axioms R₁_le_one
#print axioms R₂_le_one
#print axioms covariance_difference
#print axioms factor_difference_21
#print axioms covariance_difference_00
end
end SpeckleSharp
