import Mathlib
import RiisTwoOnePairFormal
import RiisP16ActualRankFormal
import RiisP16ActualMeanFormal
open Finset
open scoped BigOperators
noncomputable section
namespace RiisTwoOneTail
open RiisUnequal RiisProfile RiisP16Normalization RiisRenewalMean RiisKernelIdentity
open RiisKernelReindex RiisActualUniformKernel RiisActualRank RiisLowCountMeans RiisTwoOneProfile RiisSparseUnscaled RiisTwoOnePair
set_option maxHeartbeats 2000000

theorem cross_conditions (a b M : Nat) (s t : Option Nat)
    (HA : ∀ v,s=some v→2*a ≤ v)
    (Hpa : pureRemain a b=some M) (Hmb : mixedRemain t s=some M)
    (HM : M=maxExponent (pureRemain a b) (pureRemain b a) (mixedRemain s t) (mixedRemain t s)) :
    a=M ∧ s=none ∧ t=some M := by
  have Hab : a≠b := fun H=>by simp [pureRemain,H] at Hpa
  have Hts : t≠s := fun H=>by simp [mixedRemain,H] at Hmb
  have Ha : a=M := by simpa [pureRemain,Hab] using Hpa
  have Ht : t=some M := by simpa [mixedRemain,Hts] using Hmb
  have Hbound := max_bounded (pureRemain a b) (pureRemain b a) (mixedRemain s t) (mixedRemain t s)
  rw [←HM] at Hbound
  have Hb : b ≤ M := Hbound.2.1 b (by simp [pureRemain,Ne.symm Hab])
  have hM : 0 < M := by omega
  refine ⟨Ha,?_,Ht⟩
  cases s with
  | none => rfl
  | some v =>
    have Hv : 2*a ≤ v := HA v rfl
    have Hmv : v ≤ M := Hbound.2.2.1 v (by simp [mixedRemain,Ne.symm Hts])
    omega

