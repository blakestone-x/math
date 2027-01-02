import MatchingRecurrence

noncomputable section

namespace ConnectedTriple
open SimpleGraph
variable {V : Type*}

theorem matching_card_subsingleton [Subsingleton V] : Nat.card (MatchingGraphs V)=1 := by
  apply Nat.card_eq_one_iff_unique.mpr
  constructor
  · refine ⟨fun K L=>?_⟩
    apply Subtype.ext
    ext x y
    exact iff_of_false (fun h=>h.ne (Subsingleton.elim x y)) (fun h=>h.ne (Subsingleton.elim x y))
  · exact ⟨⟨⊥,by intro x _ y _ z _ h; exact h.elim⟩⟩

theorem matchingNumber_zero : matchingNumber 0=1 := matching_card_subsingleton

theorem matchingNumber_one : matchingNumber 1=1 := matching_card_subsingleton

end ConnectedTriple

#print axioms ConnectedTriple.matching_card_subsingleton
#print axioms ConnectedTriple.matchingNumber_zero
#print axioms ConnectedTriple.matchingNumber_one
