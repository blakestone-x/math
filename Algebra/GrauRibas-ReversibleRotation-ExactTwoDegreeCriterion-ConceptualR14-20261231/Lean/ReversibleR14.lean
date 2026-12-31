import LowDegrees
import TopRotation
import FreePresentation
noncomputable section
namespace GrauR14

/-- Verified graded criterion data for this exact fourteen-dimensional ring. -/
def criterionData : GradedReversibility.Data (R:=R14) 4 where
  piece := piece
  decompose := decompose_ring
  homogeneous := homogeneous_ring
  vanish := vanish_ring
  low_nonzero := low_nonzero_ring
  top_zero_rotate := top_zero_rotate_ring

/-- The coordinate ring is reversible by the general leading-degree theorem,
not by enumerating its zero-product pairs. -/
theorem R14_reversible (x y:R14) (h:x*y=0) : y*x=0 :=
  GradedReversibility.reversible_of_nondecomposable_penultimate criterionData x y h
#print axioms R14_reversible

/-- The actual quotient of the free monoid algebra by the source two-sided relation ideal. -/
theorem sourceR14_reversible (x y:SourceR14) (h:x*y=0) : y*x=0 := by
  apply sourceRingEquiv.injective
  rw [map_mul,map_zero]
  apply R14_reversible
  rw [←map_mul,h,map_zero]
#print axioms sourceR14_reversible

/-- Actual source free associative algebra quotient, transported by the verified word
mapping and exact two-sided relation ideal kernel theorem. -/
theorem freeSourceR14_reversible (x y:FreeSourceR14) (h:x*y=0) : y*x=0 := by
  apply freeSourceRingEquiv.injective
  rw [map_mul,map_zero]
  apply R14_reversible
  rw [←map_mul,h,map_zero]
#print axioms freeSourceR14_reversible

instance : Fintype R14 := Fintype.ofEquiv Vec equivVec.symm
lemma R14_card : Fintype.card R14=2^14 := by
  rw [Fintype.card_congr equivVec,Fintype.card_fun,ZMod.card,Fintype.card_fin]
#print axioms R14_card

lemma sourceR14_card : Nat.card SourceR14=2^14 := by
  rw [Nat.card_congr sourceRingEquiv.toEquiv,Nat.card_eq_fintype_card,R14_card]
lemma freeSourceR14_card : Nat.card FreeSourceR14=2^14 := by
  rw [Nat.card_congr freeSourceRingEquiv.toEquiv,Nat.card_eq_fintype_card,R14_card]
#print axioms freeSourceR14_card
end GrauR14
