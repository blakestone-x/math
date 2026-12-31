import ReversibleR14
import LiteralPresentation
noncomputable section
namespace GrauR14
abbrev LiteralR14 := (TwoSidedIdeal.span literalRelations).ringCon.Quotient

/-- Remark 10.5 itself: the quotient by the three literal cubic relations, the literal
quartic word-class relations, and all words of length at least 5 is reversible.
The proof transports the general graded leading-term theorem, not a zero-product search. -/
theorem literalR14_reversible : ∀ x y:LiteralR14,x*y=0→y*x=0 := by
  change ∀ x y:(TwoSidedIdeal.span literalRelations).ringCon.Quotient,x*y=0→y*x=0
  rw [←freeSourceI_literal]
  exact freeSourceR14_reversible
#print axioms literalR14_reversible

theorem literalR14_card : Nat.card LiteralR14=2^14 := by
  change Nat.card (TwoSidedIdeal.span literalRelations).ringCon.Quotient=2^14
  rw [←freeSourceI_literal]
  exact freeSourceR14_card
#print axioms literalR14_card
end GrauR14
