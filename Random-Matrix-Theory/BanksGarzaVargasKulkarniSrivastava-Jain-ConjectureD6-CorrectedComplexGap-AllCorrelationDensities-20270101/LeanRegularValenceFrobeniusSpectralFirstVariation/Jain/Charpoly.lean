import Jain.Valence
import Mathlib.LinearAlgebra.Matrix.Charpoly.Coeff
import Mathlib.Algebra.Polynomial.BigOperators
open scoped BigOperators Matrix
open Polynomial Matrix
namespace Jain
variable {K : Type*} [Field K]

def entryShift {n : ℕ} (M : Matrix (Fin n) (Fin n) K) (a b : Fin n) (z : K) :
    Matrix (Fin n) (Fin n) K :=
  fun i j => M i j+(if i=a ∧ j=b then z else 0)

noncomputable def cofactorPolynomial {n : ℕ} (M : Matrix (Fin n) (Fin n) K) (a b : Fin n) : K[X] :=
  (M.charmatrix.updateRow a (fun j => if j=b then -1 else 0)).det

theorem affine_charpoly {n : ℕ} (M : Matrix (Fin n) (Fin n) K) (a b : Fin n) (z : K) :
    (entryShift M a b z).charpoly = M.charpoly+C z*cofactorPolynomial M a b := by
  classical
  have hE : (entryShift M a b z).charmatrix =
      M.charmatrix.updateRow a (M.charmatrix a + C z • (fun j : Fin n => if j=b then (-1:K[X]) else 0)) := by
    apply Matrix.ext
    intro i j
    by_cases hi : i=a
    · subst i
      rw [Matrix.updateRow_self]
      simp only [Matrix.charmatrix_apply,entryShift,true_and]
      by_cases hj : j=b
      · simp [Matrix.charmatrix_apply,hj,Pi.add_apply,Pi.smul_apply,smul_eq_mul]; ring
      · simp [Matrix.charmatrix_apply,hj,Pi.add_apply,Pi.smul_apply,smul_eq_mul]
    · rw [Matrix.updateRow_ne hi]
      simp [Matrix.charmatrix_apply,entryShift,hi]
  rw [Matrix.charpoly,hE,Matrix.det_updateRow_add,Matrix.det_updateRow_smul,Matrix.updateRow_eq_self]
  rfl

theorem charmatrix_degree_le {n : ℕ} (M : Matrix (Fin n) (Fin n) K) (i j : Fin n) :
    (M.charmatrix i j).natDegree ≤ 1 := by
  rw [Matrix.charmatrix_apply]
  apply (natDegree_sub_le _ _).trans
  apply max_le
  · by_cases h : i=j <;> simp [h]
  · simp

theorem cofactor_degree {n : ℕ} (M : Matrix (Fin n) (Fin n) K) (a b : Fin n) :
    (cofactorPolynomial M a b).natDegree ≤ n-1 := by
  classical
  unfold cofactorPolynomial
  rw [Matrix.det_apply]
  apply natDegree_sum_le_of_forall_le
  intro σ _
  apply (natDegree_smul_le _ _).trans
  apply (natDegree_prod_le _ _).trans
  have H : ∀ i : Fin n, ((M.charmatrix.updateRow a (fun j => if j=b then -1 else 0)) (σ i) i).natDegree
       ≤  if σ i=a then 0 else 1 := by
    intro i
    by_cases h : σ i=a
    · rw [if_pos h,h,Matrix.updateRow_self]; split <;> simp
    · rw [if_neg h,Matrix.updateRow_ne h]
      exact charmatrix_degree_le M _ _
  calc
    _  ≤  ∑ i : Fin n, if σ i=a then 0 else 1 := Finset.sum_le_sum fun i _ => H i
    _ = n-1 := by
      have E : (∑ i : Fin n, if σ i=a then 0 else 1) = ∑ i : Fin n, if i=σ.symm a then 0 else 1 := by
        apply Finset.sum_congr rfl
        intro i _
        have he : σ i=a ↔ i=σ.symm a := by
          constructor
          · intro h; simpa using congrArg σ.symm h
          · intro h; simpa using congrArg σ h
        simp [he]
      rw [E]
      calc
        _ = ∑ i : Fin n, (1-(if i=σ.symm a then 1 else 0)) := by
          apply Finset.sum_congr rfl
          intro i _
          split <;> simp
        _ = n-1 := by
          rw [Finset.sum_tsub_distrib _ (by intro i _; split <;> simp)]
          simp

variable [CharZero K]
theorem one_entry_regular_valence {n : ℕ} (M : Matrix (Fin n) (Fin n) K) (a b : Fin n) (w : K) :
    (regularPair M.charpoly (cofactorPolynomial M a b) w).Finite ∧
      (regularPair M.charpoly (cofactorPolynomial M a b) w).ncard ≤ 2*n-2 := by
  have hn : 1 ≤ n := by have := a.isLt; omega
  exact regular_valence n hn (by simp) (Or.inr (cofactor_degree M a b)) w

end Jain

#print axioms Jain.affine_charpoly
#print axioms Jain.charmatrix_degree_le
#print axioms Jain.cofactor_degree
#print axioms Jain.one_entry_regular_valence
