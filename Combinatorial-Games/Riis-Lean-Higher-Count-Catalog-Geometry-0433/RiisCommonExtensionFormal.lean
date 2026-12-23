import Mathlib
import RiisImmediateParentFormal
import RiisZeroMaxFormal
open Finset Classical
noncomputable section
namespace RiisCommonExtension
open RiisUnequal RiisProfile RiisBorderGeometry RiisBorderCounts RiisDescriptorCoverage RiisRationalSeparation RiisP16MeanInjectivity
open RiisZeroMax RiisP16FiniteGates RiisCatalogActual RiisProfileLists RiisBorderPeriods RiisImmediateParent
set_option maxHeartbeats 3000000

theorem residual_mem_of_border (w : Bits) (N r : Nat) (D C U : Comp) (T : List Comp)
    (H : entries w N=D::C::U::T) (hr : 0<r) (hrC : r < len C) (hb : border w N r) :
    (r-ones w r,ones w r)∈U::T := by
  have E:=entries_mem_of_border w N r hb hr
  have hD:=head_len w N D (C::U::T) H
  have hDC:=largest_proper w N D C (U::T) H
  have hlen:len (r-ones w r,ones w r)=r:=by unfold len;have:=ones_le w r;omega
  rw [H,List.mem_cons] at E
  rcases E with E|E
  · have K:=congrArg len E;omega
  · rcases List.mem_cons.mp E with E|E
    · have K:=congrArg len E;omega
    · exact E

theorem residual_top_bound (w : Bits) (N : Nat) (D C U R : Comp) (T : List Comp)
    (H : entries w N=D::C::U::T) (HR : R∈U::T) : len R≤len U := by
  have HD:=entries_desc w N N
  change (entries w N).Pairwise _ at HD
  rw [H] at HD
  have HT:=(List.pairwise_cons.mp (List.pairwise_cons.mp HD).2).2
  rcases List.mem_cons.mp HR with rfl|HR
  · exact le_rfl
  · exact ((List.pairwise_cons.mp HT).1 R HR).le

theorem positive_residual_unique (w : Bits) (N : Nat) (D C U R : Comp) (T : List Comp)
    (H : entries w N=D::C::U::T) (HU : U.2=1) (HR : R∈U::T) (HRone : 0<R.2) :
    R=U := by
  rcases List.mem_cons.mp HR with rfl|HR
  · rfl
  · have HD:=entries_desc w N N
    change (entries w N).Pairwise _ at HD
    rw [H] at HD
    have HT:=(List.pairwise_cons.mp (List.pairwise_cons.mp HD).2).2
    have hlt:len R < len U:=(List.pairwise_cons.mp HT).1 R HR
    have hU : U∈entries w N:=by rw [H];simp
    have hR : R∈entries w N:=by rw [H];simp [HR]
    have UBorder:=(entries_mem w N U hU).2.2
    have RBorder:=(entries_mem w N R hR).2.2
    have hcU:=(comp_counts w N U hU).2
    have hcR:=(comp_counts w N R hR).2
    have HB:=borderNested w N (len R) (len U) hlt.le RBorder UBorder
    have K := proper_border_positive_strict w hlt HB (by omega)
    omega

theorem third_long_head (w : Bits) (N d : Nat) (D C U : Comp) (T : List Comp)
    (H : entries w N=D::C::U::T) (hd : leastPeriod w N d) (hc : len C=N-d)
    (h3 : 3≤N/d) :
    len U=N-2*d := by
  have hdpos : 0<d := hd.1
  have h3':3*d≤N := (Nat.le_div_iff_mul_le hd.1).1 h3
  let j:=N-2*d
  have hj:0<j:=by unfold j;omega
  have hjd:d≤j:=by unfold j;omega
  have hJ : border w N j := (long_border_iff w N d j hd (by unfold j;omega) hjd).mpr ⟨2,by unfold j;rw [Nat.mul_comm];omega⟩
  have HM:=residual_mem_of_border w N j D C U T H hj (by unfold j;omega) hJ
  have Hlo:=residual_top_bound w N D C U (j-ones w j,ones w j) T H HM
  have hlen:len (j-ones w j,ones w j)=j:=by unfold len;have:=ones_le w j;omega
  rw [hlen] at Hlo
  have HU : U∈entries w N:=by rw [H];simp
  have EU:=entries_mem w N U HU
  have HD:=entries_desc w N N
  change (entries w N).Pairwise _ at HD
  rw [H] at HD
  have hUC:len U < len C := (List.pairwise_cons.mp (List.pairwise_cons.mp HD).2).1 U (by simp)
  have Hdu:d≤len U:=hjd.trans Hlo
  obtain ⟨k,hk⟩:=(long_border_iff w N d (len U) hd EU.2.2.1 Hdu).mp EU.2.2
  have hk2:2≤k:=by
    by_contra K
    have h01:k=0 ∨ k=1:=by omega
    rcases h01 with rfl|rfl <;> simp at hk <;> omega
  have Hmul:2*d≤k*d:=Nat.mul_le_mul_right d hk2
  rw [Nat.mul_comm d k] at hk
  unfold j at Hlo
  omega

