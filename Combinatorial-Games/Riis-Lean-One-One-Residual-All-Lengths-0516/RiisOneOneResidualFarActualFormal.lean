import RiisOneOneResidualFarFormal
import RiisListedResidualActualFormal
open RiisUnequal RiisProfile RiisP16Normalization RiisRenewalMean RiisActualRank
open RiisP16FiniteGates RiisProfileLists RiisCatalogActual RiisResidualStripping
open RiisP16RankAssembly RiisStateBounds RiisLowCountMeans RiisActualDescriptors RiisOneOneResidualFar
noncomputable section
namespace RiisOneOneResidualFarActual

theorem one_mean_list (z r : Nat) :
    listMean ((z,1)::pureEntries r 0)=oneMean z r := by
  have E:=listMean_append [(z,1)] (pureEntries r 0)
  change listMean ((z,1)::pureEntries r 0)=listMean [(z,1)]+listMean (pureEntries r 0) at E
  rw [E,pure_zero_list_mean]
  simp [listMean,weight,oneMean,headWeight]

theorem far_actual (a b : Bits) (n z w r s : Nat) (P : List Comp)
    (HA : entries a n=P++(z,1)::pureEntries r 0)
    (HB : entries b n=P++(w,1)::pureEntries s 0)
    (he : ones a n=ones b n) (ho:4≤ones a n) (hz:1≤n-ones a n)
    (hw:z<w) (hr:r≤z/2) (hs:s≤w/2) (Hfar:110≤z ∨ z+16<w) :
    ((1/2 < W p n n a b ↔ rank (lawOf hp hq a n) < rank (lawOf hp hq b n)) ∧
      (W p n n a b < 1/2 ↔ rank (lawOf hp hq b n) < rank (lawOf hp hq a n))) := by
  have E:=cancellation_actual a b n P ((z,1)::pureEntries r 0) ((w,1)::pureEntries s 0) HA HB
  have Hsum:=residual_mass_upper ((z,1)::pureEntries r 0) ((w,1)::pureEntries s 0) n
    (fun C HC=>rep_len a n _ (entries_rep a n) C (by rw [HA];exact List.mem_append.mpr (Or.inr HC)))
    (fun C HC=>rep_len b n _ (entries_rep b n) C (by rw [HB];exact List.mem_append.mpr (Or.inr HC)))
  have Hnu:=RiisAllLengthParentBound.parent_bound_all 0 0 (n-ones a n) (ones a n) (Nat.zero_le _) (Nat.zero_le _) hz ho
  change (((n-ones a n)+ones a n:Nat):Real)*RiisP16Tail.u (n-ones a n) (ones a n)≤globalNu at Hnu
  rw [Nat.sub_add_cancel (ones_le a n),←P16.coin_u] at Hnu
  have Hnon := mul_nonneg (by positivity: (0:Real)≤n) (RiisRenewalMean.coin_pos hp hq a n).le
  have Hineq:=mul_le_mul_of_nonneg_left Hsum (mul_nonneg (by norm_num:(0:Real)≤2) Hnon)
  have e1:=mean_bounds z r hr
  have e2:=mean_bounds w s hs
  have HsumNon:0≤oneMean z r+oneMean w s:=by linarith [head_pos z,head_pos w]
  have Hnu2 := mul_le_mul_of_nonneg_right Hnu (show 0≤2*(oneMean z r+oneMean w s) by positivity)
  have Hgap:=far_one_means z w r s hw hr hs Hfar
  apply mean_gap_accepts_rank a b n (by omega) he
  rw [E.1,E.2,one_mean_list,one_mean_list]
  rw [one_mean_list,one_mean_list] at Hineq
  change 2*(n:Real)*coin p a n*listS ((z,1)::pureEntries r 0) ((w,1)::pureEntries s 0) n < _
  nlinarith only [Hineq,Hnu2,Hgap]
end RiisOneOneResidualFarActual
#print axioms RiisOneOneResidualFarActual.far_actual
