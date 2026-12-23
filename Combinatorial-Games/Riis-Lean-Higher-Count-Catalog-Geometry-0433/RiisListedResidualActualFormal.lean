import Mathlib
import RiisCatalogResidualScaleFormal
import RiisCatalogParentAllLengthFormal
import RiisCommonExtensionFormal
import RiisOneTopParentFormal
open Finset Classical
noncomputable section
namespace RiisListedResidualActual
open RiisUnequal RiisProfile RiisBorderGeometry RiisBorderCounts RiisDescriptorCoverage RiisP16Normalization RiisRenewalMean RiisActualRank
open RiisP16FiniteGates RiisCatalogActual RiisProfileLists RiisImmediateParent RiisCatalogResidualScale RiisCatalogParentBounds RiisCatalogExtensionBound RiisCommonExtension RiisOneTopParent RiisZeroMax
open RiisP16RankAssembly RiisLowCountMeans RiisResidualStripping RiisCatalogParentAllLength
set_option maxHeartbeats 3000000

theorem word_comp_cap (w : Bits) (n : Nat) (C : Comp) (H:C∈entries w n) :
    C.1≤n-ones w n ∧ C.2≤ones w n := by
  have E:=entries_mem w n C H
  have HC:=comp_counts w n C H
  rw [HC.1,HC.2]
  exact ⟨zeros_mono w E.2.2.1,ones_mono w E.2.2.1⟩

