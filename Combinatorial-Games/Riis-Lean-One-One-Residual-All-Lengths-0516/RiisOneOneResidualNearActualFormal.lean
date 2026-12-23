import Mathlib
import RiisOneOneResidualFarActualFormal
import RiisOneTopParentFormal
open Finset Classical
open RiisUnequal RiisProfile RiisP16Normalization RiisRenewalMean RiisActualRank
open RiisP16FiniteGates RiisProfileLists RiisCatalogActual RiisResidualStripping
open RiisP16RankAssembly RiisStateBounds RiisLowCountMeans RiisActualDescriptors RiisOneOneResidualFar
open RiisOneOneResidualFarActual RiisOneTopParent RiisZeroMax RiisListedResidualActual
noncomputable section
namespace RiisOneOneResidualNearActual
set_option maxHeartbeats 3000000

def pureMean (r : Nat) : Real:=16*(beta^r-1)
def oneProfile (z r : Nat) : List Comp:=(z,1)::pureEntries r 0
def parentZ (z r w s : Nat) : Nat:=max 12 (max (2*z-r) (2*w-s))
def parentNu (z r w s : Nat) : Real:=((parentZ z r w s+4:Nat):Real)*RiisP16Tail.u (parentZ z r w s) 4

theorem pureEntries_succ (r : Nat) : pureEntries (r+1) 0=(r+1,0)::pureEntries r 0 := by
  simp [pureEntries,List.range_succ,List.reverse_append,List.map_append]

theorem pure_mean_monotone (r s : Nat) (H:r≤s) : pureMean r≤pureMean s := by
  have E:=pow_le_pow_right₀ (show (1:Real)≤beta by norm_num [beta]) H
  unfold pureMean
  linarith

theorem pure_mean_nonneg (r : Nat) : 0≤pureMean r := by
  have E:=one_le_pow₀ (show (1:Real)≤beta by norm_num [beta]) (n:=r)
  unfold pureMean
  linarith

theorem pure_mass_monotone (r s j : Nat) (H:r≤s) :
    listMass (pureEntries r 0) j≤listMass (pureEntries s 0) j := by
  induction H with
  | refl=>exact le_rfl
  | @step s H ih=>
    rw [pureEntries_succ,show (s+1,0)::pureEntries s 0=[(s+1,0)]++pureEntries s 0 by rfl,listMass_append]
    linarith [listMass_nonneg [(s+1,0)] j]

theorem pure_signed_mass (r s n : Nat)
    (Hr:∀ C∈pureEntries r 0,len C≤n) (Hs:∀ C∈pureEntries s 0,len C≤n) :
    listS (pureEntries r 0) (pureEntries s 0) n=|pureMean s-pureMean r| := by
  unfold listS
  rcases le_total r s with H|H
  · have E:=pure_mean_monotone r s H
    rw [abs_of_nonneg (sub_nonneg.mpr E)]
    calc
      _ = ∑ j∈range (n+1), (listMass (pureEntries s 0) j-listMass (pureEntries r 0) j) := by
        apply sum_congr rfl
        intro j hj
        exact abs_of_nonneg (sub_nonneg.mpr (pure_mass_monotone r s j H))
      _ = _ := by rw [sum_sub_distrib,←listMean_mass _ n Hs,←listMean_mass _ n Hr,pure_zero_list_mean,pure_zero_list_mean];rfl
  · have E:=pure_mean_monotone s r H
    rw [abs_of_nonpos (sub_nonpos.mpr E)]
    calc
      _ = ∑ j∈range (n+1), (listMass (pureEntries r 0) j-listMass (pureEntries s 0) j) := by
        apply sum_congr rfl
        intro j hj
        rw [abs_of_nonpos (sub_nonpos.mpr (pure_mass_monotone s r j H))]
        ring
      _ = _ := by rw [sum_sub_distrib,←listMean_mass _ n Hr,←listMean_mass _ n Hs,pure_zero_list_mean,pure_zero_list_mean];unfold pureMean;ring

theorem one_list_mass_bound (z w r s n : Nat)
    (Hr:∀ C∈oneProfile z r,len C≤n) (Hs:∀ C∈oneProfile w s,len C≤n) :
    listS (oneProfile z r) (oneProfile w s) n≤headWeight z+headWeight w+|pureMean r-pureMean s| := by
  have hr:∀ C∈pureEntries r 0,len C≤n:=fun C HC=>Hr C (by simp [oneProfile,HC])
  have hs:∀ C∈pureEntries s 0,len C≤n:=fun C HC=>Hs C (by simp [oneProfile,HC])
  have E:=pure_signed_mass r s n hr hs
  have Bound:=residual_mass_upper [(z,1)] [(w,1)] n
    (fun C HC=>Hr C (by simp [oneProfile] at HC ⊢; exact Or.inl HC)) (fun C HC=>Hs C (by simp [oneProfile] at HC ⊢; exact Or.inl HC))
  have Tri : listS (oneProfile z r) (oneProfile w s) n≤listS [(z,1)] [(w,1)] n+listS (pureEntries r 0) (pureEntries s 0) n:=by
    unfold listS
    rw [←sum_add_distrib]
    apply sum_le_sum
    intro j hj
    change |listMass ([(w,1)]++pureEntries s 0) j-listMass ([(z,1)]++pureEntries r 0) j|≤_
    rw [listMass_append,listMass_append,show listMass [(w,1)] j+listMass (pureEntries s 0) j-(listMass [(z,1)] j+listMass (pureEntries r 0) j)
      =(listMass [(w,1)] j-listMass [(z,1)] j)+(listMass (pureEntries s 0) j-listMass (pureEntries r 0) j) by ring]
    exact abs_add_le _ _
  have H1:listMean [(z,1)]=headWeight z:=by simp [listMean,weight,headWeight]
  have H2:listMean [(w,1)]=headWeight w:=by simp [listMean,weight,headWeight]
  rw [H1,H2] at Bound
  rw [E,abs_sub_comm] at Tri
  linarith