theorem score_reindex (a b : Bits) (n : Nat) (hn : 0 < n) :
    score (lawOf hp hq a n) (lawOf hp hq b n) n n =
    ∑ j∈range (n+1), (RiisP16ActualMean.val b n j-RiisP16ActualMean.val a n j)*
      G (lawOf hp hq a n) (lawOf hp hq b n) j := by
  rw [source_score_identity _ _ hn (RiisRenewalMean.coin_pos hp hq a n) (RiisRenewalMean.coin_pos hp hq b n)]
  rw [sum_range_succ',RiisP16ActualMean.val_zero,RiisP16ActualMean.val_zero,sub_self,zero_mul,add_zero]
  rw [←sum_range_reflect]
  apply sum_congr rfl
  intro i hi
  have hi' := mem_range.mp hi
  have hd : n-1-i < n := by omega
  rw [←RiisCatalogActual.val_h a n (n-1-i) hd,←RiisCatalogActual.val_h b n (n-1-i) hd,show n-(n-1-i)=i+1 by omega]

theorem weighted_mixed_single (M n : Nat) (f : Nat→Real) (H : M+1 ≤ n) :
    ∑ j∈range (n+1),mixed (some M) j*f j=16*beta^M*f (M+1) := by
  unfold mixed
  rw [sum_eq_single (M+1)]
  · simp
  · intro j hj hne
    simp [hne]
  · intro Hnot
    exact False.elim (Hnot (mem_range.mpr (by omega)))

theorem weighted_pure_bound (M n : Nat) (f : Nat→Real) (HM : M ≤ n)
    (hmono : ∀ j ≤ M,f j ≤ f (M+1)) :
    (∑ j∈range (n+1),pure M j*f j) ≤ 16*(beta^M-1)*f (M+1) := by
  calc
    _ ≤ ∑ j∈range (n+1),pure M j*f (M+1) := by
      apply sum_le_sum
      intro j hj
      by_cases H : 0 < j ∧ j ≤ M
      · exact mul_le_mul_of_nonneg_left (hmono j H.2) (pure_nonneg _ _)
      · simp [RiisTwoOneProfile.pure,H]
    _ = _ := by rw [←sum_mul,pure_sum M n HM]

/-- Direct maximal cross-type cancellation. A has only a pure chain up to M,
    B has a one-one border at length M+1 (and an arbitrary pure chain). The
    higher-location mixed mass dominates the entire opposite pure chain. -/
theorem cross_wins (a b : Bits) (n M t : Nat)
    (HA : valid a n M none) (HB : valid b n t (some M))
    (ho : ones a n=2) (he : ones b n=2) :
    1/2 < W p n n a b ∧ mean (lawOf hp hq a n) < mean (lawOf hp hq b n) := by
  let A:=lawOf hp hq a n
  let B:=lawOf hp hq b n
  have HnM : M+1 < n := (HB.2.1 M rfl).2
  have hn : 0 < n := by omega
  have Hmono : Antitone A.mass := RiisRenewalMonotonic.mass_antitone hp.le hq.le a n
  have Hpos := (P16.actual_uniform a b n (by omega) (by omega)).1
  have Hmon (i j : Nat) (hij : i ≤ j) (hj : j ≤ n) : G A B i ≤ G A B j :=
    G_mono_bounded A B Hmono i j hij hj
  have HGpos (j : Nat) (hj : j ≤ n) : 0 < G A B j :=
    Hpos.trans_le (Hmon 0 j (Nat.zero_le _) hj)
  -- Keep mixed component bundled to use the single-support summation lemma.
  have Hscore' : score A B n n =
      (∑ j∈range (n+1),pure t j*G A B j)-
      (∑ j∈range (n+1),pure M j*G A B j)+
      ∑ j∈range (n+1),mixed (some M) j*G A B j := by
    rw [score_reindex a b n hn]
    simp_rw [val_diff a b n M t none (some M) HA HB,add_mul,sub_mul]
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
  · rw [two_mean a n M none HA,two_mean b n t (some M) HB]
    simp only [term,mul_zero,add_zero]
    have Hβ : 1 ≤ beta^t := one_le_pow₀ beta_ge_one
    linarith


theorem same_two_shape_ties (a b : Bits) (n t : Nat) (s : Option Nat)
    (HA : valid a n t s) (HB : valid b n t s) (ho : ones a n=2) :
    W p n n a b=1/2 ∧ mean (lawOf hp hq a n)=mean (lawOf hp hq b n) := by
  have hn : 0 < n := by have:=ones_le a n;omega
  have Hscore := score_reindex a b n hn
  simp_rw [val_diff a b n t t s s HA HB,sub_self,add_zero,zero_mul,sum_const_zero] at Hscore
  have HW:=score_half_unequal hp hq n n a b
  rw [Hscore] at HW
  exact ⟨by linarith,by rw [two_mean _ _ _ _ HA,two_mean _ _ _ _ HB]⟩

theorem two_one_large_mean_order (a b : Bits) (n : Nat) (hn : 260 ≤ n)
    (hA : ones a n=2) (hB : ones b n=2) :
    ((1/2 < W p n n a b ↔ mean (lawOf hp hq a n) < mean (lawOf hp hq b n)) ∧
     (W p n n a b < 1/2 ↔ mean (lawOf hp hq b n) < mean (lawOf hp hq a n))) := by
  obtain ⟨tA,sA,HA⟩:=has_shape a n hA
  obtain ⟨tB,sB,HB⟩:=has_shape b n hB
  by_cases Hsame : tA=tB ∧ sA=sB
  · rw [←Hsame.1,←Hsame.2] at HB
    have Htie := same_two_shape_ties a b n tA sA HA HB hA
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
    · have HC := cross_conditions tA tB M sA sB (fun v hv=>(HA.2.1 v hv).1) Hp Hm rfl
      rw [HC.1,HC.2.1] at HA
      rw [HC.2.2] at HB
      have Hwin:=cross_wins a b n M tB HA HB hA hB
      exact ⟨⟨fun _=>Hwin.2,fun _=>Hwin.1⟩,⟨fun H=>by linarith [Hwin.1],fun H=>by linarith [Hwin.2]⟩⟩
    · have HM : M=maxExponent pb pa mb ma := by unfold M maxExponent;ac_rfl
      have HC:=cross_conditions tB tA M sB sA (fun v hv=>(HB.2.1 v hv).1) Hp Hm HM
      rw [HC.1,HC.2.1] at HB
      rw [HC.2.2] at HA
      have Hwin:=cross_wins b a n M tA HB HA hB hA
      have Hswap:=score_swap (lawOf hp hq a n) (lawOf hp hq b n) n n
      rw [score_half_unequal hp hq,score_half_unequal hp hq] at Hswap
      have Hlose : W p n n a b < 1/2 := by linarith [Hwin.1]
      exact ⟨⟨fun H=>by linarith,fun H=>by linarith [Hwin.2]⟩,⟨fun _=>Hwin.2,fun _=>Hlose⟩⟩
  · have HBdd := S_bound a b n tA tB sA sB HA HB
    have Hd : tA≠tB ∨ sA≠sB := by tauto
    have Hgap := no_cross_gap tA tB sA sB Hd Hcross
    have Hmean : 16*RiisP16Sparse.c*beta^M < |mean (lawOf hp hq b n)-mean (lawOf hp hq a n)| := by
      rw [mean_diff a b n tA tB sA sB HA HB,abs_mul,abs_of_nonneg (by norm_num : (0:Real) ≤ 16)]
      change 16*RiisP16Sparse.c*beta^M < 16*|term pb+term mb-term pa-term ma|
      rw [mul_assoc]
      exact mul_lt_mul_of_pos_left Hgap (by norm_num)
    exact RiisP16LowCountTail.sparse_tail_actual a b n hn (by omega) (by omega) (beta^M)
      (pow_pos beta_pos _) HBdd Hmean

theorem two_one_large_no_triangle (a b c : Bits) (n : Nat) (hn : 260 ≤ n)
    (hA : ones a n=2) (hB : ones b n=2) (hC : ones c n=2) :
    ¬(1/2 < W p n n a b ∧ 1/2 < W p n n b c ∧ 1/2 < W p n n c a) := by
  rintro ⟨H1,H2,H3⟩
  have E1:=(two_one_large_mean_order a b n hn hA hB).1.mp H1
  have E2:=(two_one_large_mean_order b c n hn hB hC).1.mp H2
  have E3:=(two_one_large_mean_order c a n hn hC hA).1.mp H3
  exact (lt_irrefl _ (E1.trans (E2.trans E3)))

end RiisTwoOneTail
#print axioms RiisTwoOneTail.cross_conditions
#print axioms RiisTwoOneTail.cross_wins

#print axioms RiisTwoOneTail.two_one_large_mean_order
#print axioms RiisTwoOneTail.two_one_large_no_triangle

