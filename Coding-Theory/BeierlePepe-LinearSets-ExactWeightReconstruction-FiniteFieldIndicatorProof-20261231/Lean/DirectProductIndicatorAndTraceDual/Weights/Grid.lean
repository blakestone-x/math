import Weights.Reconstruct
import Mathlib.Algebra.MvPolynomial.Equiv
open scoped BigOperators Polynomial
namespace Weights
noncomputable section
universe u
variable (K : Type u) [Field K] [Fintype K] [DecidableEq K]

theorem grid_unique_zero (n : ℕ) (p : MvPolynomial (Fin n) K)
    (hp : p.totalDegree<Fintype.card K)
    (he : ∀ v : Fin n→K,MvPolynomial.eval v p=0) : p=0 := by
  induction n with
  | zero =>
    obtain ⟨a,rfl⟩ := (MvPolynomial.isEmptyRingEquiv K (Fin 0)).symm.surjective p
    have h := he (fun i=>Fin.elim0 i)
    simp at h
    rw [h]
    simp
  | succ n ih =>
    let f := MvPolynomial.finSuccEquiv K n p
    have hmap (w : Fin n→K) : Polynomial.map (MvPolynomial.eval w) f=0 := by
      apply Polynomial.eq_zero_of_natDegree_lt_card_of_eval_eq_zero _ Function.injective_id
      · intro y
        change Polynomial.eval y (Polynomial.map (MvPolynomial.eval w) (MvPolynomial.finSuccEquiv K n p))=0
        rw [←MvPolynomial.eval_eq_eval_mv_eval' w y p]
        exact he _
      · exact (Polynomial.natDegree_map_le.trans_eq (MvPolynomial.natDegree_finSuccEquiv p)).trans_lt
          ((MvPolynomial.degreeOf_le_totalDegree p 0).trans_lt hp)
    apply (MvPolynomial.finSuccEquiv K n).injective
    change f=_
    rw [map_zero]
    apply Polynomial.ext
    intro i
    rw [Polynomial.coeff_zero]
    by_cases hi : f.coeff i=0
    · exact hi
    · apply ih
      · exact (Nat.le_add_right _ _).trans (MvPolynomial.totalDegree_coeff_finSuccEquiv_add_le p i hi) |>.trans_lt hp
      · intro w
        have h := congrArg (fun g : K[X]=>g.coeff i) (hmap w)
        simpa [Polynomial.coeff_map] using h

theorem grid_unique (n : ℕ) (p q : MvPolynomial (Fin n) K)
    (hp : p.totalDegree<Fintype.card K) (hq : q.totalDegree<Fintype.card K)
    (he : ∀ v : Fin n→K,MvPolynomial.eval v p=MvPolynomial.eval v q) : p=q := by
  apply sub_eq_zero.mp
  apply grid_unique_zero K n (p-q)
  · exact (MvPolynomial.totalDegree_sub _ _).trans_lt (max_lt hp hq)
  · intro v
    rw [map_sub,he,sub_self]

end
end Weights

#print axioms Weights.grid_unique_zero
#print axioms Weights.grid_unique
