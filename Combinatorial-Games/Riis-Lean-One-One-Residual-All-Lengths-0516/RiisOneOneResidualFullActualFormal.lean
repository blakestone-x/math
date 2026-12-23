import Mathlib
import RiisOneOneResidualFiniteFormal
import RiisOneOneResidualCastFormal
import RiisOneOneProfileActualFormal
import RiisActualRankObstructionFormal
open RiisUnequal RiisProfile RiisP16Normalization RiisRenewalMean RiisActualRank
open RiisP16FiniteGates RiisProfileLists RiisCatalogActual RiisResidualStripping
open RiisP16RankAssembly RiisStateBounds RiisLowCountMeans RiisActualDescriptors
open RiisOneOneResidualFarActual RiisOneOneResidualNearActual RiisOneOneResidualFinite
open RiisOneOneResidualCast RiisOneOneProfileActual RiisImmediateParent
open RiisListedResidualActual RiisActualRankObstruction
noncomputable section
namespace RiisOneOneResidualFullActual
set_option maxHeartbeats 2000000

theorem full_ordered_residual_pair (a b : Bits) (n z w r s : Nat) (P0 : List Comp) (C : Comp)
    (HA : entries a n=P0++C::oneProfile z r)
    (HB : entries b n=P0++C::oneProfile w s)
    (he : ones a n=ones b n) (ho:4≤ones a n) (hz:1≤n-ones a n)
    (hw:z<w) (hr:r≤z/2) (hs:s≤w/2) :
    ((1/2 < W p n n a b ↔ rank (lawOf hp hq a n) < rank (lawOf hp hq b n)) ∧
      (W p n n a b < 1/2 ↔ rank (lawOf hp hq b n) < rank (lawOf hp hq a n))) := by
  have HA':entries a n=(P0++[C])++oneProfile z r:=by simpa [List.append_assoc] using HA
  have HB':entries b n=(P0++[C])++oneProfile w s:=by simpa [List.append_assoc] using HB
  by_cases Hfar:110≤z ∨ z+16<w
  · exact far_actual a b n z w r s (P0++[C]) HA' HB' he ho hz hw hr hs Hfar
  · have Hz:z<110:=by omega
    have Hw:w≤z+16:=by omega
    rcases finite_gate z w r s Hz ⟨hw,Hw⟩ hr hs with Hroot|Hleaf|Hknown
    · exact root_real_actual a b n z w r s (P0++[C]) HA' HB' he ho hz hr hs
        (root_gate_real z w (by omega) (by omega) Hroot)
    · exact leaf_real_actual a b n z w r s P0 C HA HB he ho hz
        (leaf_gate_real z w r s (by omega) (by omega) (by omega) (by omega) Hleaf)
    · obtain ⟨row,hrow,HrA,HrB⟩:=known_sound z r w s Hknown
      exact listed_residual_actual row hrow a b n P0 C (by simpa [HrA,P,oneProfile] using HA) (by simpa [HrB,P,oneProfile] using HB) he ho hz

theorem suffix_one_profile (a : Bits) (n : Nat) (P0 : List Comp) (U : Comp) (T : List Comp)
    (HA:entries a n=P0++U::T) (hU:U.2=1) :
    ∃ r≤U.1/2,U::T=oneProfile U.1 r := by
  have E:=suffix_cut a n P0 U T HA
  have HC:=comp_counts a n U (by rw [HA];simp)
  have Hcount:ones a (len U)=1:=HC.2.symm.trans hU
  have Hlen:len U-1=U.1:=by unfold len;omega
  obtain ⟨r,hr,HR⟩:=one_actual_profile a (len U) Hcount
  rw [Hlen] at hr HR
  exact ⟨r,hr,E.trans HR⟩

/-- Any strict win inconsistent with corrected-rank order cannot leave
    two distinct one-one residual top entries. This is a genuine
    all-length comparison theorem in the source game. -/
theorem no_bad_one_one (a b : Bits) (n : Nat) (P0 : List Comp) (C U V : Comp) (A B : List Comp)
    (HA:entries a n=P0++C::U::A) (HB:entries b n=P0++C::V::B)
    (hU:U.2=1) (hV:V.2=1) (hne:U≠V)
    (he:ones a n=ones b n) (ho:4≤ones a n) (hz:1≤n-ones a n)
    (hw:1/2<W p n n a b) :
    rank (lawOf hp hq a n) < rank (lawOf hp hq b n) := by
  obtain ⟨r,hr,HR⟩:=suffix_one_profile a n (P0++[C]) U A (by simpa [List.append_assoc] using HA) hU
  obtain ⟨s,hs,HS⟩:=suffix_one_profile b n (P0++[C]) V B (by simpa [List.append_assoc] using HB) hV
  have HA':entries a n=P0++C::oneProfile U.1 r:=by rw [HA,←HR]
  have HB':entries b n=P0++C::oneProfile V.1 s:=by rw [HB,←HS]
  have HD:U.1≠V.1:=fun K=>hne (Prod.ext K (hU.trans hV.symm))
  rcases lt_or_gt_of_ne HD with H|H
  · exact (full_ordered_residual_pair a b n U.1 V.1 r s P0 C HA' HB' he ho hz H hr hs).1.mp hw
  · exact (full_ordered_residual_pair b a n V.1 U.1 s r P0 C HB' HA' he.symm (by omega) (by omega) H hs hr).2.mp (swapped_win a b n hw)

end RiisOneOneResidualFullActual
#print axioms RiisOneOneResidualFullActual.full_ordered_residual_pair
#print axioms RiisOneOneResidualFullActual.no_bad_one_one
