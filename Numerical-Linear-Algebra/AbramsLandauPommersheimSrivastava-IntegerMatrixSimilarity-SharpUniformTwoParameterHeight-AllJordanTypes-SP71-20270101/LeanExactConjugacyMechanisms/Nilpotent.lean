import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Data.Matrix.Mul
import Mathlib.Tactic
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
import Mathlib.Analysis.Normed.Ring.Lemmas
import Mathlib.Algebra.Polynomial.Coeff
import Mathlib.LinearAlgebra.Matrix.Adjugate
import Mathlib.LinearAlgebra.Matrix.SchurComplement
import Mathlib.RingTheory.Localization.FractionRing



namespace SP71
open Matrix Finset
def jordan (n:ℕ) : Matrix (Fin n) (Fin n) ℤ := fun i j => if i.val+1=j.val then 1 else 0
def scaledJordan (n:ℕ) (H:ℤ) : Matrix (Fin n) (Fin n) ℤ := H • jordan n
def heightLE {n:ℕ} (S:Matrix (Fin n) (Fin n) ℤ) (H:ℤ) : Prop := ∀ i j, |S i j|≤H
theorem jordan_height {n:ℕ} {H:ℤ} (hH:1≤H) : heightLE (jordan n) H := by
  intro i j
  simp only [jordan]
  split
  · simp_all
  · simp; omega
theorem scaledJordan_height {n:ℕ} {H:ℤ} (hH:1≤H) : heightLE (scaledJordan n H) H := by
  intro i j
  simp only [scaledJordan,Matrix.smul_apply,jordan,smul_eq_mul]
  split
  · simp [abs_of_nonneg (by omega : 0≤H)]
  · simp; omega
theorem jordan_mul_succ {n:ℕ} (S:Matrix (Fin (n+1)) (Fin (n+1)) ℤ) (i:Fin n) (j:Fin (n+1)) :
    (jordan (n+1) * S) i.castSucc j = S i.succ j := by
  rw [Matrix.mul_apply]
  have h : ∀ k:Fin (n+1), (i.castSucc:Fin (n+1)).val+1=k.val ↔ k=i.succ := by
    intro k
    constructor
    · intro e
      apply Fin.ext
      simpa using e.symm
    · rintro rfl
      rfl
  simp only [jordan]
  simp_rw [h,ite_mul,one_mul,zero_mul]
  simp
theorem mul_scaledJordan_succ {n:ℕ} (S:Matrix (Fin (n+1)) (Fin (n+1)) ℤ) (H:ℤ)
    (i:Fin (n+1)) (j:Fin n) :
    (S * scaledJordan (n+1) H) i j.succ = H*S i j.castSucc := by
  rw [Matrix.mul_apply]
  have h : ∀ k:Fin (n+1), k.val+1=(j.succ:Fin (n+1)).val ↔ k=j.castSucc := by
    intro k
    constructor
    · intro e
      apply Fin.ext
      exact Nat.add_right_cancel e
    · rintro rfl
      rfl
  simp only [scaledJordan,Matrix.smul_apply,smul_eq_mul,jordan]
  simp_rw [h,mul_ite,mul_one,mul_zero]
  simp [mul_comm]
theorem mul_scaledJordan_zero {n:ℕ} (S:Matrix (Fin (n+1)) (Fin (n+1)) ℤ) (H:ℤ)
    (i:Fin (n+1)) : (S * scaledJordan (n+1) H) i 0=0 := by
  simp [Matrix.mul_apply,scaledJordan,jordan]
theorem intertwiner_firstColumn {n:ℕ} (S:Matrix (Fin (n+1)) (Fin (n+1)) ℤ) (H:ℤ)
    (h:jordan (n+1)*S=S*scaledJordan (n+1) H) (i:Fin n) : S i.succ 0=0 := by
  rw [←jordan_mul_succ S i 0,h,mul_scaledJordan_zero]
theorem intertwiner_diagonal_step {n:ℕ} (S:Matrix (Fin (n+1)) (Fin (n+1)) ℤ) (H:ℤ)
    (h:jordan (n+1)*S=S*scaledJordan (n+1) H) (i:Fin n) :
    S i.succ i.succ=H*S i.castSucc i.castSucc := by
  rw [←jordan_mul_succ S i i.succ,h,mul_scaledJordan_succ]
