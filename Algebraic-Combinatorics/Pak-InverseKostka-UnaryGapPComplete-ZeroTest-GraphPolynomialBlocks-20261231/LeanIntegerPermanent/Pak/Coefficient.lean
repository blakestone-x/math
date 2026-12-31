import Pak.Layout
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Algebra.MvPolynomial.Basic

namespace Pak
open MvPolynomial
abbrev H := MvPolynomial ℤ ℤ
noncomputable def counts {I : Type*} [Fintype I] (f : I → ℤ) : ℤ →₀ ℕ :=
  ∑ i, Finsupp.single (f i) 1

theorem count_positive {I : Type*} [Fintype I] (f : I → ℤ) (i : I) :
    0 < counts f (f i) := by
  classical
  unfold counts
  rw [Finsupp.coe_finset_sum, Finset.sum_apply]
  apply Finset.sum_pos' (fun _ _ => Nat.zero_le _)
  exact ⟨i, Finset.mem_univ _, by simp⟩

theorem count_zero {I : Type*} [Fintype I] (f : I → ℤ) (x : ℤ)
    (h : ∀ i, f i ≠ x) : counts f x = 0 := by
  classical
  simp [counts, h]

theorem prod_X_eq {I : Type*} [DecidableEq I] (s : Finset I) (f : I → ℤ) :
    (∏ i ∈ s, (X (f i) : H)) = monomial (∑ i ∈ s, Finsupp.single (f i) 1) 1 := by
  induction s using Finset.induction_on with
  | empty => simp
  | insert i s hi ih =>
    rw [Finset.prod_insert hi, Finset.sum_insert hi, ih, X, monomial_mul, one_mul]

theorem coeff_product {I : Type*} [Fintype I] (f : I → ℤ) (a : ℤ →₀ ℕ) :
    coeff a (∏ i, (X (f i) : H)) = if counts f = a then 1 else 0 := by
  classical
  rw [prod_X_eq, coeff_monomial]
  rfl

noncomputable def masked {I : Type*} (f : I → I → ℤ) (ok : I → I → Prop)
    [DecidableRel ok] : Matrix I I H := fun i j => if ok i j then X (f i j) else 0

theorem det_coeff_mask {I : Type*} [Fintype I] [DecidableEq I]
    (f : I → I → ℤ) (a : ℤ →₀ ℕ) (ok : I → I → Prop) [DecidableRel ok]
    (force : ∀ σ : Equiv.Perm I, counts (fun i => f (σ i) i) = a → ∀ i, ok (σ i) i) :
    coeff a (Matrix.det (fun i j => X (f i j) : Matrix I I H)) =
      coeff a (Matrix.det (masked f ok)) := by
  classical
  simp only [Matrix.det_apply', coeff_sum]
  apply Finset.sum_congr rfl
  intro σ _
  rw [← map_intCast (MvPolynomial.C : ℤ →+* H), coeff_C_mul, coeff_C_mul]
  congr 1
  change coeff a (∏ i, (X (f (σ i) i) : H)) =
    coeff a (∏ i, if ok (σ i) i then (X (f (σ i) i) : H) else 0)
  rw [Finset.prod_ite_zero]
  by_cases h : ∀ i, ok (σ i) i
  · simp [h]
  · have hn : counts (fun i => f (σ i) i) ≠ a := fun he => h (force σ he)
    simp [h, coeff_product, hn]
end Pak

#print axioms Pak.H
#print axioms Pak.counts
#print axioms Pak.count_positive
#print axioms Pak.count_zero
#print axioms Pak.prod_X_eq
#print axioms Pak.coeff_product
#print axioms Pak.masked
#print axioms Pak.det_coeff_mask
