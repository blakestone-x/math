import Mathlib.Algebra.Group.ForwardDiff
import Mathlib.Algebra.Polynomial.BigOperators
import Mathlib.Data.Nat.Factorial.BigOperators
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

namespace TreeCancellation
open Finset Polynomial
open scoped BigOperators fwdDiff
noncomputable section

def fallingPoly (R : Type*) [CommRing R] (h : ℕ) : R[X] :=
    ∏i∈range h, (X-C (i:R))

def touchedPoly (R : Type*) [CommRing R] (M h0 h1 : ℕ) : R[X] :=
    (∏i∈range h0,(C (M:R)-X-C (i:R))) * fallingPoly R h1

theorem cast_descFactorial_all (R : Type*) [CommRing R] (n h : ℕ) :
    (∏i∈range h, ((n:R)-(i:R)))=(n.descFactorial h:R) := by
  by_cases hle:h≤n
  · rw [Nat.descFactorial_eq_prod_range,Nat.cast_prod]
    apply Finset.prod_congr rfl
    intro i hi
    rw [Nat.cast_sub (by have h':=mem_range.mp hi; omega)]
  · rw [Nat.descFactorial_of_lt (by omega),Nat.cast_zero]
    apply Finset.prod_eq_zero (mem_range.mpr (by omega : n<h))
    ring

theorem touched_eval (R : Type*) [CommRing R] (M h0 h1 s : ℕ) (hs:s≤M) :
    (touchedPoly R M h0 h1).eval (s:R) = (((M-s).descFactorial h0:R))*((s.descFactorial h1:R)) := by
  unfold touchedPoly fallingPoly
  simp only [eval_mul,eval_prod,eval_sub,eval_C,eval_X]
  rw [←Nat.cast_sub hs,cast_descFactorial_all,cast_descFactorial_all]

theorem falling_degree (R : Type*) [CommRing R] (h : ℕ) :
    (fallingPoly R h).natDegree≤h := by
  unfold fallingPoly
  calc
    _ ≤ ∑i∈range h, (X-C (i:R)).natDegree := Polynomial.natDegree_prod_le _ _
    _ ≤ ∑i∈range h,(1:ℕ) := by
      apply Finset.sum_le_sum
      intro i hi
      have hX : (X:R[X]).natDegree≤1 := Polynomial.natDegree_X_le
      have hC : (C (i:R)).natDegree≤1 := by rw [Polynomial.natDegree_C]; decide
      exact Polynomial.natDegree_sub_le_of_le hX hC
    _ = _ := by simp

theorem touched_degree (R : Type*) [CommRing R] (M h0 h1 : ℕ) :
    (touchedPoly R M h0 h1).natDegree≤h0+h1 := by
  have hp : (∏i∈range h0,(C (M:R)-X-C (i:R))).natDegree≤h0 := by
    calc
      _ ≤ ∑i∈range h0,(C (M:R)-X-C (i:R)).natDegree := Polynomial.natDegree_prod_le _ _
      _ ≤ ∑i∈range h0,(1:ℕ) := by
        apply Finset.sum_le_sum
        intro i hi
        have hX : (X:R[X]).natDegree≤1 := Polynomial.natDegree_X_le
        have hM : (C (M:R)).natDegree≤1 := by rw [Polynomial.natDegree_C]; decide
        have hi' : (C (i:R)).natDegree≤1 := by rw [Polynomial.natDegree_C]; decide
        exact Polynomial.natDegree_sub_le_of_le (Polynomial.natDegree_sub_le_of_le hM hX) hi'
      _ = _ := by simp
  exact Polynomial.natDegree_mul_le_of_le hp (falling_degree R h1)

theorem alternating_polynomial {R : Type*} [CommRing R] (P : R[X]) (M : ℕ) (h:P.natDegree<M) :
    (∑s∈range (M+1), ((-1:ℤ)^(M-s)*M.choose s) • P.eval (s:R))=0 := by
  have hh := congrFun (Polynomial.fwdDiff_iter_eq_zero_of_degree_lt h) (0:R)
  rw [fwdDiff_iter_eq_sum_shift (1:R)] at hh
  simpa using hh

theorem touched_cancellation (R : Type*) [CommRing R] (M h0 h1 : ℕ) (h:h0+h1<M) :
    (∑s∈range (M+1), ((-1:ℤ)^(M-s)*M.choose s) •
      (((M-s).descFactorial h0:R)*((s.descFactorial h1:R))))=0 := by
  rw [←alternating_polynomial (touchedPoly R M h0 h1) M ((touched_degree R M h0 h1).trans_lt h)]
  apply Finset.sum_congr rfl
  intro s hs
  rw [touched_eval R M h0 h1 s (by have hh:=mem_range.mp hs; omega)]

#print axioms cast_descFactorial_all
#print axioms touched_eval
#print axioms falling_degree
#print axioms touched_degree
#print axioms alternating_polynomial
#print axioms touched_cancellation

end
end TreeCancellation
