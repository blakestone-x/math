import RiisCombined49ActualSlabBridgeFormal
import RiisCombined49Slab0_5Certificate
import RiisCombined49Slab6_11Certificate
namespace RiisCombined49Actual
/-- The actual stronger combined family, every low window 0 through 11,
    not the older original root-only window assertions. -/
def combinedWindows0to11 (j:Nat) (hj:j≤11) : CombinedWindow j := by
  by_cases h:j≤5
  · exact combinedWindowOfSlab 0 5 j RiisCombined49SlabData0_5.certificate (Nat.zero_le _) h
  · exact combinedWindowOfSlab 6 11 j RiisCombined49SlabData6_11.certificate (by omega) hj
end RiisCombined49Actual
#print axioms RiisCombined49Actual.combinedWindows0to11
