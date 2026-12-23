import Mathlib
import RiisTwoComponentTailFormal
import RiisThreeLeadingGapFormal
open Finset
noncomputable section
namespace RiisSharperLowCountTail
open RiisUnequal RiisProfile RiisP16Normalization RiisRenewalMean RiisActualRank
open RiisLowCountMeans RiisTwoOneProfile RiisSparseUnscaled RiisTwoOnePair RiisTwoOneTail RiisTwoComponentTail
open RiisThreeLeadingGap

theorem small_u_two_237 (w : Bits) (n : Nat) (hn : 237 ≤ n) (ho : 2 ≤ ones w n) :
    128*(n:Real)*coin p w n < 16*RiisP16Sparse.c := by
  have H := RiisP16Tail.nu_monotone 235 2 (n-ones w n) (ones w n) (by omega) (by rw [Nat.sub_add_cancel (ones_le w n)];omega) ho
  rw [Nat.sub_add_cancel (ones_le w n)] at H
  rw [P16.coin_u]
  have C : 128*(237:Real)*RiisP16Tail.u 235 2 < 16*RiisP16Sparse.c := by norm_num [RiisP16Tail.u,RiisP16Sparse.c]
  norm_num at H
  nlinarith

theorem small_u_three_192 (w : Bits) (n : Nat) (hn : 192 ≤ n) (ho : 3 ≤ ones w n) :
    128*(n:Real)*coin p w n < 16*RiisP16Sparse.c := by
  have H := RiisP16Tail.nu_monotone 189 3 (n-ones w n) (ones w n) (by omega) (by rw [Nat.sub_add_cancel (ones_le w n)];omega) ho
  rw [Nat.sub_add_cancel (ones_le w n)] at H
  rw [P16.coin_u]
  have C : 128*(192:Real)*RiisP16Tail.u 189 3 < 16*RiisP16Sparse.c := by norm_num [RiisP16Tail.u,RiisP16Sparse.c]
  norm_num at H
  nlinarith

theorem small_u_three_leading_192 (w : Bits) (n : Nat) (hn : 192 ≤ n) (ho : 3 ≤ ones w n) :
    2*(n:Real)*coin p w n*576 < 8 := by
  have H := RiisP16Tail.nu_monotone 189 3 (n-ones w n) (ones w n) (by omega) (by rw [Nat.sub_add_cancel (ones_le w n)];omega) ho
  rw [Nat.sub_add_cancel (ones_le w n)] at H
  rw [P16.coin_u]
  have C : 2*(192:Real)*RiisP16Tail.u 189 3*576 < 8 := by norm_num [RiisP16Tail.u]
  norm_num at H
  nlinarith

theorem simple_mean_order_small_u (a b : Bits) (n tA tB : Nat) (sA sB : Option Nat)
    (hsmall : 128*(n:Real)*coin p a n < 16*RiisP16Sparse.c) (hA : 2 ≤ ones a n) (he : ones a n=ones b n)
    (HA : compValid n tA sA) (HB : compValid n tB sB) (HD : pairDiff a b n tA tB sA sB) :
    ((1/2 < W p n n a b ↔ mean (lawOf hp hq a n) < mean (lawOf hp hq b n)) ∧
     (W p n n a b < 1/2 ↔ mean (lawOf hp hq b n) < mean (lawOf hp hq a n))) := by
  by_cases Hsame : tA=tB ∧ sA=sB
  · rw [←Hsame.1,←Hsame.2] at HB HD
    have Htie := comp_same_ties a b n tA sA HA HB HD
    rw [Htie.1,Htie.2]
    simp
  let pa:=pureRemain tA tB
  let pb:=pureRemain tB tA
  let ma:=mixedRemain sA sB
  let mb:=mixedRemain sB sA
  let M:=maxExponent pa pb ma mb
  by_cases Hcross : crossMaximum pa pb ma mb
  · change (pa=some M ∧ mb=some M) ∨ (pb=some M ∧ ma=some M) at Hcross
    rcases Hcross with ⟨Hp,Hm⟩|⟨Hp,Hm⟩
    · have HC := cross_conditions tA tB M sA sB (fun v hv=>(HA.2 v hv).1) Hp Hm rfl
      rw [HC.1,HC.2.1] at HA HD
      rw [HC.2.2] at HB HD
      have Hwin:=comp_cross_wins a b n M tB HA HB HD hA he
      exact ⟨⟨fun _=>Hwin.2,fun _=>Hwin.1⟩,⟨fun H=>by linarith [Hwin.1],fun H=>by linarith [Hwin.2]⟩⟩
    · have HM : M=maxExponent pb pa mb ma := by unfold M maxExponent;ac_rfl
      have HC:=cross_conditions tB tA M sB sA (fun v hv=>(HB.2 v hv).1) Hp Hm HM
      rw [HC.1,HC.2.1] at HB HD
      rw [HC.2.2] at HA HD
      have Hwin:=comp_cross_wins b a n M tA HB HA (pairDiff_swap _ _ _ _ _ _ _ HD) (he ▸ hA) he.symm
      have Hswap:=score_swap (lawOf hp hq a n) (lawOf hp hq b n) n n
      rw [score_half_unequal hp hq,score_half_unequal hp hq] at Hswap
      have Hlose : W p n n a b < 1/2 := by linarith [Hwin.1]
      exact ⟨⟨fun H=>by linarith,fun H=>by linarith [Hwin.2]⟩,⟨fun _=>Hwin.2,fun _=>Hlose⟩⟩
  · have HBdd := comp_S_bound a b n tA tB sA sB HA HB HD
    have Hd : tA≠tB ∨ sA≠sB := by tauto
    have Hgap := no_cross_gap tA tB sA sB Hd Hcross
    have Hmean : 16*RiisP16Sparse.c*beta^M < |mean (lawOf hp hq b n)-mean (lawOf hp hq a n)| := by
      rw [comp_mean_diff a b n tA tB sA sB HA HB HD,abs_mul,abs_of_nonneg (by norm_num : (0:Real) ≤ 16)]
      change 16*RiisP16Sparse.c*beta^M < 16*|term pb+term mb-term pa-term ma|
      rw [mul_assoc]
      exact mul_lt_mul_of_pos_left Hgap (by norm_num)
    apply RiisActualRank.p16_constant_gate_actual a b n hA he
    have hu : 0 ≤ 2*(n:Real)*coin p a n := mul_nonneg (by positivity) (RiisRenewalMean.coin_pos hp hq a n).le
    have H1 := mul_le_mul_of_nonneg_left HBdd hu
    have H2 := mul_lt_mul_of_pos_right hsmall (pow_pos beta_pos M)
    change 2*(n:Real)*coin p a n*S (lawOf hp hq a n) (lawOf hp hq b n)<_
    nlinarith only [H1,H2,Hmean]


