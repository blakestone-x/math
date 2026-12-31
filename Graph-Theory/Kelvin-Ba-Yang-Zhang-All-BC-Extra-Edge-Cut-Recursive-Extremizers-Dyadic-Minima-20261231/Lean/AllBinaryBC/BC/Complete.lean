import BC.Dyadic
namespace BC
noncomputable section
open Classical

/-- All minimizing orders are determined exactly by the ≤n explicit dyadic
ceiling candidates. The candidate evaluation operation-count and the parent
cube-specific automorphic initial segment theorem are not asserted here. -/
theorem source_candidate_orders (n m : ℕ) (hn : 0<n) (hm : 0<m) (hN : m≤2^(n-1)) :
    (candidates n m).card≤n ∧
    (∀ r, OptimalOrder n m r ↔ r∈candidates n m ∧
      ∀ s∈candidates n m, xi n r≤xi n s) ∧
    (∀ G : Graph n, ∀ F, MinimumCut G m F ↔ ∃ X : Finset (Vertex n),
      F=boundary G X ∧ Extremal G X ∧ X.card∈candidates n m ∧
      ∀ s∈candidates n m, xi n X.card≤xi n s) := by
  refine ⟨candidates_card n m,fun r => all_minimizing_candidates n m r hn hm hN,?_⟩
  intro G F
  simp only [minimum_cut_iff G m hm F,all_minimizing_candidates n m _ hn hm hN]

end
#print axioms BC.source_candidate_orders

end BC
