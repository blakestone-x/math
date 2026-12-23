import Mathlib
import RiisP16RankAssemblyFormal
import RiisBorderDescriptorCapsFormal
import RiisP16ActualMeanFormal
import RiisRenewalRaceLowerFormal
import RiisDescriptorCoverageFormal
/-! Direct p=1/16 mixed-composition comparison and the only exceptional
    zero/one-count range. Does not depend on a source mixed-count theorem. -/
noncomputable section
open Finset
open scoped BigOperators
namespace RiisP16Composition
open RiisUnequal RiisKernelIdentity RiisRenewalMean RiisRenewalRaceLower RiisRenewalMonotonic
open RiisP16Normalization RiisProfile RiisBorderCounts RiisBorderPeriods RiisBorderGeometry
set_option maxHeartbeats 2000000

theorem full_mass_le (w : Bits) (n i : Nat) : full (lawOf hp hq w n) i ≤ coin p w n := by
  unfold full delayed
  split
  · exact mass_le_coin hp.le hq.le w n _
  · exact (RiisRenewalMean.coin_pos hp hq w n).le

theorem full_weighted_summable {n : Nat} (A : Law n) (hu : 0 < A.prob) :
    Summable (fun i:Nat=>(i:Real)*full A i) := by
  let H (i j : Nat) := if i < j then full A j else 0
  have Hpos : 0 ≤ Function.uncurry H := by rintro ⟨i,j⟩;dsimp [H,Function.uncurry];split <;> first | exact full_nonneg A _ | exact le_rfl
  have HS : Summable (Function.uncurry H) := by
    rw [summable_prod_of_nonneg Hpos]
    constructor
    · intro i; exact tail_indicator_summable A i
    · change Summable (fun i=>∑' j,H i j)
      have he (i : Nat) : (∑' j,H i j)=tail (full A) i := (tail_indicator A i).symm
      simp_rw [he]
      exact tail_summable A hu
  have HT : Summable (fun st:Nat×Nat=> H st.2 st.1) := (Equiv.prodComm Nat Nat).summable_iff.mpr HS
  have HTpos : 0 ≤ (fun st:Nat×Nat=> H st.2 st.1) := by rintro ⟨i,j⟩;exact Hpos (j,i)
  have HS' := (summable_prod_of_nonneg HTpos).1 HT
  have Hj (j : Nat) : (∑' i,H i j)=(j:Real)*full A j := by
    have Hzero (i : Nat) : H (i+j) j=0 := by simp [H,show ¬i+j < j by omega]
    have hs : Summable (fun i=> H i j) := HS'.1 j
    rw [← hs.sum_add_tsum_nat_add j]
    simp_rw [Hzero,tsum_zero,add_zero]
    calc
      _ = ∑ i∈range j,full A j := by apply sum_congr rfl; intro i hi; simp [H,mem_range.mp hi]
      _ = _ := by simp [nsmul_eq_mul]
  convert HS'.2 using 1
  funext j
  exact (Hj j).symm

theorem cdf_bound_word (w : Bits) (n i : Nat) (hn : 0 < n) :
    cdf (full (lawOf hp hq w n)) i ≤ (i:Real)*coin p w n := by
  unfold cdf
  rw [sum_range_succ',full_zero _ 0 hn,add_zero]
  calc
    _ ≤ ∑ j∈range i,coin p w n := sum_le_sum (fun j hj=>full_mass_le w n (j+1))
    _ = _ := by simp [nsmul_eq_mul]

theorem prefix_bound_word (w : Bits) (n i : Nat) :
    prefixSum (full (lawOf hp hq w n)) i ≤ (i:Real)*coin p w n := by
  unfold prefixSum
  exact (sum_le_sum (fun j hj=>full_mass_le w n j)).trans_eq (by simp [nsmul_eq_mul])

/-- A union-probability comparison: if u_B μ_A < 1/2 then A wins strictly. -/
theorem score_lower_word (a b : Bits) (n : Nat) (hn : 0 < n) :
    1-2*coin p b n*mean (lawOf hp hq a n) ≤ score (lawOf hp hq a n) (lawOf hp hq b n) n n := by
  let A:=lawOf hp hq a n
  let B:=lawOf hp hq b n
  have hu : 0 < A.prob := RiisRenewalMean.coin_pos hp hq a n
  have HS := full_weighted_summable A hu
  have Hterm : ∀ i,full A i*(1-2*coin p b n*(i:Real)) ≤ full A i*expectation B i := by
    intro i
    apply mul_le_mul_of_nonneg_left _ (full_nonneg A i)
    rw [expectation_cdf]
    linarith [cdf_bound_word b n i hn,prefix_bound_word b n i]
  have Hleft : (fun i:Nat=>full A i*(1-2*coin p b n*(i:Real))) =
      fun i=>full A i-(2*coin p b n)*((i:Real)*full A i) := by funext i;ring
  have Hsum : Summable (fun i:Nat=>full A i*(1-2*coin p b n*(i:Real))) := by rw [Hleft];exact (full_summable A).sub (HS.mul_left _)
  have H := Hsum.tsum_le_tsum Hterm (full_bounded_summable A _ (expectation_bound B))
  rw [Hleft,Summable.tsum_sub (full_summable A) (HS.mul_left _),tsum_mul_left,full_sum,mean_expectation A hu,←score_full] at H
  exact H

theorem normalized_mean_any (w : Bits) (n : Nat) (hn : 0 < n) :
    coin p w n*mean (lawOf hp hq w n) ≤ 16 := by
  unfold mean
  rw [mul_sum]
  have H (d : Nat) : coin p w n*h (lawOf hp hq w n) d=ret p w n d := by
    change coin p w n*(ret p w n d/coin p w n)=_
    field_simp [(RiisRenewalMean.coin_pos hp hq w n).ne']
  simp_rw [H]
  have Hr (d : Nat) (hd : d∈range n) : ret p w n d ≤ q^d := by
    rw [ret_short p w n d (mem_range.mp hd).le]
    split
    · rw [show coin p (fun j=>w (n-d+j)) d=p^ones (fun j=>w (n-d+j)) d*q^(d-ones (fun j=>w (n-d+j)) d) by exact coin_formula _ _]
      have Hq : p ≤ q := by norm_num [p,q]
      have Hpow : p^ones (fun j=>w (n-d+j)) d ≤ q^ones (fun j=>w (n-d+j)) d := pow_le_pow_left₀ hp.le Hq _
      refine (mul_le_mul_of_nonneg_right Hpow (pow_nonneg (by norm_num [q]) _)).trans_eq ?_
      rw [←pow_add,Nat.add_sub_of_le (ones_le _ _)]
    · exact pow_nonneg (by norm_num [q]) _
  have HQ := geo_le q (by norm_num [q]) (by norm_num [q]) n
  norm_num [q] at HQ
  exact (sum_le_sum Hr).trans HQ

theorem normalized_mean_positive_one (w : Bits) (n : Nat) (ho : 0 < ones w n) :
    coin p w n*mean (lawOf hp hq w n) ≤ 3 := by
  have hn : 0 < n := by have:=ones_le w n;omega
  rw [normalized_mean_split w n hn]
  have H1 := (pos_ret_sum_le w n).trans (pos_geo_le _ ho)
  have HQ := geo_le q (by norm_num [q]) (by norm_num [q]) (n-ones w n+1)
  have hqinv : 1/(1-q)=16 := by norm_num [q]
  rw [hqinv] at HQ
  have H2 := (zero_ret_sum_le w n).trans (mul_le_mul_of_nonneg_left HQ (pow_nonneg hp.le _))
  have Hp : p^ones w n ≤ p^1 := pow_le_pow_of_le_one hp.le hq.le ho
  have H3 := mul_le_mul_of_nonneg_right Hp (by norm_num : (0:Real) ≤ 16)
  have H4 : p^ones w n*16≤1 := H3.trans (by norm_num [p])
  linarith

theorem coin_ratio (a b : Bits) (n k : Nat) (he : ones b n=ones a n+k) :
    coin p b n=coin p a n*(1/15:Real)^k := by
  rw [RiisActualRank.P16.coin_u,RiisActualRank.P16.coin_u,RiisP16Tail.u_factor,RiisP16Tail.u_factor]
  rw [Nat.sub_add_cancel (ones_le b n),Nat.sub_add_cancel (ones_le a n),he,pow_add]
  ring

theorem more_ones_loses (a b : Bits) (n : Nat)
    (ho : ones a n < ones b n) (hcase : 0 < ones a n ∨ 2 ≤ ones b n) :
    1/2 < W p n n a b := by
  have hn : 0 < n := by have := ones_le b n;omega
  let k:=ones b n-ones a n
  have hk : 0 < k := by omega
  have Hr := coin_ratio a b n k (by dsimp [k];omega)
  have hμ : 0 ≤ mean (lawOf hp hq a n) := (RiisP16RankAssembly.actual_mean_positive a n hn).le
  have Hscore := score_lower_word a b n hn
  have H : coin p b n*mean (lawOf hp hq a n) < 1/2 := by
    rw [Hr]
    have E : coin p a n*(1/15:Real)^k*mean (lawOf hp hq a n)=(coin p a n*mean (lawOf hp hq a n))*(1/15:Real)^k := by ring
    rw [E]
    rcases hcase with h|h
    · have H1 := normalized_mean_positive_one a n h
      have H2 : (1/15:Real)^k ≤ (1/15:Real)^1 := pow_le_pow_of_le_one (by norm_num) (by norm_num) hk
      nlinarith [mul_le_mul_of_nonneg_right H1 (pow_nonneg (by norm_num : (0:Real) ≤ 1/15) k)]
    · by_cases hpos : 0 < ones a n
      · have H1 := normalized_mean_positive_one a n hpos
        have H2 : (1/15:Real)^k ≤ (1/15:Real)^1 := pow_le_pow_of_le_one (by norm_num) (by norm_num) hk
        nlinarith [mul_le_mul_of_nonneg_right H1 (pow_nonneg (by norm_num : (0:Real) ≤ 1/15) k)]
      · have H1 := normalized_mean_any a n hn
        have Hk : 2 ≤ k := by dsimp [k];omega
        have H2 : (1/15:Real)^k ≤ (1/15:Real)^2 := pow_le_pow_of_le_one (by norm_num) (by norm_num) Hk
        nlinarith [mul_le_mul_of_nonneg_right H1 (pow_nonneg (by norm_num : (0:Real) ≤ 1/15) k)]
  rw [score_half_unequal hp hq] at Hscore
  linarith

end RiisP16Composition
#print axioms RiisP16Composition.more_ones_loses

namespace RiisP16Composition
open RiisUnequal RiisKernelIdentity RiisRenewalMean RiisRenewalRaceLower RiisRenewalMonotonic
open RiisP16Normalization RiisProfile RiisBorderCounts RiisBorderPeriods RiisBorderGeometry
open RiisDescriptorCoverage
noncomputable section

def faster {n : Nat} (A B : Law n) : Prop := ∀ t,tail (full A) t ≤ tail (full B) t

theorem faster_of_weights {n : Nat} (A B : Law n) (hA : 0 < A.prob) (hB : 0 < B.prob)
    (H : ∀ d,d < n→h A d ≤ h B d) : faster A B := by
  intro t
  rw [←sub_nonneg,tail_difference A B hA hB]
  exact sum_nonneg (fun d hd=>mul_nonneg (sub_nonneg.mpr (H d (mem_range.mp hd))) (conv_full_nonneg A B _))

theorem faster_score_monotone {n : Nat} (A B C : Law n) (hn : 0 < n) (H : faster A B) :
    score C A n n ≤ score C B n n := by
  rw [score_full,score_full]
  apply Summable.tsum_le_tsum _ (full_bounded_summable C _ (expectation_bound A)) (full_bounded_summable C _ (expectation_bound B))
  intro i
  by_cases hi : i=0
  · simp [hi,full_zero C 0 hn]
  · apply mul_le_mul_of_nonneg_left _ (full_nonneg C i)
    rw [expectation_tail A i (Nat.pos_of_ne_zero hi),expectation_tail B i (Nat.pos_of_ne_zero hi)]
    linarith [H i,H (i-1)]

theorem faster_direct {n : Nat} (A B : Law n) (hn : 0 < n) (H : faster A B) : 0 ≤ score A B n n := by
  have K := faster_score_monotone A B A hn H
  linarith [score_swap A A n n]

theorem faster_no_cycle {n : Nat} (A B C : Law n) (hn : 0 < n) (H : faster A B ∨ faster B A) :
    ¬ (0 < score A B n n ∧ 0 < score B C n n ∧ 0 < score C A n n) := by
  rintro ⟨hAB,hBC,hCA⟩
  rcases H with H|H
  · have J := faster_score_monotone A B C hn H
    linarith [score_swap B C n n]
  · have J := faster_direct B A hn H
    linarith [score_swap A B n n]

theorem proper_border_zero_one (w : Bits) (n j : Nat) (ho : ones w n ≤ 1) (hj : j < n)
    (hb : border w n j) : ones w j=0 := by
  by_contra! H
  have hs := proper_border_positive_strict w hj hb (by omega)
  omega

theorem subborder_pure_zero (w : Bits) (n j k : Nat) (hjk : j ≤ k) (hk : border w n k)
    (hz : ones w k=0) : border w n j := by
  apply borderTrans w n j k hk
  refine ⟨hjk,?_⟩
  intro i hi
  rw [pure_zero_word w k hz _ (by omega),pure_zero_word w k hz _ (by omega)]

theorem one_profile_comparable (a b : Bits) (n : Nat) (ha : ones a n ≤ 1) (he : ones a n=ones b n) :
    (∀ d,d < n→h (lawOf hp hq a n) d ≤ h (lawOf hp hq b n) d) ∨
    (∀ d,d < n→h (lawOf hp hq b n) d ≤ h (lawOf hp hq a n) d) := by
  classical
  by_cases H : ∀ j, j < n→border a n j→border b n j
  · left
    intro d hd
    rw [actual_h_border hp hq a n d hd,actual_h_border hp hq b n d hd]
    by_cases h0 : d=0
    · subst d; simp [overlap,coin_formula,he]
    · by_cases Ha : overlap a n d
      · have hb := H (n-d) (by omega) ⟨Nat.sub_le _ _,by rwa [Nat.sub_sub_self hd.le]⟩
        have HB : overlap b n d := by have E:=hb.2;rwa [Nat.sub_sub_self hd.le] at E
        have HA0 := proper_border_zero_one a n (n-d) ha (by omega) ⟨Nat.sub_le _ _,by rwa [Nat.sub_sub_self hd.le]⟩
        have HB0 := proper_border_zero_one b n (n-d) (he ▸ ha) (by omega) hb
        rw [if_pos Ha,if_pos HB,coin_formula,coin_formula,HA0,HB0]
      · rw [if_neg Ha]
        split
        · exact (one_div_pos.mpr (RiisRenewalMean.coin_pos hp hq _ _)).le
        · exact le_rfl
  · right
    push_neg at H
    obtain ⟨k,hk,hak,hbk⟩:=H
    have hka := proper_border_zero_one a n k ha hk hak
    have Hba : ∀ j, j < n→border b n j→border a n j := by
      intro j hj hb
      have Hbz := proper_border_zero_one b n j (he ▸ ha) hj hb
      by_cases Hjk : j ≤ k
      · exact subborder_pure_zero a n j k Hjk hak hka
      · exact False.elim (hbk (subborder_pure_zero b n k j (by omega) hb Hbz))
    intro d hd
    rw [actual_h_border hp hq a n d hd,actual_h_border hp hq b n d hd]
    by_cases h0 : d=0
    · subst d; simp [overlap,coin_formula,he]
    · by_cases Hb : overlap b n d
      · have hb : border b n (n-d) := ⟨Nat.sub_le _ _,by rwa [Nat.sub_sub_self hd.le]⟩
        have ha' := Hba (n-d) (by omega) hb
        have HA : overlap a n d := by have E:=ha'.2;rwa [Nat.sub_sub_self hd.le] at E
        have HA0 := proper_border_zero_one a n (n-d) ha (by omega) ha'
        have HB0 := proper_border_zero_one b n (n-d) (he ▸ ha) (by omega) hb
        rw [if_pos Hb,if_pos HA,coin_formula,coin_formula,HA0,HB0]
      · rw [if_neg Hb]
        split
        · exact (one_div_pos.mpr (RiisRenewalMean.coin_pos hp hq _ _)).le
        · exact le_rfl

theorem one_same_count_faster (a b : Bits) (n : Nat) (ha : ones a n ≤ 1) (he : ones a n=ones b n) :
    faster (lawOf hp hq a n) (lawOf hp hq b n) ∨
    faster (lawOf hp hq b n) (lawOf hp hq a n) := by
  have hA := RiisRenewalMean.coin_pos hp hq a n
  have hB := RiisRenewalMean.coin_pos hp hq b n
  rcases one_profile_comparable a b n ha he with H|H
  · exact Or.inl (faster_of_weights _ _ hA hB H)
  · exact Or.inr (faster_of_weights _ _ hB hA H)

theorem low_same_count_no_cycle (a b c : Bits) (n : Nat) (hn : 0 < n)
    (ha : ones a n ≤ 1) (he : ones a n=ones b n) :
    ¬ (1/2 < W p n n a b ∧ 1/2 < W p n n b c ∧ 1/2 < W p n n c a) := by
  rintro ⟨H1,H2,H3⟩
  have J:=faster_no_cycle _ _ (lawOf hp hq c n) hn (one_same_count_faster a b n ha he)
  apply J
  rw [score_half_unequal hp hq,score_half_unequal hp hq,score_half_unequal hp hq]
  exact ⟨by linarith,by linarith,by linarith⟩

theorem opposite_no_win (a b : Bits) (n : Nat) (H : 1/2 < W p n n a b) : ¬ 1/2 < W p n n b a := by
  have E := score_swap (lawOf hp hq a n) (lawOf hp hq b n) n n
  rw [score_half_unequal hp hq,score_half_unequal hp hq] at E
  intro H';linarith

/-- Source common-composition gate specialized at p=1/16, including direct
    exclusion of zero/one counts. Every strict common-length triangle must
    have the same count of at least two ones. -/
theorem strict_triangle_common_composition (a b c : Bits) (n : Nat) (hn : 0 < n)
    (hAB : 1/2 < W p n n a b) (hBC : 1/2 < W p n n b c) (hCA : 1/2 < W p n n c a) :
    ones a n=ones b n ∧ ones b n=ones c n ∧ 2 ≤ ones a n := by
  have edge {u v : Bits} (H : 1/2 < W p n n u v) :
      ones u n ≤ ones v n ∨ (ones u n=1 ∧ ones v n=0) := by
    by_contra! F
    have hlt : ones v n < ones u n := F.1
    have hcase : 0 < ones v n ∨ 2 ≤ ones u n := by omega
    have E := more_ones_loses v u n hlt hcase
    exact opposite_no_win u v n H E
  have J1 := edge hAB
  have J2 := edge hBC
  have J3 := edge hCA
  have H : (ones a n=ones b n ∧ ones b n=ones c n) ∨
      (ones a n ≤ 1 ∧ ones b n ≤ 1 ∧ ones c n ≤ 1) := by omega
  rcases H with ⟨H1,H2⟩|⟨H1,H2,H3⟩
  · refine ⟨H1,H2,?_⟩
    by_contra! H
    exact low_same_count_no_cycle a b c n hn (by omega) H1 ⟨hAB,hBC,hCA⟩
  · have K : ones a n=ones b n ∨ ones b n=ones c n ∨ ones c n=ones a n := by omega
    rcases K with K|K|K
    · exact False.elim (low_same_count_no_cycle a b c n hn H1 K ⟨hAB,hBC,hCA⟩)
    · exact False.elim (low_same_count_no_cycle b c a n hn H2 K ⟨hBC,hCA,hAB⟩)
    · exact False.elim (low_same_count_no_cycle c a b n hn H3 K ⟨hCA,hAB,hBC⟩)

end
end RiisP16Composition
#print axioms RiisP16Composition.strict_triangle_common_composition

