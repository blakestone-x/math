import RiisFiniteRootSmallN0Formal
import RiisFiniteRootSmallN1Formal
import RiisFiniteRootSmallN2Formal
import RiisFiniteRootSmallN3Formal
import RiisFiniteRootSmallN4Formal
import RiisFiniteRootSmallN5Formal
import RiisFiniteRootSmallN6Formal
import RiisFiniteRootSmallN7Formal
import RiisFiniteRootSmallN8Formal
import RiisFiniteRootSmallN9Formal
import RiisFiniteRootSmallN10Formal
import RiisFiniteRootSmallN11Formal
import RiisFiniteRootSmallN12Formal
import RiisFiniteRootSmallN13Formal
import RiisFiniteRootSmallN14Formal
import RiisFiniteRootSmallN15Formal
open RiisSmallHighCount RiisFiniteRootSmall
set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace RiisFiniteRootSmall
theorem check_small (n:Nat) (H:n<16):nCheck n=true:=by
  interval_cases n
  · exact c0
  · exact c1
  · exact c2
  · exact c3
  · exact c4
  · exact c5
  · exact c6
  · exact c7
  · exact c8
  · exact c9
  · exact c10
  · exact c11
  · exact c12
  · exact c13
  · exact c14
  · exact c15
open RiisUnequal RiisP16Normalization in
theorem no_triangle_small (a b c:Bits) (n:Nat) (H:n<16):¬(1/2<W p n n a b ∧ 1/2<W p n n b c ∧ 1/2<W p n n c a):=no_triangle_of_nCheck a b c n (check_small n H)
end RiisFiniteRootSmall
#print axioms RiisFiniteRootSmall.no_triangle_small