theorem common_extension_lower (a b : Bits) (N : Nat) (D C U V : Comp) (A B : List Comp)
    (HA : entries a N=D::C::U::A) (HB : entries b N=D::C::V::B)
    (hu:U.2=1) (hv:V.2=1) (hne:U≠V) :
    2*C.2≤D.2 ∧ 2*C.1-min (zeroMax (U::A)) (zeroMax (V::B))≤D.1 := by
  have hD:=head_len a N D (C::U::A) HA
  have Hpa:=parent_counts a N D C (U::A) HA
  have Hpb:=parent_counts b N D C (V::B) HB
  by_cases hdis:2*len C≤N
  · have E:=Hpa.2.1 hdis
    exact ⟨E.2,(Nat.sub_le _ _).trans E.1⟩
  · let d:=N-len C
    have hda:=proper_least_period a N D C (U::A) HA
    have hdb:=proper_least_period b N D C (V::B) HB
    change leastPeriod a N d at hda
    change leastPeriod b N d at hdb
    have hc:len C=N-d:=by unfold d;have := (largest_proper a N D C (U::A) HA).2.1;omega
    have hcA:=comp_counts a N D (by rw [HA];simp)
    have hcB:=comp_counts b N D (by rw [HB];simp)
    rw [hD] at hcA hcB
    have EvA:=Hpa.2.2 (by omega)
    have EvB:=Hpb.2.2 (by omega)
    change ones a d=D.2-C.2 ∧ d-ones a d=D.1-C.1 ∧ _ at EvA
    change ones b d=D.2-C.2 ∧ d-ones b d=D.1-C.1 ∧ _ at EvB
    have hdcount:ones a d=ones b d:=EvA.1.trans EvB.1.symm
    have h2 : 2≤N/d:=(Nat.le_div_iff_mul_le hda.1).2 (by unfold d;omega)
    have hquot : N/d=2 := by
      by_contra! H
      have H3:3≤N/d:=by omega
      have lenU:=third_long_head a N d D C U A HA hda hc H3
      have lenV:=third_long_head b N d D C V B HB hdb hc H3
      have F:=period_chain_count a N d 2 hda.2.1 h2
      have F':=period_chain_count b N d 2 hdb.2.1 h2
      have HUa:=comp_counts a N U (by rw [HA];simp)
      have HVb:=comp_counts b N V (by rw [HB];simp)
      rw [lenU] at HUa
      rw [lenV] at HVb
      have heq:U=V:=Prod.ext (by rw [HUa.1,HVb.1,F.2,F'.2,←hcA.1,←hcB.1,hdcount]) (by rw [HUa.2,HVb.2,F.1,F'.1,←hcA.2,←hcB.2,hdcount])
      exact hne heq
    let r:=N%d
    have Hr : 2*d+r=N:=by have:=Nat.div_add_mod N d;rw [hquot] at this;unfold r;omega
    have hr : 0<r:=by unfold d at Hr;omega
    have hrlt : r<d:=Nat.mod_lt N hda.1
    have hrC:r < len C:=by omega
    have HBra:=remainder_border a N d hda.2.1
    have HBrb:=remainder_border b N d hdb.2.1
    have Hra:=residual_mem_of_border a N r D C U A HA hr hrC HBra
    have Hrb:=residual_mem_of_border b N r D C V B HB hr hrC HBrb
    have HfullA:=period_full_count a N d hda.2.1
    have HfullB:=period_full_count b N d hdb.2.1
    rw [hquot,←hcA.2] at HfullA
    rw [hquot,←hcB.2] at HfullB
    have hR_eq:ones a r=ones b r:=by unfold r;omega
    have Hzero : ones a r=0 := by
      by_contra! K
      have E:=positive_residual_unique a N D C U (r-ones a r,ones a r) A HA hu Hra (by dsimp;omega)
      have Hrb':(r-ones a r,ones a r)∈V::B:=by rwa [hR_eq]
      have F:=positive_residual_unique b N D C V (r-ones a r,ones a r) B HB hv Hrb' (by dsimp;omega)
      exact hne (E.symm.trans F)
    have HzeroB:ones b r=0:=by omega
    rw [Hzero,Nat.sub_zero] at Hra
    rw [HzeroB,Nat.sub_zero] at Hrb
    have HrA:=zeroMax_bound (U::A) (r,0) Hra rfl
    have HrB:=zeroMax_bound (V::B) (r,0) Hrb rfl
    have HrT : r ≤ min (zeroMax (U::A)) (zeroMax (V::B)):=le_min HrA HrB
    have cC:=comp_counts a N C (by rw [HA];simp)
    have hCo : C.2≤D.2 := by rw [cC.2,hcA.2];exact ones_mono a (by omega)
    have hCz : C.1≤D.1 := by rw [cC.1,hcA.1];exact zeros_mono a (by omega)
    have HzC : len C=C.1+C.2:=rfl
    have HzD : len D=D.1+D.2:=rfl
    unfold r at Hzero HzeroB
    omega

end RiisCommonExtension
#print axioms RiisCommonExtension.common_extension_lower

