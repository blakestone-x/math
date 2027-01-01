import Exceptional
import TwoColor
import Mathlib.Algebra.Polynomial.Roots
import Mathlib.Algebra.Polynomial.BigOperators
import Mathlib.Algebra.Polynomial.Degree.Lemmas
namespace Domination
open scoped BigOperators Polynomial
open Polynomial
variable {α:Type*} [Fintype α] [DecidableEq α]

noncomputable def cyclePolynomial (G:SimpleGraph α):Polynomial ℚ:=
  ∑s:Selection α,(-X)^(selected s).card*(1-X)^U G s

theorem cyclePolynomial_eval (G:SimpleGraph α) (z:ℚ):
    (cyclePolynomial G).eval z=cycleNormalized G z:=by
  unfold cyclePolynomial cycleNormalized
  simp [eval_finset_sum]

omit [DecidableEq α] in
theorem selected_add_uncovered (G:SimpleGraph α) (s:Selection α):
    (selected s).card+U G s≤Fintype.card α:=by
  have H:=Finset.card_le_card (selected_subset_covered G s)
  have H2:=(covered G s).card_le_univ
  unfold U
  omega

theorem cyclePolynomial_degree (G:SimpleGraph α):
    (cyclePolynomial G).natDegree≤Fintype.card α:=by
  unfold cyclePolynomial
  apply natDegree_sum_le_of_forall_le
  intro s _
  have H1:((-X:Polynomial ℚ)^(selected s).card).natDegree≤(selected s).card:=by
    simpa only [natDegree_neg,natDegree_X,Nat.mul_one] using (natDegree_pow_le (p:=(-X:Polynomial ℚ)) (n:=(selected s).card))
  have H2:((1-X:Polynomial ℚ)^U G s).natDegree≤U G s:=by
    have H:(1-X:Polynomial ℚ).natDegree≤1:=by simpa using natDegree_sub_le (1:Polynomial ℚ) X
    simpa only [Nat.mul_one] using natDegree_pow_le_of_le (U G s) H
  exact (natDegree_mul_le_of_le H1 H2).trans (selected_add_uncovered G s)

theorem cycle_nodes_distinct : Function.Injective (fun k:ℕ=>(2/3:ℚ)^k):=
  (show StrictAnti (fun k:ℕ=>(2/3:ℚ)^k) from fun _ _ h=>pow_lt_pow_right_of_lt_one₀ (by norm_num) (by norm_num) h).injective

theorem cyclePolynomial_unique (G:SimpleGraph α) (p:Polynomial ℚ)
    (hp:p.natDegree≤Fintype.card α)
    (h:∀k:Fin (Fintype.card α+1),p.eval ((2/3:ℚ)^(k.val+1))=
        D (graft (κ:=Fin (k.val+1)) G cycle4 cycleRoot) (-1:ℚ) /
          ((3:ℚ)^(k.val+1))^Fintype.card α):
    p=cyclePolynomial G:=by
  apply eq_of_natDegree_lt_card_of_eval_eq p (cyclePolynomial G) (f:=fun k:Fin (Fintype.card α+1)=>(2/3:ℚ)^(k.val+1))
  · intro a b he
    apply Fin.ext
    exact Nat.succ.inj (cycle_nodes_distinct he)
  · intro k
    rw [h k,cycle_shift,Fintype.card_fin,cyclePolynomial_eval]
    have H:((3:ℚ)^(k.val+1))^Fintype.card α≠0:=by positivity
    field_simp
  · rw [Fintype.card_fin]
    exact Nat.lt_succ_of_le (max_le hp (cyclePolynomial_degree G))

theorem cyclePolynomial_eval_neg (G:SimpleGraph α) (z:ℚ):
    (cyclePolynomial G).eval (-z)=Q G z:=by
  rw [cyclePolynomial_eval,←two_color_transform]
  unfold cycleNormalized
  simp [sub_neg_eq_add]

end Domination
#print axioms Domination.cyclePolynomial_eval
#print axioms Domination.selected_add_uncovered
#print axioms Domination.cyclePolynomial_degree
#print axioms Domination.cycle_nodes_distinct
#print axioms Domination.cyclePolynomial_unique
#print axioms Domination.cyclePolynomial_eval_neg
