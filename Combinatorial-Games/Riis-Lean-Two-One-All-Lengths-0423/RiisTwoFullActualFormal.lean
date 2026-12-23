import RiisTwoFiniteEarlyFormal
import RiisTwoNewTailFormal
import RiisTwoHybrid14
import RiisTwoHybrid15
import RiisTwoHybrid16
import RiisTwoHybrid17
import RiisTwoHybrid18
import RiisTwoHybrid19
import RiisTwoHybrid20
import RiisTwoHybrid21
import RiisTwoHybrid22
import RiisTwoHybrid23
import RiisTwoHybrid24
import RiisTwoHybrid25
import RiisTwoHybrid26
import RiisTwoHybrid27
import RiisTwoHybrid84
import RiisTwoHybrid85
import RiisTwoAbelGroup0
import RiisTwoAbelGroup1
import RiisTwoAbelGroup2
import RiisTwoAbelGroup3
import RiisTwoAbelGroup4
import RiisTwoAbelGroup5
import RiisTwoAbelGroup6
import RiisTwoAbelGroup7
open RiisUnequal RiisProfile RiisP16Normalization
namespace RiisTwoFullActual
set_option maxHeartbeats 4000000

theorem two_no_triangle_all (a b c : Bits) (n : Nat) (HA : ones a n=2) (HB : ones b n=2) (HC : ones c n=2) :
    ¬(1/2 < W p n n a b ∧ 1/2 < W p n n b c ∧ 1/2 < W p n n c a) := by
  by_cases h86:86≤n
  · exact RiisTwoNewTail.two_tail_86_actual a b c n h86 HA HB HC
  · by_cases h13:n≤13
    · exact RiisTwoFiniteEarly.early_two_actual a b c n h13 HA HB HC
    · interval_cases n
      · exact RiisTwoFiniteHybrid.noTriangle14 a b c HA HB HC
      · exact RiisTwoFiniteHybrid.noTriangle15 a b c HA HB HC
      · exact RiisTwoFiniteHybrid.noTriangle16 a b c HA HB HC
      · exact RiisTwoFiniteHybrid.noTriangle17 a b c HA HB HC
      · exact RiisTwoFiniteHybrid.noTriangle18 a b c HA HB HC
      · exact RiisTwoFiniteHybrid.noTriangle19 a b c HA HB HC
      · exact RiisTwoFiniteHybrid.noTriangle20 a b c HA HB HC
      · exact RiisTwoFiniteHybrid.noTriangle21 a b c HA HB HC
      · exact RiisTwoFiniteHybrid.noTriangle22 a b c HA HB HC
      · exact RiisTwoFiniteHybrid.noTriangle23 a b c HA HB HC
      · exact RiisTwoFiniteHybrid.noTriangle24 a b c HA HB HC
      · exact RiisTwoFiniteHybrid.noTriangle25 a b c HA HB HC
      · exact RiisTwoFiniteHybrid.noTriangle26 a b c HA HB HC
      · exact RiisTwoFiniteHybrid.noTriangle27 a b c HA HB HC
      · exact RiisTwoFiniteAbel.noTriangle28 a b c HA HB HC
      · exact RiisTwoFiniteAbel.noTriangle29 a b c HA HB HC
      · exact RiisTwoFiniteAbel.noTriangle30 a b c HA HB HC
      · exact RiisTwoFiniteAbel.noTriangle31 a b c HA HB HC
      · exact RiisTwoFiniteAbel.noTriangle32 a b c HA HB HC
      · exact RiisTwoFiniteAbel.noTriangle33 a b c HA HB HC
      · exact RiisTwoFiniteAbel.noTriangle34 a b c HA HB HC
      · exact RiisTwoFiniteAbel.noTriangle35 a b c HA HB HC
      · exact RiisTwoFiniteAbel.noTriangle36 a b c HA HB HC
      · exact RiisTwoFiniteAbel.noTriangle37 a b c HA HB HC
      · exact RiisTwoFiniteAbel.noTriangle38 a b c HA HB HC
      · exact RiisTwoFiniteAbel.noTriangle39 a b c HA HB HC
      · exact RiisTwoFiniteAbel.noTriangle40 a b c HA HB HC
      · exact RiisTwoFiniteAbel.noTriangle41 a b c HA HB HC
      · exact RiisTwoFiniteAbel.noTriangle42 a b c HA HB HC
      · exact RiisTwoFiniteAbel.noTriangle43 a b c HA HB HC
      · exact RiisTwoFiniteAbel.noTriangle44 a b c HA HB HC
      · exact RiisTwoFiniteAbel.noTriangle45 a b c HA HB HC
      · exact RiisTwoFiniteAbel.noTriangle46 a b c HA HB HC
      · exact RiisTwoFiniteAbel.noTriangle47 a b c HA HB HC
      · exact RiisTwoFiniteAbel.noTriangle48 a b c HA HB HC
      · exact RiisTwoFiniteAbel.noTriangle49 a b c HA HB HC
      · exact RiisTwoFiniteAbel.noTriangle50 a b c HA HB HC
      · exact RiisTwoFiniteAbel.noTriangle51 a b c HA HB HC
      · exact RiisTwoFiniteAbel.noTriangle52 a b c HA HB HC
      · exact RiisTwoFiniteAbel.noTriangle53 a b c HA HB HC
      · exact RiisTwoFiniteAbel.noTriangle54 a b c HA HB HC
      · exact RiisTwoFiniteAbel.noTriangle55 a b c HA HB HC
      · exact RiisTwoFiniteAbel.noTriangle56 a b c HA HB HC
      · exact RiisTwoFiniteAbel.noTriangle57 a b c HA HB HC
      · exact RiisTwoFiniteAbel.noTriangle58 a b c HA HB HC
      · exact RiisTwoFiniteAbel.noTriangle59 a b c HA HB HC
      · exact RiisTwoFiniteAbel.noTriangle60 a b c HA HB HC
      · exact RiisTwoFiniteAbel.noTriangle61 a b c HA HB HC
      · exact RiisTwoFiniteAbel.noTriangle62 a b c HA HB HC
      · exact RiisTwoFiniteAbel.noTriangle63 a b c HA HB HC
      · exact RiisTwoFiniteAbel.noTriangle64 a b c HA HB HC
      · exact RiisTwoFiniteAbel.noTriangle65 a b c HA HB HC
      · exact RiisTwoFiniteAbel.noTriangle66 a b c HA HB HC
      · exact RiisTwoFiniteAbel.noTriangle67 a b c HA HB HC
      · exact RiisTwoFiniteAbel.noTriangle68 a b c HA HB HC
      · exact RiisTwoFiniteAbel.noTriangle69 a b c HA HB HC
      · exact RiisTwoFiniteAbel.noTriangle70 a b c HA HB HC
      · exact RiisTwoFiniteAbel.noTriangle71 a b c HA HB HC
      · exact RiisTwoFiniteAbel.noTriangle72 a b c HA HB HC
      · exact RiisTwoFiniteAbel.noTriangle73 a b c HA HB HC
      · exact RiisTwoFiniteAbel.noTriangle74 a b c HA HB HC
      · exact RiisTwoFiniteAbel.noTriangle75 a b c HA HB HC
      · exact RiisTwoFiniteAbel.noTriangle76 a b c HA HB HC
      · exact RiisTwoFiniteAbel.noTriangle77 a b c HA HB HC
      · exact RiisTwoFiniteAbel.noTriangle78 a b c HA HB HC
      · exact RiisTwoFiniteAbel.noTriangle79 a b c HA HB HC
      · exact RiisTwoFiniteAbel.noTriangle80 a b c HA HB HC
      · exact RiisTwoFiniteAbel.noTriangle81 a b c HA HB HC
      · exact RiisTwoFiniteAbel.noTriangle82 a b c HA HB HC
      · exact RiisTwoFiniteAbel.noTriangle83 a b c HA HB HC
      · exact RiisTwoFiniteHybrid.noTriangle84 a b c HA HB HC
      · exact RiisTwoFiniteHybrid.noTriangle85 a b c HA HB HC
end RiisTwoFullActual
#print axioms RiisTwoFullActual.two_no_triangle_all