theorem zeroMax_pure (r : Nat) : zeroMax (pureEntries r 0)=r := by
  induction r with
  | zero=>simp [pureEntries,zeroMax]
  | succ r ih => rw [pureEntries_succ];simp [zeroMax,ih,Nat.max_eq_left (show r≤r+1 by omega)]

theorem zeroMax_one (z r : Nat) : zeroMax (oneProfile z r)=r := by
  simp [oneProfile,zeroMax,zeroMax_pure]

theorem nu_bound_actual (a b : Bits) (n z w r s : Nat) (P : List Comp) (C : Comp)
    (HA : entries a n=P++C::oneProfile z r) (HB : entries b n=P++C::oneProfile w s)
    (ho:4≤ones a n) (hz:1≤n-ones a n) :
    (n:Real)*(lawOf hp hq a n).prob≤parentNu z r w s := by
  have HCA:=suffix_cut a n P C (oneProfile z r) HA
  have HCB:=suffix_cut b n P C (oneProfile w s) HB
  have H1:=one_top_parent_lower a (len C) C (z,1) (pureEntries r 0) HCA.symm rfl
  have H2:=one_top_parent_lower b (len C) C (w,1) (pureEntries s 0) HCB.symm rfl
  change 2≤C.2 ∧ (if C.2=2 then 2*z-zeroMax (oneProfile z r)≤C.1 else 2*z≤C.1) at H1
  change 2≤C.2 ∧ (if C.2=2 then 2*w-zeroMax (oneProfile w s)≤C.1 else 2*w≤C.1) at H2
  rw [zeroMax_one] at H1 H2
  have Hza:2*z-r≤C.1:=by by_cases H:C.2=2 <;> simp [H] at H1 <;> omega
  have Hzb:2*w-s≤C.1:=by by_cases H:C.2=2 <;> simp [H] at H2 <;> omega
  have HC:=word_comp_cap a n C (by rw [HA];simp)
  have E:=RiisAllLengthParentBound.parent_bound_all (max (2*z-r) (2*w-s)) 2 (n-ones a n) (ones a n)
    (max_le (Hza.trans HC.1) (Hzb.trans HC.1)) (H1.1.trans HC.2) hz ho
  dsimp only at E
  have HZ: max (max (max (2*z-r) (2*w-s)) 1) (16-max 2 4)=parentZ z r w s:=by unfold parentZ;omega
  rw [HZ,Nat.sub_add_cancel (ones_le a n)] at E
  change (n:Real)*coin p a n≤parentNu z r w s
  rw [P16.coin_u]
  exact E

