import Mathlib
import RiisThreeOneTail192Formal
import RiisFiniteProfileFormal
open Finset
noncomputable section
namespace RiisThreePresentTail80
open RiisUnequal RiisProfile RiisP16Normalization RiisRenewalMean RiisActualRank RiisLowCountMeans
open RiisTwoOneProfile RiisSparseUnscaled RiisThreeOneProfile RiisThreeOnePair RiisTwoComponentTail RiisThreeLeadingGap
open RiisThreeOneTail192 RiisFiniteProfile RiisTwoOnePair
set_option maxHeartbeats 2000000

theorem small_u (w : Bits) (n : Nat) (hn : 80 ≤ n) (ho : 3 ≤ ones w n) :
    2*(n:Real)*coin p w n*576 < 1 := by
  have H := RiisP16Tail.nu_monotone 77 3 (n-ones w n) (ones w n) (by omega) (by rw [Nat.sub_add_cancel (ones_le w n)];omega) ho
  rw [Nat.sub_add_cancel (ones_le w n)] at H
  rw [P16.coin_u]
  have C : 2*(80:Real)*RiisP16Tail.u 77 3*576 < 1 := by norm_num [RiisP16Tail.u]
  norm_num at H
  nlinarith

theorem actual_leading_order (a b : Bits) (n : Nat) (hn : 80 ≤ n) (hA : 3 ≤ ones a n) (he : ones a n=ones b n)
    (M : Real) (hM : 0 < M)
    (hS : S (lawOf hp hq a n) (lawOf hp hq b n) ≤ 576*M)
    (hV : M ≤ |mean (lawOf hp hq b n)-mean (lawOf hp hq a n)|) :
    (1/2 < W p n n a b ↔ mean (lawOf hp hq a n) < mean (lawOf hp hq b n)) ∧
    (W p n n a b < 1/2 ↔ mean (lawOf hp hq b n) < mean (lawOf hp hq a n)) := by
  apply RiisActualRank.p16_constant_gate_actual a b n (by omega) he
  have H:=small_u a n hn hA
  have hu : 0 ≤ 2*(n:Real)*coin p a n := mul_nonneg (by positivity) (RiisRenewalMean.coin_pos hp hq a n).le
  have H1 := mul_le_mul_of_nonneg_left hS hu
  have H2 := mul_lt_mul_of_pos_right H hM
  change 2*(n:Real)*coin p a n*S (lawOf hp hq a n) (lawOf hp hq b n)<_
  nlinarith only [H1,H2,hV]

theorem ordered_leading (tA tB u v a b : Nat)
    (ha : a<b) (hm : u≤v) (htA : tA+19≤b) :
    8*beta^b < 16*(beta^tB-beta^tA+beta^v-beta^u)+256*(beta^b-beta^a) := by
  have H1:=exponent_shift a b 1 (by omega)
  rw [pow_one] at H1
  have H2:=exponent_shift tA b 19 htA
  have Hq : 16*RiisP16Sparse.q^19<8 := by norm_num [RiisP16Sparse.q]
  have H3:=mul_lt_mul_of_pos_right Hq (pow_pos beta_pos b)
  have H4:=pow_le_pow_right₀ beta_ge_one hm
  have H5:=pow_nonneg beta_pos.le tB
  unfold RiisP16Sparse.q at H1
  nlinarith only [H1,H2,H3,H4,H5]

theorem signed_gap (tA tB u v a b : Nat)
    (ha : a≠b) (hm : (a<b→u≤v) ∧ (b<a→v≤u))
    (htA : tA+19≤ max a b) (htB : tB+19≤ max a b) :
    8*beta^(max a b)<
      |16*(beta^tB-beta^tA+term (some v)-term (some u))+256*(term (some b)-term (some a))| := by
  change 8*beta^(max a b)< |16*(beta^tB-beta^tA+beta^v-beta^u)+256*(beta^b-beta^a)|
  rcases lt_or_gt_of_ne ha with h|h
  · rw [max_eq_right h.le] at htA ⊢
    exact (ordered_leading tA tB u v a b h (hm.1 h) htA).trans_le (le_abs_self _)
  · rw [max_eq_left h.le] at htB ⊢
    have H:=ordered_leading tB tA v u b a h (hm.2 h) htB
    have J:=neg_le_abs (16*(beta^tB-beta^tA+beta^v-beta^u)+256*(beta^b-beta^a))
    linarith

