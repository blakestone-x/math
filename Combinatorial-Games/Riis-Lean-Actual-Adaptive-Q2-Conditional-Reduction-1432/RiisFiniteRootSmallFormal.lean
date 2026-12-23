import RiisSmallHighCountFormal
open Finset Classical
noncomputable section
namespace RiisFiniteRootSmall
open RiisUnequal RiisProfile RiisP16Normalization RiisRenewalMean RiisActualRank
open RiisP16FiniteGates RiisProfileLists RiisCatalogActual RiisResidualStripping
open RiisStateBounds RiisActualDescriptors RiisFiniteDescriptorProfiles RiisP16RankAssembly RiisActualRankObstruction RiisSmallHighCount
set_option maxHeartbeats 3000000
set_option maxRecDepth 100000

theorem rank_of_nCheck (a b : Bits) (n : Nat) (ho:4≤ones a n) (hz:ones a n<n)
    (he:ones a n=ones b n) (H:nCheck n=true) (hw:1/2<W p n n a b) :
    rank (lawOf hp hq a n)<rank (lawOf hp hq b n) := by
  have hn:0<n:=by omega
  have hA:=actual_profile_mem a n hn
  have hB:=actual_profile_mem b n hn
  rw [←he] at hB
  have hneq:entries a n≠entries b n:=by
    intro E
    have HM:mean (lawOf hp hq a n)=mean (lawOf hp hq b n):=by rw [←listMean_entries,←listMean_entries,E]
    have T:=RiisP16ActualMean.equal_actual_means_tie a b n n hn hn HM
    linarith
  unfold nCheck at H
  have Hrow:=List.all_eq_true.mp H (ones a n) (List.mem_range.mpr hz)
  rw [if_pos ho] at Hrow
  unfold RiisSmallHighCount.rowCheck at Hrow
  have HC:=List.all_eq_true.mp (List.all_eq_true.mp Hrow _ hA) _ hB
  exact (actual_mass_gate a b n (by omega) he hneq HC).1.mp hw

theorem no_triangle_of_nCheck (a b c : Bits) (n : Nat) (H:nCheck n=true) :
    ¬(1/2<W p n n a b ∧ 1/2<W p n n b c ∧ 1/2<W p n n c a) := by
  intro HW
  obtain ⟨e1,e2,ho,hz⟩:=RiisLowCountFullActual.strict_triangle_high_count a b c n HW
  have HA:=rank_of_nCheck a b n ho hz e1 H HW.1
  have HB:=rank_of_nCheck b c n (by omega) (by omega) e2 H HW.2.1
  have HC:=rank_of_nCheck c a n (by omega) (by omega) (e1.trans e2).symm H HW.2.2
  exact lt_irrefl _ (HA.trans (HB.trans HC))

end RiisFiniteRootSmall
#print axioms RiisFiniteRootSmall.no_triangle_of_nCheck