theorem both_leading_gap_47 (tA tB u v a b : Nat)
    (ha : a≠b) (htA : tA+47 ≤ max a b) (htB : tB+47 ≤ max a b)
    (hsA : u+47 ≤ max a b) (hsB : v+47 ≤ max a b) :
    8*beta^(max a b)<
      |16*(beta^tB-beta^tA+term (some v)-term (some u))+256*(term (some b)-term (some a))| := by
  let M:=max a b
  let L:=256*(beta^b-beta^a)
  let U:=16*(beta^tB-beta^tA+beta^v-beta^u)
  have Hlead:=leading_gap a b ha
  have H16 : 16*beta^M ≤ |L| := by
    unfold L
    rw [abs_mul,abs_of_nonneg (by norm_num : (0:Real) ≤ 256)]
    have E:=mul_le_mul_of_nonneg_left Hlead (by norm_num : (0:Real) ≤ 256)
    change 256*((1-RiisP16Sparse.q)*beta^M)≤_ at E
    norm_num [RiisP16Sparse.q] at E
    linarith
  have HU:=lower_abs_bound tA tB (some u) (some v) (exponent_shift tA M 47 htA) (exponent_shift tB M 47 htB)
    (exponent_shift u M 47 hsA) (exponent_shift v M 47 hsB)
  change |U|≤64*(RiisP16Sparse.q^47*beta^M) at HU
  have Hq : 64*(RiisP16Sparse.q^47) < 8 := by norm_num [RiisP16Sparse.q]
  have HU8 : |U|<8*beta^M := by
    have E:=mul_lt_mul_of_pos_right Hq (pow_pos beta_pos M)
    linarith
  have Hrev:=abs_reverse L U
  change 8*beta^M < |U+L|
  linarith


theorem actual_leading_order_192 (a b : Bits) (n : Nat) (hn : 192 ≤ n) (hA : 3 ≤ ones a n) (he : ones a n=ones b n)
    (M : Real) (hM : 0 < M)
    (hS : S (lawOf hp hq a n) (lawOf hp hq b n) ≤ 576*M)
    (hV : 8*M < |mean (lawOf hp hq b n)-mean (lawOf hp hq a n)|) :
    (1/2 < W p n n a b ↔ mean (lawOf hp hq a n) < mean (lawOf hp hq b n)) ∧
    (W p n n a b < 1/2 ↔ mean (lawOf hp hq b n) < mean (lawOf hp hq a n)) := by
  apply RiisActualRank.p16_constant_gate_actual a b n (by omega) he
  have H:=small_u_three_leading_192 a n hn hA
  have hu : 0 ≤ 2*(n:Real)*coin p a n := mul_nonneg (by positivity) (RiisRenewalMean.coin_pos hp hq a n).le
  have H1 := mul_le_mul_of_nonneg_left hS hu
  have H2 := mul_lt_mul_of_pos_right H hM
  change 2*(n:Real)*coin p a n*S (lawOf hp hq a n) (lawOf hp hq b n)<_
  nlinarith only [H1,H2,hV]

end RiisSharperLowCountTail
#print axioms RiisSharperLowCountTail.simple_mean_order_small_u
#print axioms RiisSharperLowCountTail.both_leading_gap_47

