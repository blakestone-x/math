import Mathlib
import RiisUniformFiniteConcludeFormal
import RiisUniformExamples3_80_191
import RiisThreePresentTail80Formal
import RiisThreeOneTail192Formal
open RiisUnequal RiisProfile RiisP16Normalization RiisRenewalMean RiisActualRank
open RiisFiniteRelativeGate RiisFiniteProfile RiisUniformFiniteGate RiisUniformFiniteConclude
open RiisUniformExamples RiisThreePresentTail80
noncomputable section
namespace RiisThreeFullActual
set_option maxHeartbeats 4000000

theorem middle_mean_order (a b : Bits) (n : Nat) (h80 : 80≤n) (h191 : n≤191)
    (HA : ones a n=3) (HB : ones b n=3) :
    (1/2 < W p n n a b ↔ mean (lawOf hp hq a n) < mean (lawOf hp hq b n)) ∧
    (W p n n a b<1/2 ↔ mean (lawOf hp hq b n) < mean (lawOf hp hq a n)) := by
  obtain ⟨A,HAm⟩:=matchesThree a n HA
  obtain ⟨B,HBm⟩:=matchesThree b n HB
  by_cases H:A.r=none ∧ B.r=none
  · have E:=uniform_mean_order a b 80 191 n 3 A B rows3_80_191 (by omega) h80 h191 (Or.inr rfl) HAm HBm H.1 H.2 check3_80_191
    rw [←actual_proper a n 3 A HAm,←actual_proper b n 3 B HBm] at E
    unfold properMean at E
    have HC : (lawOf hp hq a n).prob=(lawOf hp hq b n).prob := by change coin p a n=coin p b n;rw [coin_formula,coin_formula,HA,HB]
    rw [HC] at E
    simpa using E
  · exact present_order a b n A B h80 HAm HBm (by tauto)

theorem middle_no_triangle (a b c : Bits) (n : Nat) (h80 : 80≤n) (h191 : n≤191)
    (HA : ones a n=3) (HB : ones b n=3) (HC : ones c n=3) :
    ¬ (1/2 < W p n n a b ∧ 1/2 < W p n n b c ∧ 1/2 < W p n n c a) := by
  rintro ⟨H1,H2,H3⟩
  have E1:=(middle_mean_order a b n h80 h191 HA HB).1.mp H1
  have E2:=(middle_mean_order b c n h80 h191 HB HC).1.mp H2
  have E3:=(middle_mean_order c a n h80 h191 HC HA).1.mp H3
  exact lt_irrefl _ (E1.trans (E2.trans E3))

end RiisThreeFullActual
#print axioms RiisThreeFullActual.middle_no_triangle