theorem listed_residual_actual (r : Row) (hr:r∈catalog) (a b : Bits) (n : Nat) (P : List Comp) (C : Comp)
    (HA : entries a n=P++C::r.A) (HB : entries b n=P++C::r.B)
    (he : ones a n=ones b n) (ho : 4≤ones a n) (hz:1≤n-ones a n) :
    ((1/2 < W p n n a b ↔ rank (lawOf hp hq a n) < rank (lawOf hp hq b n)) ∧
     (W p n n a b < 1/2 ↔ rank (lawOf hp hq b n) < rank (lawOf hp hq a n))) := by
  let A0:=lawOf hp hq a n
  let B0:=lawOf hp hq b n
  by_cases Hgap:2*(n:Real)*A0.prob*S A0 B0< |mean B0-mean A0|
  · exact mean_gap_accepts_rank a b n (by omega) he Hgap
  · have Hnear:=le_of_not_gt Hgap
    have HCA : C∈entries a n:=by rw [HA];simp
    have HC := (entries_mem a n C HCA).2
    have hCcap:=word_comp_cap a n C HCA
    have hPA:=suffix_cut a n P C r.A HA
    have hPB:=suffix_cut b n P C r.B HB
    have Hrc:=row_caps r hr
    obtain ⟨U,V,A,B,hU,hV,hu,hv,hne⟩:=Hrc.2.2.1
    have HA1:entries a (len C)=C::U::A:=by rw [←hPA,hU]
    have HB1:entries b (len C)=C::V::B:=by rw [←hPB,hV]
    have HL1:=one_top_parent_lower a (len C) C U A HA1 hu
    have HL2:=one_top_parent_lower b (len C) C V B HB1 hv
    have HClo : lowZ r C.2≤C.1 := by
      unfold lowZ aZ bZ
      rw [hU,hV]
      simp only [List.headD_cons]
      by_cases H:C.2=2
      · simp [H] at HL1 HL2 ⊢
        omega
      · simp [H] at HL1 HL2 ⊢
        omega
    have HAp : entries a n=(P++[C])++r.A:=by simpa [List.append_assoc] using HA
    have HBp : entries b n=(P++[C])++r.B:=by simpa [List.append_assoc] using HB
    have Hstat:=actual_residual_stats r hr a b n (P++[C]) HAp HBp
    have hD : 0<(D:Real):=by unfold D;positivity
    have Hnear' : |(r.mb:Real)-(r.ma:Real)|≤2*(n:Real)*A0.prob*(r.S:Real) := by
      rw [←Hstat.1,←Hstat.2,abs_mul,abs_of_nonneg hD.le]
      have J:=mul_le_mul_of_nonneg_left Hnear hD.le
      change (D:Real)*|mean B0-mean A0| ≤ 2*(n:Real)*A0.prob*((D:Real)*S A0 B0)
      nlinarith only [J]
    have hZ0 : n-ones a n+ones a n=n:=Nat.sub_add_cancel (ones_le a n)
    have HnearU : |(r.mb:Real)-(r.ma:Real)|≤2*(((n-ones a n)+ones a n:Nat):Real)*RiisP16Tail.u (n-ones a n) (ones a n)*(r.S:Real) := by
      rw [hZ0,←P16.coin_u]
      exact Hnear'
    have hCmem:=covered_parent_all r hr C (n-ones a n) (ones a n) HL1.1 HClo hCcap.1 hCcap.2 hz ho HnearU
    cases P with
    | nil=>
      simp only [List.nil_append] at HA HB
      have HCn:=head_len a n C r.A HA
      have HCc:=comp_counts a n C (by rw [HA];simp)
      rw [HCn] at HCc
      have Hcomp : C=(n-ones a n,ones a n):=Prod.ext HCc.1 HCc.2
      have HCcap: C.1≤102 ∧ 1≤C.1 ∧ 16≤len C ∧ RiisP16FiniteGates.h C<2^56*D:=Hrc.2.2.2 C hCmem
      have Hprob : A0.prob=(D:Real)/(RiisP16FiniteGates.h C:Real) := by
        have H0:=RiisCatalogResidualScale.weight_scaled C HCcap.1
        have HW : weight C=1/A0.prob := by
          rw [Hcomp]
          change (16:Real)^(ones a n)*beta^(n-ones a n)=1/coin p a n
          rw [RiisP16ActualMean.inv_coin_formula]
          unfold beta
          rw [div_pow,show (16:Real)^n=16^(ones a n)*16^(n-ones a n) by rw [←pow_add,Nat.add_sub_of_le (ones_le a n)]]
          ring
        rw [HW] at H0
        have hp0:0<A0.prob:=RiisRenewalMean.coin_pos hp hq a n
        have hH:0<(RiisP16FiniteGates.h C:Real):=by unfold RiisP16FiniteGates.h;positivity
        apply (eq_div_iff hH.ne').2
        rw [H0]
        field_simp
      have hH:0<(RiisP16FiniteGates.h C:Real):=by unfold RiisP16FiniteGates.h;positivity
      have Hel : eligible r C=true := by
        unfold eligible
        apply decide_eq_true
        refine ⟨HCcap.2.1,by rw [HCc.2];exact ho,HCcap.2.2.1,HCcap.2.2.2,?_⟩
        have E:=mul_le_mul_of_nonneg_right Hnear' hH.le
        rw [Hprob] at E
        have E' : |(r.mb:Real)-(r.ma:Real)| * (RiisP16FiniteGates.h C:Real)≤2*(n:Real)*(D:Real)*(r.S:Real):=by
          calc
            _ ≤ (2*(n:Real)*((D:Real)/(RiisP16FiniteGates.h C:Real))*(r.S:Real))*(RiisP16FiniteGates.h C:Real):=E
            _ = _:=by field_simp
        rw [←HCn] at E'
        change (↑(r.mb-r.ma).natAbs:Int)*RiisP16FiniteGates.h C≤2*(len C:Int)*D*r.S
        rw [Int.natCast_natAbs]
        exact_mod_cast E' 
      have HcapA : ∀ x∈C::r.A,x.1≤102:=by
        intro x hx
        rcases List.mem_cons.mp hx with rfl|hx
        · exact HCcap.1
        · exact (Hrc.1 x hx).1
      have HcapB : ∀ x∈C::r.B,x.1≤102:=by
        intro x hx
        rcases List.mem_cons.mp hx with rfl|hx
        · exact HCcap.1
        · exact (Hrc.2.1 x hx).1
      exact listed_actual_gate r C a b n hr hCmem Hel Hcomp he (by omega)
        (by rw [←HA];exact entries_rep a n) (by rw [←HB];exact entries_rep b n) HcapA HcapB
        (fun x hx=>(Hrc.1 x hx).2) (fun x hx=>(Hrc.2.1 x hx).2)
    | cons D0 Ptail=>
      let L0:=D0::Ptail
      have Hneq:L0≠[]:=by simp [L0]
      cases HD:L0.getLast? with
      | none=>exact False.elim (Hneq (List.getLast?_eq_none_iff.mp HD))
      | some E=>
        obtain ⟨R,HR⟩:=List.getLast?_eq_some_iff.mp HD
        change entries a n=L0++C::r.A at HA
        change entries b n=L0++C::r.B at HB
        rw [HR,List.append_assoc,List.singleton_append] at HA HB
        have HAE:=suffix_cut a n R E (C::r.A) HA
        have HBE:=suffix_cut b n R E (C::r.B) HB
        have HA2:entries a (len E)=E::C::U::A:=by rw [←HAE,hU]
        have HB2:entries b (len E)=E::C::V::B:=by rw [←HBE,hV]
        have Hext:=common_extension_lower a b (len E) E C U V A B HA2 HB2 hu hv hne
        have hEcap:=word_comp_cap a n E (by rw [HA];simp)
        have hZ:2*C.1-maxRemainder r≤n-ones a n:=by unfold maxRemainder;rw [hU,hV];exact Hext.2.trans hEcap.1
        have hO:2*C.2≤ones a n:=Hext.1.trans hEcap.2
        have EX:=catalog_ext_numeric_all r hr C hCmem (n-ones a n) (ones a n) hZ hO hz ho
        exact False.elim (not_lt_of_ge HnearU EX)

end RiisListedResidualActual
#print axioms RiisListedResidualActual.listed_residual_actual

