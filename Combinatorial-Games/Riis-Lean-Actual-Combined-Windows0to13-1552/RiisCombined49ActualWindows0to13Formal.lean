import RiisCombined49ActualWindows0to11Formal
import RiisCombined49Slab12_13Certificate
namespace RiisCombined49Actual
def combinedWindows0to13 (j:Nat) (hj:j≤13) : CombinedWindow j := by
  by_cases h:j≤11
  · exact combinedWindows0to11 j h
  · exact combinedWindowOfSlab 12 13 j RiisCombined49SlabData12_13.certificate (by omega) hj
end RiisCombined49Actual
#print axioms RiisCombined49Actual.combinedWindows0to13