theorem both_present_actual (a b : Bits) (n tA tB ra rb : Nat) (sA sB : Option Nat)
    (hn : 80 ≤ n) (ho : ones a n=3) (he : ones b n=3)
    (HA : valid3 a n tA sA (some ra)) (HB : valid3 b n tB sB (some rb)) (hr : ra≠rb) :
    ((1/2 < W p n n a b ↔ mean (lawOf hp hq a n) < mean (lawOf hp hq b n)) ∧
     (W p n n a b < 1/2 ↔ mean (lawOf hp hq b n) < mean (lawOf hp hq a n))) := by
  let M:=max ra rb
  obtain ⟨u,hu,ha,ga,tAu,uar,uz⟩:=some_lead_info a n tA sA _ HA ra rfl
  obtain ⟨v,hv,hb,gb,tBv,vbr,vz⟩:=some_lead_info b n tB sB _ HB rb rfl
  have hra : ra ≤ M := le_max_left _ _
  have hrb : rb ≤ M := le_max_right _ _
  have BA:=some_bounds a n tA sA _ HA ra M rfl hra
  have BB:=some_bounds b n tB sB _ HB rb M rfl hrb
  have HS:=third_S_bound a b n tA tB M sA sB (some ra) (some rb) HA HB BA.1 BB.1 BA.2.1 BB.2.1 BA.2.2 BB.2.2
  have htAu:=(HA.2.2.1 u hu).1
  have htBv:=(HB.2.2.1 v hv).1
  have Hgap := signed_gap tA tB u v ra rb hr ⟨by omega,by omega⟩
    (by change tA+19≤M;omega) (by change tB+19≤M;omega)
  have HV : 8*beta^M < |mean (lawOf hp hq b n)-mean (lawOf hp hq a n)| := by
    rw [three_mean_diff a b n tA tB sA sB (some ra) (some rb) HA HB,hu,hv]
    exact Hgap
  apply actual_leading_order a b n hn (by omega) (by omega) (beta^M) (pow_pos beta_pos _) HS
  linarith [pow_pos beta_pos M]

theorem one_present_actual (a b : Bits) (n tA tB M : Nat) (sA sB rA rB : Option Nat)
    (hn : 80 ≤ n) (ho : ones a n=3) (he : ones b n=3)
    (HA : valid3 a n tA sA rA) (HB : valid3 b n tB sB rB)
    (hr : (rA=none ∧ rB=some M) ∨ (rA=some M ∧ rB=none)) :
    ((1/2 < W p n n a b ↔ mean (lawOf hp hq a n) < mean (lawOf hp hq b n)) ∧
     (W p n n a b < 1/2 ↔ mean (lawOf hp hq b n) < mean (lawOf hp hq a n))) := by
  have Bounds : (tA ≤ M ∧ bounded M sA ∧ bounded M rA) ∧ (tB ≤ M ∧ bounded M sB ∧ bounded M rB) := by
    rcases hr with ⟨hra,hrb⟩|⟨hra,hrb⟩
    · obtain ⟨v,hv,he',hg,htu,huv,huz⟩:=some_lead_info b n tB sB rB HB M hrb
      have E:=bound_small_shape a n tA sA rA HA M (by omega)
      exact ⟨⟨E.1,E.2,by rw [hra];simp [bounded]⟩,some_bounds b n tB sB rB HB M M hrb le_rfl⟩
    · obtain ⟨v,hv,he',hg,htu,huv,huz⟩:=some_lead_info a n tA sA rA HA M hra
      have E:=bound_small_shape b n tB sB rB HB M (by omega)
      exact ⟨some_bounds a n tA sA rA HA M M hra le_rfl,⟨E.1,E.2,by rw [hrb];simp [bounded]⟩⟩
  have HS:=third_S_bound a b n tA tB M sA sB rA rB HA HB Bounds.1.1 Bounds.2.1 Bounds.1.2.1 Bounds.2.2.1 Bounds.1.2.2 Bounds.2.2.2
  have HV : 8*beta^M < |mean (lawOf hp hq b n)-mean (lawOf hp hq a n)| := by
    rw [three_mean_diff a b n tA tB sA sB rA rB HA HB]
    exact one_leading_gap tA tB sA sB rA rB M Bounds.1.1 Bounds.2.1 Bounds.1.2.1 Bounds.2.2.1 hr
  apply actual_leading_order a b n hn (by omega) (by omega) (beta^M) (pow_pos beta_pos _) HS
  linarith [pow_pos beta_pos M]


