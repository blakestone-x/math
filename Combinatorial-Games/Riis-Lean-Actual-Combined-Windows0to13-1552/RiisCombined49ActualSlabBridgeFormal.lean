import RiisCombined49ActualGeometryFormal
import RiisCombined49SlabFormal
namespace RiisCombined49Actual
open RiisCombined49Std
/-- Transfer the complete exact Std slab certificate to the precise typed
    CombinedWindow required by the original-word reduction. -/
def combinedWindowOfSlab (lo hi j:Nat) (K:SlabCertificate lo hi)
    (hlo:lo≤j) (hhi:j≤hi) : CombinedWindow j :=
  ⟨K.rows, slab_row_coverage lo hi j K hlo hhi, K.ordered,
   slab_window_checked lo hi j K hlo hhi⟩
end RiisCombined49Actual
#print axioms RiisCombined49Actual.combinedWindowOfSlab
