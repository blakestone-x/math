import TriplePathCard

noncomputable section

namespace ConnectedTriple
open SimpleGraph
variable {V : Type*} (G : SimpleGraph V)

noncomputable def blockCount (S : Block G) : ℕ := by
  classical
  exact if PathFourOn G S.val then 2 else Nat.card (MatchingGraphs S.val)

theorem blockCount_correct (S : Block G) :
    Nat.card (LocalChoice G S) = blockCount G S := by
  classical
  unfold blockCount
  by_cases hp : PathFourOn G S.val
  · rw [if_pos hp]
    exact path_choice_card G S hp
  · rw [if_neg hp]
    rcases S.property.1.2.2 with hm|ha|h
    · exact matching_choice_card G S hm
    · exact anti_choice_card G S ha
    · exact (hp h).elim

theorem complete_exact_fiber_count [Finite V] [Fintype (Block G)] :
    Nat.card (Fiber G) = ∏ S : Block G, blockCount G S := by
  rw [fiber_card]
  exact Finset.prod_congr rfl (fun S _=>blockCount_correct G S)

end ConnectedTriple

#print axioms ConnectedTriple.blockCount
#print axioms ConnectedTriple.blockCount_correct
#print axioms ConnectedTriple.complete_exact_fiber_count
