import RiisSharperLowCountTailFormal
open Finset
noncomputable section
namespace RiisTwoOneTail237
open RiisUnequal RiisProfile RiisP16Normalization RiisRenewalMean RiisKernelIdentity
open RiisKernelReindex RiisActualUniformKernel RiisActualRank RiisLowCountMeans RiisTwoOneProfile RiisSparseUnscaled RiisTwoOnePair RiisTwoOneTail RiisSharperLowCountTail
set_option maxHeartbeats 2000000
theorem two_one_large_mean_order (a b : Bits) (n : Nat) (hn : 237 ≤ n)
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
    apply RiisActualRank.p16_constant_gate_actual a b n (by omega) (by omega)
    have hsmall:=small_u_two_237 a n hn (by omega)
    have hu : 0 ≤ 2*(n:Real)*coin p a n := mul_nonneg (by positivity) (RiisRenewalMean.coin_pos hp hq a n).le
    have H1 := mul_le_mul_of_nonneg_left HBdd hu
    have H2 := mul_lt_mul_of_pos_right hsmall (pow_pos beta_pos M)
    change 2*(n:Real)*coin p a n*S (lawOf hp hq a n) (lawOf hp hq b n)<_
    nlinarith only [H1,H2,Hmean]

theorem two_one_large_no_triangle (a b c : Bits) (n : Nat) (hn : 237 ≤ n)
    (hA : ones a n=2) (hB : ones b n=2) (hC : ones c n=2) :
    ¬(1/2 < W p n n a b ∧ 1/2 < W p n n b c ∧ 1/2 < W p n n c a) := by
  rintro ⟨H1,H2,H3⟩
  have E1:=(two_one_large_mean_order a b n hn hA hB).1.mp H1
  have E2:=(two_one_large_mean_order b c n hn hB hC).1.mp H2
  have E3:=(two_one_large_mean_order c a n hn hC hA).1.mp H3
  exact (lt_irrefl _ (E1.trans (E2.trans E3)))

end RiisTwoOneTail237



#print axioms RiisTwoOneTail237.two_one_large_mean_order
#print axioms RiisTwoOneTail237.two_one_large_no_triangle


