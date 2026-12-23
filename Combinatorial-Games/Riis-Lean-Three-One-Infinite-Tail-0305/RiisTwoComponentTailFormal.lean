import Mathlib
import RiisTwoOneTailFormal
open Finset
open scoped BigOperators
noncomputable section
namespace RiisTwoComponentTail
open RiisUnequal RiisProfile RiisP16Normalization RiisRenewalMean RiisKernelIdentity
open RiisKernelReindex RiisActualUniformKernel RiisActualRank RiisLowCountMeans
open RiisTwoOneProfile RiisSparseUnscaled RiisTwoOnePair RiisTwoOneTail
set_option maxHeartbeats 2000000

def pairDiff (a b : Bits) (n tA tB : Nat) (sA sB : Option Nat) : Prop :=
  ∀ j, RiisP16ActualMean.val b n j-RiisP16ActualMean.val a n j =
    (pure tB j-pure tA j)+(mixed sB j-mixed sA j)

def compValid (n t : Nat) (s : Option Nat) : Prop :=
  t < n ∧ (∀ v,s=some v→2*t ≤ v ∧ v+1 < n)

theorem pairDiff_swap (a b : Bits) (n tA tB : Nat) (sA sB : Option Nat)
    (H : pairDiff a b n tA tB sA sB) : pairDiff b a n tB tA sB sA := by
  intro j
  linarith [H j]

theorem comp_S_bound (a b : Bits) (n tA tB : Nat) (sA sB : Option Nat)
    (HA : compValid n tA sA) (HB : compValid n tB sB) (HD : pairDiff a b n tA tB sA sB) :
    let M:=maxExponent (pureRemain tA tB) (pureRemain tB tA) (mixedRemain sA sB) (mixedRemain sB sA)
    S (lawOf hp hq a n) (lawOf hp hq b n) ≤ 64*beta^M := by
  dsimp only
  let M:=maxExponent (pureRemain tA tB) (pureRemain tB tA) (mixedRemain sA sB) (mixedRemain sB sA)
  have Hbound:=max_bounded (pureRemain tA tB) (pureRemain tB tA) (mixedRemain sA sB) (mixedRemain sB sA)
  have Hp:=pure_L1_bound tA tB n M HA.1.le HB.1.le Hbound.1 Hbound.2.1
  have Hm:=mixed_L1_bound sA sB n M (fun v hv=>(HA.2 v hv).2.le) (fun v hv=>(HB.2 v hv).2.le) Hbound.2.2.1 Hbound.2.2.2
  have E : S (lawOf hp hq a n) (lawOf hp hq b n) ≤ L1pure tA tB n+L1mixed sA sB n := by
    rw [mass_reindex]
    unfold pairDiff at HD
    simp_rw [HD]
    unfold L1pure L1mixed
    rw [←sum_add_distrib]
    exact sum_le_sum (fun j _=>abs_add_le _ _)
  linarith

theorem comp_mean_diff_raw (a b : Bits) (n tA tB : Nat) (sA sB : Option Nat)
    (HA : compValid n tA sA) (HB : compValid n tB sB) (HD : pairDiff a b n tA tB sA sB) :
    mean (lawOf hp hq b n)-mean (lawOf hp hq a n)=16*(beta^tB-beta^tA+term sB-term sA) := by
  rw [mean_reindex,mean_reindex,←sum_sub_distrib]
  unfold pairDiff at HD
  simp_rw [HD,sum_add_distrib,sum_sub_distrib]
  rw [pure_sum tA n HA.1.le,pure_sum tB n HB.1.le]
  rw [mixed_sum sA n (fun v hv=>(HA.2 v hv).2.le),mixed_sum sB n (fun v hv=>(HB.2 v hv).2.le),powTerm_eq_term,powTerm_eq_term]
  ring

theorem comp_mean_diff (a b : Bits) (n tA tB : Nat) (sA sB : Option Nat)
    (HA : compValid n tA sA) (HB : compValid n tB sB) (HD : pairDiff a b n tA tB sA sB) :
    mean (lawOf hp hq b n)-mean (lawOf hp hq a n)=
      16*(term (pureRemain tB tA)+term (mixedRemain sB sA)-
          term (pureRemain tA tB)-term (mixedRemain sA sB)) := by
  rw [comp_mean_diff_raw a b n tA tB sA sB HA HB HD]
  have H1 := pure_remain_difference tA tB
  have H2 := mixed_remain_difference sA sB
  linarith

