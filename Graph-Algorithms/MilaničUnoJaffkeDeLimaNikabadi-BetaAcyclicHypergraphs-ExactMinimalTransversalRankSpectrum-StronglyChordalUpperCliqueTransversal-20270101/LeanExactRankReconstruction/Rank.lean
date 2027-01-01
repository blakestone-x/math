import Lift
import Mathlib.Algebra.Polynomial.BigOperators
open scoped BigOperators
namespace TransversalRanks
variable {V : Type*} [Fintype V] [DecidableEq V]
variable (r : V→ℕ)
theorem twin_count (H : Finset (Finset V)) :
    (minFamily (twinHyper r H)).card = ∑ T∈minFamily H,∏ v∈T,r v := by
  classical
  have hc := Fintype.card_congr (twinEquiv r H)
  rw [Fintype.card_subtype,Fintype.card_sigma] at hc
  have h' (T : {T : Finset V // Minimal H T}) : Fintype.card (∀ v:T.val,Fin (r v.val))=∏ v∈T.val,r v := by
    rw [Fintype.card_pi]
    simp only [Fintype.card_fin]
    exact Finset.prod_coe_sort T.val r
  simp_rw [h'] at hc
  rw [← Finset.sum_subtype (minFamily H) (fun T=>(mem_minFamily H T)) (fun T=>∏v∈T,r v)] at hc
  simpa [minFamily] using hc
noncomputable def rankPoly (H : Finset (Finset V)) : Polynomial ℕ :=
  ∑T∈minFamily H,Polynomial.X^T.card
theorem rankPoly_eval (H : Finset (Finset V)) (k : ℕ) :
    (rankPoly H).eval k = (minFamily (twinHyper (fun _=>k) H)).card := by
  rw [twin_count]
  rw [rankPoly,Polynomial.eval_finset_sum]
  simp
omit [DecidableEq V] in
theorem rankPoly_degree (H : Finset (Finset V)) :
    (rankPoly H).natDegree≤Fintype.card V := by
  unfold rankPoly
  apply Polynomial.natDegree_sum_le_of_forall_le
  intro T _
  exact (Polynomial.natDegree_X_pow_le _).trans (Finset.card_le_univ T)
omit [DecidableEq V] in
theorem rankPoly_coeff (H : Finset (Finset V)) (k : ℕ) :
    (rankPoly H).coeff k=((minFamily H).filter (fun T=>T.card=k)).card := by
  classical
  rw [rankPoly,Polynomial.finset_sum_coeff,Finset.card_filter]
  simp only [Polynomial.coeff_X_pow,eq_comm]
end TransversalRanks
#print axioms TransversalRanks.twin_count
#print axioms TransversalRanks.rankPoly
#print axioms TransversalRanks.rankPoly_eval
#print axioms TransversalRanks.rankPoly_degree
#print axioms TransversalRanks.rankPoly_coeff