theorem same_present_actual (a b : Bits) (n tA tB ra : Nat) (sA sB : Option Nat)
    (hn : 80 ≤ n) (ho : ones a n=3) (he : ones b n=3)
    (HA : valid3 a n tA sA (some ra)) (HB : valid3 b n tB sB (some ra)) :
    ((1/2 < W p n n a b ↔ mean (lawOf hp hq a n) < mean (lawOf hp hq b n)) ∧
     (W p n n a b < 1/2 ↔ mean (lawOf hp hq b n) < mean (lawOf hp hq a n))) := by
  obtain ⟨u,hu,ha,ga,tAu,uar,uz⟩:=some_lead_info a n tA sA _ HA ra rfl
  obtain ⟨v,hv,hb,gb,tBv,vbr,vz⟩:=some_lead_info b n tB sB _ HB ra rfl
  have e : u=v := by omega
  subst v
  rw [hu] at HA
  rw [hv] at HB
  have A:=comp_valid _ _ _ _ _ HA
  have B:=comp_valid _ _ _ _ _ HB
  have D:=sameR_simple _ _ _ _ _ _ _ _ _ HA HB rfl
  by_cases H:tA=tB
  · subst tB
    have Htie:=comp_same_ties a b n tA (some u) A B D
    rw [Htie.1,Htie.2]
    simp
  · have HS:=comp_S_bound a b n tA tB (some u) (some u) A B D
    simp [pureRemain,mixedRemain,maxExponent,H,Ne.symm H] at HS
    have H6 : S (lawOf hp hq a n) (lawOf hp hq b n)≤576*beta^(max tA tB) := by nlinarith [pow_nonneg beta_pos.le (max tA tB)]
    have HG:=leading_gap tA tB H
    have HV : beta^(max tA tB)≤|mean (lawOf hp hq b n)-mean (lawOf hp hq a n)| := by
      rw [comp_mean_diff_raw a b n tA tB (some u) (some u) A B D]
      rw [show beta^tB-beta^tA+term (some u)-term (some u)=beta^tB-beta^tA by ring,abs_mul,abs_of_nonneg (by norm_num : (0:Real)≤16)]
      unfold RiisP16Sparse.q at HG
      linarith
    exact actual_leading_order a b n hn (by omega) (by omega) _ (pow_pos beta_pos _) H6 HV

theorem shape_valid3 (w : Bits) (n : Nat) (P : Shape) (H : wordMatches w n 3 P) :
    valid3 w n P.t P.s P.r := by
  have HD:=H.2.2.1
  dsimp only [candidateData] at HD
  refine ⟨H.2.2.2.1,HD.1,?_,?_,?_⟩
  · intro v hv
    exact ⟨HD.2.1 v hv,H.2.2.2.2.1 v hv,(HD.2.2.2 rfl).1 v hv⟩
  · intro r hr
    obtain ⟨s,hs,E,K⟩:=(HD.2.2.2 rfl).2 r hr
    have L:=(HD.2.2.2 rfl).1 s hs
    exact ⟨H.2.2.2.2.2.1 r hr,s,hs,E,by omega⟩
  · intro j
    rw [H.2.2.2.2.2.2 j]
    rfl

theorem present_order (a b : Bits) (n : Nat) (A B : Shape) (hn : 80≤n)
    (HA : wordMatches a n 3 A) (HB : wordMatches b n 3 B) (H : A.r≠none∨B.r≠none) :
    ((1/2 < W p n n a b ↔ mean (lawOf hp hq a n) < mean (lawOf hp hq b n)) ∧
     (W p n n a b < 1/2 ↔ mean (lawOf hp hq b n) < mean (lawOf hp hq a n))) := by
  have VA:=shape_valid3 a n A HA
  have VB:=shape_valid3 b n B HB
  cases hA:A.r with
  | none =>
    cases hB:B.r with
    | none => simp [hA,hB] at H
    | some rb => exact one_present_actual a b n A.t B.t rb A.s B.s A.r B.r hn HA.1 HB.1 VA VB (Or.inl ⟨hA,hB⟩)
  | some ra =>
    cases hB:B.r with
    | none => exact one_present_actual a b n A.t B.t ra A.s B.s A.r B.r hn HA.1 HB.1 VA VB (Or.inr ⟨hA,hB⟩)
    | some rb =>
      rw [hA] at VA
      rw [hB] at VB
      by_cases E:ra=rb
      · rw [←E] at VB
        exact same_present_actual a b n A.t B.t ra A.s B.s hn HA.1 HB.1 VA VB
      · exact both_present_actual a b n A.t B.t ra rb A.s B.s hn HA.1 HB.1 VA VB E

end RiisThreePresentTail80
#print axioms RiisThreePresentTail80.present_order

