import TripleMatchingNumber

noncomputable section

namespace ConnectedTriple
open SimpleGraph
variable {V : Type*} (G : SimpleGraph V)

theorem complete_matching_number_formula [Finite V] [Fintype (Block G)] :
    Nat.card (Fiber G) =
      (by classical exact ∏ S : Block G, (if PathFourOn G S.val then 2 else matchingNumber (Nat.card S.val))) := by
  classical
  rw [complete_exact_fiber_count]
  apply Finset.prod_congr rfl
  intro S _
  unfold blockCount
  rw [matchingGraphs_card]

end ConnectedTriple

#print axioms ConnectedTriple.complete_matching_number_formula