theorem comp_cross_wins (a b : Bits) (n M t : Nat)
    (HA : compValid n M none) (HB : compValid n t (some M))
    (HD : pairDiff a b n M t none (some M))
    (ho : 2 ≤ ones a n) (he : ones a n=ones b n) :
    1/2 < W p n n a b ∧ mean (lawOf hp hq a n) < mean (lawOf hp hq b n) := by
  let A:=lawOf hp hq a n
  let B:=lawOf hp hq b n
  have HnM : M+1 < n := (HB.2 M rfl).2
  have hn : 0 < n := by omega
  have Hmono : Antitone A.mass := RiisRenewalMonotonic.mass_antitone hp.le hq.le a n
  have Hpos := (P16.actual_uniform a b n ho he).1
  have Hmon (i j : Nat) (hij : i ≤ j) (hj : j ≤ n) : G A B i ≤ G A B j :=
    G_mono_bounded A B Hmono i j hij hj
  have HGpos (j : Nat) (hj : j ≤ n) : 0 < G A B j :=
    Hpos.trans_le (Hmon 0 j (Nat.zero_le _) hj)
  have Hscore' : score A B n n =
      (∑ j∈range (n+1),pure t j*G A B j)-
      (∑ j∈range (n+1),pure M j*G A B j)+
      ∑ j∈range (n+1),mixed (some M) j*G A B j := by
    rw [score_reindex a b n hn]
    unfold pairDiff at HD
    simp_rw [HD,add_mul,sub_mul]
    have Hnone (j:Nat) : mixed none j=0 := rfl
    simp only [Hnone,zero_mul,sub_zero]
    rw [sum_add_distrib,sum_sub_distrib]
  have HpA := weighted_pure_bound M n (G A B) (by omega) (fun j hj=>Hmon j (M+1) (by omega) (by omega))
  have HpB : 0≤∑ j∈range (n+1),pure t j*G A B j := by
    apply sum_nonneg
    intro j hj
    exact mul_nonneg (pure_nonneg _ _) (HGpos j (by have := mem_range.mp hj;omega)).le
  rw [weighted_mixed_single M n (G A B) HnM.le] at Hscore'
  have Hstrict : 0 < score A B n n := by
    have HG := HGpos (M+1) HnM.le
    linarith
  have HW := score_half_unequal hp hq n n a b
  change score A B n n=2*W p n n a b-1 at HW
  constructor
  · linarith
  · apply sub_pos.mp
    rw [comp_mean_diff_raw a b n M t none (some M) HA HB HD]
    simp only [term,sub_zero]
    exact mul_pos (by norm_num) (by rw [sub_add_cancel];exact pow_pos beta_pos _)

theorem comp_same_ties (a b : Bits) (n t : Nat) (s : Option Nat)
    (HA : compValid n t s) (HB : compValid n t s) (HD : pairDiff a b n t t s s) :
    W p n n a b=1/2 ∧ mean (lawOf hp hq a n)=mean (lawOf hp hq b n) := by
  have hn : 0 < n := by have := HA.1;omega
  have Hscore := score_reindex a b n hn
  unfold pairDiff at HD
  simp_rw [HD,sub_self,add_zero,zero_mul,sum_const_zero] at Hscore
  have HW:=score_half_unequal hp hq n n a b
  rw [Hscore] at HW
  have E := comp_mean_diff_raw a b n t t s s HA HB HD
  constructor <;> linarith

theorem simple_large_mean_order (a b : Bits) (n tA tB : Nat) (sA sB : Option Nat)
    (hn : 260 ≤ n) (hA : 2 ≤ ones a n) (he : ones a n=ones b n)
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
    exact RiisP16LowCountTail.sparse_tail_actual a b n hn hA he (beta^M)
      (pow_pos beta_pos _) HBdd Hmean

end RiisTwoComponentTail
#print axioms RiisTwoComponentTail.simple_large_mean_order

