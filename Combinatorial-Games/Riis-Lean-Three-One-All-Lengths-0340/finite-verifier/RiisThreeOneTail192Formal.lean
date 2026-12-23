import Mathlib
import RiisThreeOnePairFormal
import RiisSharperLowCountTailFormal
open Finset
noncomputable section
namespace RiisThreeOneTail192
open RiisUnequal RiisProfile RiisP16Normalization RiisRenewalMean RiisActualRank RiisLowCountMeans
open RiisTwoOneProfile RiisSparseUnscaled RiisThreeOneProfile RiisThreeOnePair RiisTwoComponentTail RiisThreeLeadingGap RiisSharperLowCountTail
set_option maxHeartbeats 2000000

theorem some_lead_info (w : Bits) (n t : Nat) (s r : Option Nat)
    (H : valid3 w n t s r) (v : Nat) (hv : r=some v) :
    ∃ u,s=some u ∧ 2*v=(n-3)+u ∧ n-3 ≤ 4*(v-u) ∧ t ≤ u ∧ u ≤ v ∧ 2*u ≤ n-3 := by
  obtain ⟨u,hu,he,hgap⟩:=(H.2.2.2.1 v hv).2
  have K := H.2.2.1 u hu
  exact ⟨u,hu,he,hgap,by omega,by omega,K.2.2⟩

theorem bound_small_shape (w : Bits) (n t : Nat) (s r : Option Nat)
    (H : valid3 w n t s r) (M : Nat) (HM : n-3 ≤ 2*M) :
    t ≤ M ∧ bounded M s := by
  constructor
  · have K := H.2.1
    omega
  · intro u hu
    have K:=(H.2.2.1 u hu).2.2
    omega

theorem some_bounds (w : Bits) (n t : Nat) (s r : Option Nat) (H : valid3 w n t s r)
    (v M : Nat) (hv : r=some v) (hM : v ≤ M) :
    t ≤ M ∧ bounded M s ∧ bounded M r := by
  obtain ⟨u,hu,he,hg,htu,huv,huz⟩:=some_lead_info w n t s r H v hv
  refine ⟨by omega,?_,?_⟩
  · intro x hx
    have E:=Option.some.inj (hu.symm.trans hx)
    omega
  · intro x hx
    have E:=Option.some.inj (hv.symm.trans hx)
    omega

theorem both_present_actual (a b : Bits) (n tA tB ra rb : Nat) (sA sB : Option Nat)
    (hn : 192 ≤ n) (ho : ones a n=3) (he : ones b n=3)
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
  have Hgap := both_leading_gap_47 tA tB u v ra rb hr (by change tA+47 ≤ M;omega) (by change tB+47 ≤ M;omega)
    (by change u+47 ≤ M;omega) (by change v+47 ≤ M;omega)
  have HV : 8*beta^M < |mean (lawOf hp hq b n)-mean (lawOf hp hq a n)| := by
    rw [three_mean_diff a b n tA tB sA sB (some ra) (some rb) HA HB,hu,hv]
    exact Hgap
  exact actual_leading_order_192 a b n hn (by omega) (by omega) (beta^M) (pow_pos beta_pos _) HS HV

theorem one_present_actual (a b : Bits) (n tA tB M : Nat) (sA sB rA rB : Option Nat)
    (hn : 192 ≤ n) (ho : ones a n=3) (he : ones b n=3)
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
  exact actual_leading_order_192 a b n hn (by omega) (by omega) (beta^M) (pow_pos beta_pos _) HS HV

theorem three_one_large_mean_order (a b : Bits) (n : Nat) (hn : 192 ≤ n)
    (hA : ones a n=3) (hB : ones b n=3) :
    ((1/2 < W p n n a b ↔ mean (lawOf hp hq a n) < mean (lawOf hp hq b n)) ∧
     (W p n n a b < 1/2 ↔ mean (lawOf hp hq b n) < mean (lawOf hp hq a n))) := by
  obtain ⟨tA,sA,rA,HA⟩:=has_shape_three a n hA
  obtain ⟨tB,sB,rB,HB⟩:=has_shape_three b n hB
  by_cases H : rA=rB
  · exact simple_mean_order_small_u a b n tA tB sA sB (small_u_three_192 a n hn (by omega)) (by omega) (by omega)
      (comp_valid _ _ _ _ _ HA) (comp_valid _ _ _ _ _ HB) (sameR_simple _ _ _ _ _ _ _ _ _ HA HB H)
  · cases rA with
    | none =>
      cases rB with
      | none => exact False.elim (H rfl)
      | some b0 => exact one_present_actual a b n tA tB b0 sA sB none (some b0) hn hA hB HA HB (Or.inl ⟨rfl,rfl⟩)
    | some a0 =>
      cases rB with
      | none => exact one_present_actual a b n tA tB a0 sA sB (some a0) none hn hA hB HA HB (Or.inr ⟨rfl,rfl⟩)
      | some b0 =>
        exact both_present_actual a b n tA tB a0 b0 sA sB hn hA hB HA HB (fun E=>H (congrArg some E))

theorem three_one_large_no_triangle (a b c : Bits) (n : Nat) (hn : 192 ≤ n)
    (hA : ones a n=3) (hB : ones b n=3) (hC : ones c n=3) :
    ¬(1/2 < W p n n a b ∧ 1/2 < W p n n b c ∧ 1/2 < W p n n c a) := by
  rintro ⟨H1,H2,H3⟩
  have E1:=(three_one_large_mean_order a b n hn hA hB).1.mp H1
  have E2:=(three_one_large_mean_order b c n hn hB hC).1.mp H2
  have E3:=(three_one_large_mean_order c a n hn hC hA).1.mp H3
  exact (lt_irrefl _ (E1.trans (E2.trans E3)))

end RiisThreeOneTail192
#print axioms RiisThreeOneTail192.three_one_large_mean_order
#print axioms RiisThreeOneTail192.three_one_large_no_triangle