theorem root_real_actual (a b : Bits) (n z w r s : Nat) (P : List Comp)
    (HA : entries a n=P++oneProfile z r) (HB : entries b n=P++oneProfile w s)
    (he : ones a n=ones b n) (ho:4≤ones a n) (hz:1≤n-ones a n)
    (hr:r≤z/2) (hs:s≤w/2)
    (Hgate : 2*globalNu*(headWeight z+headWeight w+pureMean (z/2)+pureMean (w/2)) <
      headWeight w-headWeight z-pureMean (z/2)) :
    ((1/2 < W p n n a b ↔ rank (lawOf hp hq a n) < rank (lawOf hp hq b n)) ∧
      (W p n n a b < 1/2 ↔ rank (lawOf hp hq b n) < rank (lawOf hp hq a n))) := by
  have E:=cancellation_actual a b n P _ _ HA HB
  have Hsum:=residual_mass_upper (oneProfile z r) (oneProfile w s) n
    (fun C HC=>rep_len a n _ (entries_rep a n) C (by rw [HA];exact List.mem_append.mpr (Or.inr HC)))
    (fun C HC=>rep_len b n _ (entries_rep b n) C (by rw [HB];exact List.mem_append.mpr (Or.inr HC)))
  have Hnu:=RiisAllLengthParentBound.parent_bound_all 0 0 (n-ones a n) (ones a n) (Nat.zero_le _) (Nat.zero_le _) hz ho
  change (((n-ones a n)+ones a n:Nat):Real)*RiisP16Tail.u (n-ones a n) (ones a n)≤globalNu at Hnu
  rw [Nat.sub_add_cancel (ones_le a n),←P16.coin_u] at Hnu
  have Hnon := mul_nonneg (by positivity: (0:Real)≤n) (RiisRenewalMean.coin_pos hp hq a n).le
  have HpureA:=pure_mean_monotone r (z/2) hr
  have HpureB:=pure_mean_monotone s (w/2) hs
  have HpureB0:=pure_mean_nonneg s
  have HMsum : listMean (oneProfile z r)+listMean (oneProfile w s)≤headWeight z+headWeight w+pureMean (z/2)+pureMean (w/2):=by
    change listMean ((z,1)::pureEntries r 0)+listMean ((w,1)::pureEntries s 0)≤_
    rw [one_mean_list,one_mean_list]
    unfold oneMean pureMean at *
    linarith
  have Hdiff:headWeight w-headWeight z-pureMean (z/2)≤listMean (oneProfile w s)-listMean (oneProfile z r):=by
    change _≤listMean ((w,1)::pureEntries s 0)-listMean ((z,1)::pureEntries r 0)
    rw [one_mean_list,one_mean_list]
    unfold oneMean pureMean at *
    linarith
  have Hbound:=mul_le_mul_of_nonneg_left (Hsum.trans HMsum) (mul_nonneg (by norm_num:(0:Real)≤2) Hnon)
  have Hpositive:0≤headWeight z+headWeight w+pureMean (z/2)+pureMean (w/2):=by
    linarith [head_pos z,head_pos w,pure_mean_nonneg (z/2),pure_mean_nonneg (w/2)]
  have Hnu2:=mul_le_mul_of_nonneg_right Hnu (mul_nonneg (by norm_num:(0:Real)≤2) Hpositive)
  apply mean_gap_accepts_rank a b n (by omega) he
  rw [E.1,E.2]
  change 2*(n:Real)*coin p a n*listS (oneProfile z r) (oneProfile w s) n<_
  have T:=le_abs_self (listMean (oneProfile w s)-listMean (oneProfile z r))
  nlinarith only [Hbound,Hnu2,Hgate,Hdiff,T]

theorem leaf_real_actual (a b : Bits) (n z w r s : Nat) (P : List Comp) (C : Comp)
    (HA : entries a n=P++C::oneProfile z r) (HB : entries b n=P++C::oneProfile w s)
    (he : ones a n=ones b n) (ho:4≤ones a n) (hz:1≤n-ones a n)
    (Hgate : 2*parentNu z r w s*(headWeight z+headWeight w+|pureMean r-pureMean s|) <
      |oneMean w s-oneMean z r|) :
    ((1/2 < W p n n a b ↔ rank (lawOf hp hq a n) < rank (lawOf hp hq b n)) ∧
      (W p n n a b < 1/2 ↔ rank (lawOf hp hq b n) < rank (lawOf hp hq a n))) := by
  have HA':entries a n=(P++[C])++oneProfile z r:=by simpa [List.append_assoc] using HA
  have HB':entries b n=(P++[C])++oneProfile w s:=by simpa [List.append_assoc] using HB
  have E:=cancellation_actual a b n (P++[C]) _ _ HA' HB'
  have Hsum:=one_list_mass_bound z w r s n
    (fun A HC=>rep_len a n _ (entries_rep a n) A (by rw [HA'];exact List.mem_append.mpr (Or.inr HC)))
    (fun A HC=>rep_len b n _ (entries_rep b n) A (by rw [HB'];exact List.mem_append.mpr (Or.inr HC)))
  have Hnu:=nu_bound_actual a b n z w r s P C HA HB ho hz
  have Hnon:0≤(n:Real)*(lawOf hp hq a n).prob:=mul_nonneg (by positivity) (RiisRenewalMean.coin_pos hp hq a n).le
  have Hbound:=mul_le_mul_of_nonneg_left Hsum (mul_nonneg (by norm_num:(0:Real)≤2) Hnon)
  have Hpositive:0≤headWeight z+headWeight w+|pureMean r-pureMean s|:=by
    linarith [head_pos z,head_pos w,abs_nonneg (pureMean r-pureMean s)]
  have Hnu2:=mul_le_mul_of_nonneg_right Hnu (mul_nonneg (by norm_num:(0:Real)≤2) Hpositive)
  apply mean_gap_accepts_rank a b n (by omega) he
  rw [E.1,E.2]
  change _ < |listMean ((w,1)::pureEntries s 0)-listMean ((z,1)::pureEntries r 0)|
  rw [one_mean_list,one_mean_list]
  nlinarith only [Hbound,Hnu2,Hgate]
end RiisOneOneResidualNearActual
#print axioms RiisOneOneResidualNearActual.one_list_mass_bound
#print axioms RiisOneOneResidualNearActual.nu_bound_actual
#print axioms RiisOneOneResidualNearActual.root_real_actual
#print axioms RiisOneOneResidualNearActual.leaf_real_actual
