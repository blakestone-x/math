import RiisRootStdBridgeCSplitFormal
import RiisRootStdWindowCheck12
namespace RiisRootStdActualWindow
open RiisRootStdWindowData12 RiisRootStdSweepFast
/-- This source is a complete actual root-window certificate only when both
    the universal mirror bridge and all numerical prefix checks compile. -/
theorem windowCheck12 : RiisRootWindowActual.windowCheck 12=true :=
  RiisRootStdBridge.actual_window_of_std_tagged 12 data tags rows coversData tags_cover rows_decode rows_ordered rows_cap pairSweep12
#print axioms windowCheck12
end RiisRootStdActualWindow