theorem intertwiner_diagonal {n:ℕ} (S:Matrix (Fin (n+1)) (Fin (n+1)) ℤ) (H:ℤ)
    (h:jordan (n+1)*S=S*scaledJordan (n+1) H) (i:Fin (n+1)) :
    S i i=H^i.val*S 0 0 := by
  induction i using Fin.induction with
  | zero => simp
  | succ i ih =>
    rw [intertwiner_diagonal_step S H h i, ih]
    simp [pow_succ,mul_assoc,mul_comm]
theorem intertwiner_zero_corner_nonzero {n:ℕ} (S:Matrix (Fin (n+1)) (Fin (n+1)) ℤ) (H:ℤ)
    (h:jordan (n+1)*S=S*scaledJordan (n+1) H) (hd:S.det≠0) : S 0 0≠0 := by
  intro hn
  apply hd
  apply Matrix.det_eq_zero_of_column_eq_zero 0
  intro i
  cases i using Fin.cases with
  | zero => exact hn
  | succ i => exact intertwiner_firstColumn S H h i
theorem nilpotent_lower {n:ℕ} (S:Matrix (Fin (n+1)) (Fin (n+1)) ℤ) (H:ℤ) (hH:1≤H)
    (h:jordan (n+1)*S=S*scaledJordan (n+1) H) (hd:S.det≠0) :
    H^n≤|S (Fin.last n) (Fin.last n)| := by
  rw [intertwiner_diagonal S H h,abs_mul,abs_of_nonneg (pow_nonneg (by omega : 0≤H) _)]
  have ha : 1≤|S 0 0| := by
    have hn:=intertwiner_zero_corner_nonzero S H h hd
    exact Int.add_one_le_iff.mpr (abs_pos.mpr hn)
  simpa using mul_le_mul_of_nonneg_left ha (pow_nonneg (by omega : 0≤H) n)
def diagonalWitness (n:ℕ) (H:ℤ) : Matrix (Fin n) (Fin n) ℤ := Matrix.diagonal (fun i=>H^i.val)
theorem diagonalWitness_det {n:ℕ} {H:ℤ} (hH:1≤H) : (diagonalWitness n H).det≠0 := by
  rw [diagonalWitness,Matrix.det_diagonal]
  exact Finset.prod_ne_zero_iff.mpr (fun i _=>pow_ne_zero _ (by omega))
theorem diagonalWitness_intertwines (n:ℕ) (H:ℤ) :
    jordan n * diagonalWitness n H=diagonalWitness n H * scaledJordan n H := by
  ext i j
  simp only [diagonalWitness,Matrix.mul_diagonal,Matrix.diagonal_mul,scaledJordan,Matrix.smul_apply,smul_eq_mul,jordan]
  split
  next h => rw [←h,pow_succ]; ring
  next h => simp
theorem diagonalWitness_height (n:ℕ) (H:ℤ) (hH:1≤H) :
    heightLE (diagonalWitness (n+1) H) (H^n) := by
  intro i j
  have hp : 0≤H^n:=pow_nonneg (by omega) _
  simp only [diagonalWitness,Matrix.diagonal_apply]
  split
  next h =>
    rw [abs_of_nonneg (pow_nonneg (by omega) _)]
    exact pow_le_pow_right₀ hH (by omega)
  next => simpa
end SP71

#print axioms SP71.jordan
#print axioms SP71.scaledJordan
#print axioms SP71.heightLE
#print axioms SP71.jordan_height
#print axioms SP71.scaledJordan_height
#print axioms SP71.jordan_mul_succ
#print axioms SP71.mul_scaledJordan_succ
#print axioms SP71.mul_scaledJordan_zero
#print axioms SP71.intertwiner_firstColumn
#print axioms SP71.intertwiner_diagonal_step
#print axioms SP71.intertwiner_diagonal
#print axioms SP71.intertwiner_zero_corner_nonzero
#print axioms SP71.nilpotent_lower
#print axioms SP71.diagonalWitness
#print axioms SP71.diagonalWitness_det
#print axioms SP71.diagonalWitness_intertwines
#print axioms SP71.diagonalWitness_height
