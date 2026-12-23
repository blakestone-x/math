import RiisThreeMiddleFormal
import RiisThreeFiniteGroup0
import RiisThreeFiniteGroup1
open RiisUnequal RiisProfile RiisP16Normalization RiisThreeFinite
namespace RiisThreeFullActual
set_option maxHeartbeats 4000000
theorem three_no_triangle_all (a b c : Bits) (n : Nat)
    (HA : ones a n=3) (HB : ones b n=3) (HC : ones c n=3) :
    ¬ (1/2 < W p n n a b ∧ 1/2 < W p n n b c ∧ 1/2 < W p n n c a) := by
  by_cases h80 : 80≤n
  · by_cases h192 : 192≤n
    · exact RiisThreeOneTail192.three_one_large_no_triangle a b c n h192 HA HB HC
    · exact middle_no_triangle a b c n h80 (by omega) HA HB HC
  · have h3 : 3≤n := by have := ones_le a n;omega
    interval_cases n
    · exact noTriangle3 a b c HA HB HC
    · exact noTriangle4 a b c HA HB HC
    · exact noTriangle5 a b c HA HB HC
    · exact noTriangle6 a b c HA HB HC
    · exact noTriangle7 a b c HA HB HC
    · exact noTriangle8 a b c HA HB HC
    · exact noTriangle9 a b c HA HB HC
    · exact noTriangle10 a b c HA HB HC
    · exact noTriangle11 a b c HA HB HC
    · exact noTriangle12 a b c HA HB HC
    · exact noTriangle13 a b c HA HB HC
    · exact noTriangle14 a b c HA HB HC
    · exact noTriangle15 a b c HA HB HC
    · exact noTriangle16 a b c HA HB HC
    · exact noTriangle17 a b c HA HB HC
    · exact noTriangle18 a b c HA HB HC
    · exact noTriangle19 a b c HA HB HC
    · exact noTriangle20 a b c HA HB HC
    · exact noTriangle21 a b c HA HB HC
    · exact noTriangle22 a b c HA HB HC
    · exact noTriangle23 a b c HA HB HC
    · exact noTriangle24 a b c HA HB HC
    · exact noTriangle25 a b c HA HB HC
    · exact noTriangle26 a b c HA HB HC
    · exact noTriangle27 a b c HA HB HC
    · exact noTriangle28 a b c HA HB HC
    · exact noTriangle29 a b c HA HB HC
    · exact noTriangle30 a b c HA HB HC
    · exact noTriangle31 a b c HA HB HC
    · exact noTriangle32 a b c HA HB HC
    · exact noTriangle33 a b c HA HB HC
    · exact noTriangle34 a b c HA HB HC
    · exact noTriangle35 a b c HA HB HC
    · exact noTriangle36 a b c HA HB HC
    · exact noTriangle37 a b c HA HB HC
    · exact noTriangle38 a b c HA HB HC
    · exact noTriangle39 a b c HA HB HC
    · exact noTriangle40 a b c HA HB HC
    · exact noTriangle41 a b c HA HB HC
    · exact noTriangle42 a b c HA HB HC
    · exact noTriangle43 a b c HA HB HC
    · exact noTriangle44 a b c HA HB HC
    · exact noTriangle45 a b c HA HB HC
    · exact noTriangle46 a b c HA HB HC
    · exact noTriangle47 a b c HA HB HC
    · exact noTriangle48 a b c HA HB HC
    · exact noTriangle49 a b c HA HB HC
    · exact noTriangle50 a b c HA HB HC
    · exact noTriangle51 a b c HA HB HC
    · exact noTriangle52 a b c HA HB HC
    · exact noTriangle53 a b c HA HB HC
    · exact noTriangle54 a b c HA HB HC
    · exact noTriangle55 a b c HA HB HC
    · exact noTriangle56 a b c HA HB HC
    · exact noTriangle57 a b c HA HB HC
    · exact noTriangle58 a b c HA HB HC
    · exact noTriangle59 a b c HA HB HC
    · exact noTriangle60 a b c HA HB HC
    · exact noTriangle61 a b c HA HB HC
    · exact noTriangle62 a b c HA HB HC
    · exact noTriangle63 a b c HA HB HC
    · exact noTriangle64 a b c HA HB HC
    · exact noTriangle65 a b c HA HB HC
    · exact noTriangle66 a b c HA HB HC
    · exact noTriangle67 a b c HA HB HC
    · exact noTriangle68 a b c HA HB HC
    · exact noTriangle69 a b c HA HB HC
    · exact noTriangle70 a b c HA HB HC
    · exact noTriangle71 a b c HA HB HC
    · exact noTriangle72 a b c HA HB HC
    · exact noTriangle73 a b c HA HB HC
    · exact noTriangle74 a b c HA HB HC
    · exact noTriangle75 a b c HA HB HC
    · exact noTriangle76 a b c HA HB HC
    · exact noTriangle77 a b c HA HB HC
    · exact noTriangle78 a b c HA HB HC
    · exact noTriangle79 a b c HA HB HC

end RiisThreeFullActual
#print axioms RiisThreeFullActual.three_no_triangle_all

