import RiisRootStdActualWindow0
import RiisRootStdActualWindow1
import RiisRootStdActualWindow2
import RiisRootStdActualWindow3
import RiisRootStdActualWindow4
import RiisRootStdActualWindow5
import RiisRootStdActualWindow6
import RiisRootStdActualWindow7
import RiisRootStdActualWindow8
import RiisRootStdActualWindow9
import RiisRootStdActualWindow10
import RiisRootStdActualWindow11
namespace RiisRootStdActualWindow
theorem windowCheck_le11 (j:Nat) (hj:j≤11):RiisRootWindowActual.windowCheck j=true:=by
  have H : j=0 ∨ j=1 ∨ j=2 ∨ j=3 ∨ j=4 ∨ j=5 ∨ j=6 ∨ j=7 ∨ j=8 ∨ j=9 ∨ j=10 ∨ j=11 := by omega
  rcases H with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact windowCheck0
  · exact windowCheck1
  · exact windowCheck2
  · exact windowCheck3
  · exact windowCheck4
  · exact windowCheck5
  · exact windowCheck6
  · exact windowCheck7
  · exact windowCheck8
  · exact windowCheck9
  · exact windowCheck10
  · exact windowCheck11
end RiisRootStdActualWindow
#print axioms RiisRootStdActualWindow.windowCheck_le11
