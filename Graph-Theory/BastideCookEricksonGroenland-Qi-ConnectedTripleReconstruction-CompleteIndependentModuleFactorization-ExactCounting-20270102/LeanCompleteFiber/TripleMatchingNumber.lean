import TripleExactCount

noncomputable section

namespace ConnectedTriple
open SimpleGraph
variable {V W : Type*}

def matchingGraphEquiv (e : V ≃ W) : MatchingGraphs V ≃ MatchingGraphs W where
  toFun K := ⟨K.val.comap e.symm,by
    intro x _ y _ z _ h1 h2
    apply e.symm.injective
    exact K.property (e.symm x) (Set.mem_univ _) (e.symm y) (Set.mem_univ _)
      (e.symm z) (Set.mem_univ _) h1 h2⟩
  invFun K := ⟨K.val.comap e,by
    intro x _ y _ z _ h1 h2
    apply e.injective
    exact K.property (e x) (Set.mem_univ _) (e y) (Set.mem_univ _)
      (e z) (Set.mem_univ _) h1 h2⟩
  left_inv K := by
    apply Subtype.ext
    ext x y
    change K.val.Adj (e.symm (e x)) (e.symm (e y)) ↔ K.val.Adj x y
    simp
  right_inv K := by
    apply Subtype.ext
    ext x y
    change K.val.Adj (e (e.symm x)) (e (e.symm y)) ↔ K.val.Adj x y
    simp

def matchingNumber (n : ℕ) : ℕ := Nat.card (MatchingGraphs (Fin n))

theorem matchingGraphs_card [Finite V] :
    Nat.card (MatchingGraphs V) = matchingNumber (Nat.card V) := by
  classical
  letI := Fintype.ofFinite V
  rw [Nat.card_eq_fintype_card (α:=V)]
  exact Nat.card_congr (matchingGraphEquiv (Fintype.equivFin V))

end ConnectedTriple

#print axioms ConnectedTriple.matchingGraphEquiv
#print axioms ConnectedTriple.matchingNumber
#print axioms ConnectedTriple.matchingGraphs_card
