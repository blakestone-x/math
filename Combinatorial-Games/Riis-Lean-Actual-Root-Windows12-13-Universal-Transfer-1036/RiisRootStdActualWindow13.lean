import RiisRootStdBridgeCSplitFormal
import RiisRootStdWindowCheck13
namespace RiisRootStdActualWindow
open RiisRootStdWindowData13 RiisRootStdSweepFast
/-- This source is a complete actual root-window certificate only when both
    the universal mirror bridge and all numerical prefix checks compile. -/
theorem windowCheck13 : RiisRootWindowActual.windowCheck 13=true :=
  RiisRootStdBridge.actual_window_of_std_tagged 13 data tags rows coversData tags_cover rows_decode rows_ordered rows_cap pairSweep13
#print axioms windowCheck13
end RiisRootStdActualWindow
