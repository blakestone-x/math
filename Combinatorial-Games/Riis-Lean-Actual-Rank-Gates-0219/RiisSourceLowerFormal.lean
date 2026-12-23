import Mathlib
import RiisKernelReindexFormal
import RiisRenewalMeanFormal
import RiisRenewalRaceLowerFormal
import RiisSurvivalSplitFormal
/-! Actual source lower bound μ_A G_0≥(1-u_A)x−2n u_A and renewal
    lower bound for x, proved without assuming those source formulas. -/
noncomputable section
open Finset Filter
open scoped BigOperators
set_option maxHeartbeats 1000000
namespace RiisSourceLower
open RiisUnequal RiisKernelIdentity RiisKernelReindex RiisRenewalMean RiisRenewalRaceLower

theorem tail_nonneg {n : Nat} (A : Law n) (t : Nat) : 0 ≤ tail (full A) t := by
  unfold tail; linarith [cdf_le_one A t]

theorem tail_le_one {n : Nat} (A : Law n) (t : Nat) : tail (full A) t ≤ 1 := by
  unfold tail cdf
  have H : 0 ≤∑ i∈range (t+1),full A i := sum_nonneg (fun i _=> full_nonneg A i)
  linarith

theorem tail_abs_le_one {n : Nat} (A : Law n) (t : Nat) : |tail (full A) t| ≤ 1 := by
  rw [abs_of_nonneg (tail_nonneg A t)]
  exact tail_le_one A t

theorem tail_antitone {n : Nat} (A : Law n) : Antitone (tail (full A)) := by
  intro t s hts
  unfold tail cdf
  have H : (∑ i∈range (t+1),full A i)≤∑ i∈range (s+1),full A i :=
    sum_le_sum_of_subset_of_nonneg (range_mono (by omega)) (fun i _ _=> full_nonneg A i)
  linarith

theorem full_decreasing_after {n : Nat} (A : Law n) (hmono : Antitone A.mass)
    (t s : Nat) (ht : n ≤ t) (hts : t ≤ s) : full A s ≤ full A t := by
  unfold full delayed
  rw [if_pos (ht.trans hts),if_pos ht]
  exact hmono (by omega)

theorem tail_le_mean_mass {n : Nat} (A : Law n) (hp : 0 < A.prob) (hmono : Antitone A.mass)
    (hh : ∀ d∈range n,0 ≤ h A d) (t : Nat) (ht : n ≤ t) :
    tail (full A) t ≤ mean A*full A t := by
  rw [tail_formula A hp]
  unfold mean
  rw [sum_mul]
  apply sum_le_sum
  intro d hd
  exact mul_le_mul_of_nonneg_left (full_decreasing_after A hmono t _ ht (by omega)) (hh d hd)

theorem G0_tail_lower {n : Nat} (A B : Law n) (hp : 0 < A.prob) (hmono : Antitone A.mass)
    (hh : ∀ d∈range n,0 ≤ h A d) :
    2*(∑' t,pi A B t*tail (full A) (t+1))≤ mean A*G A B 0 := by
  have Hleft : Summable (fun t=> 2*(pi A B t*tail (full A) (t+1))) :=
    (pi_weighted_summable A B _ (fun t=> tail_abs_le_one A (t+1))).mul_left 2
  have Hsum : Summable (fun t=> pi A B t*(full A t+full A (t+1))) := by
    simp_rw [mul_add]
    exact (pi_weighted_summable A B _ (fun t=> by rw [abs_of_nonneg (full_nonneg A t)]; exact full_le_one A t)).add
      (pi_weighted_summable A B _ (fun t=> by rw [abs_of_nonneg (full_nonneg A (t+1))]; exact full_le_one A _))
  have Hright : Summable (fun t=> mean A*(pi A B t*(full A t+full A (t+1)))) := Hsum.mul_left _
  have Hpoint (t : Nat) : 2*(pi A B t*tail (full A) (t+1))≤
      mean A*(pi A B t*(full A t+full A (t+1))) := by
    by_cases H : n ≤ t
    · have H1 := tail_le_mean_mass A hp hmono hh t H
      have H2 := tail_le_mean_mass A hp hmono hh (t+1) (by omega)
      have H3 := tail_antitone A (show t ≤ t+1 by omega)
      have H4 : 2*tail (full A) (t+1)≤ mean A*(full A t+full A (t+1)) := by linarith
      have H5 := mul_le_mul_of_nonneg_right H4 (pi_nonneg A B t)
      nlinarith
    · rw [pi_zero A B t (by omega),zero_mul,zero_mul,mul_zero,mul_zero]
  have H := Hleft.tsum_le_tsum Hpoint Hright
  simp_rw [tsum_mul_left] at H
  simpa [G,Nat.sub_zero] using H

theorem earlier_as_full_tail {n : Nat} (A B : Law n) :
    earlier B A=∑' i,full B i*tail (full A) i := by
  rw [full_tsum_shift B _ (tail_abs_le_one A),earlier_as_tail]
  simp_rw [Nat.add_comm]

theorem earlier_nonneg {m n : Nat} (A : Law m) (B : Law n) : 0 ≤ earlier A B := by
  unfold earlier
  exact tsum_nonneg (fun i=> mul_nonneg (A.mass_nonneg i)
    (tsum_nonneg (fun j=> by split <;> first | exact B.mass_nonneg j | exact le_rfl)))

theorem tie_bound {m n : Nat} (A : Law m) (B : Law n) (hmono : Antitone A.mass) :
    tie A B ≤ A.prob := by
  unfold tie
  have HS : Summable (fun i=> A.mass i*B.mass i) := by
    simpa using cross_summable A B hmono 0
  have HB := B.normalized.summable.mul_left A.prob
  have H := HS.tsum_le_tsum (fun i=> mul_le_mul_of_nonneg_right
      (by rw [← A.initial]; exact hmono (Nat.zero_le i)) (B.mass_nonneg i)) HB
  simpa [tsum_mul_left,B.normalized.tsum_eq] using H

theorem self_earlier_lower {n : Nat} (A : Law n) (hmono : Antitone A.mass) :
    (1-A.prob)/2 ≤ earlier A A := by
  linarith [race_partition A A,tie_bound A A hmono]

theorem actual_pi_survival_lower {p : Real} (hp : 0 < p) (hq : p < 1) (a b : Bits) (n : Nat) :
    let A := lawOf hp hq a n
    let B := lawOf hp hq b n
    earlier A A*earlier B A-(n:Real)*A.prob ≤
      ∑' t,pi A B t*tail (full A) (t+1) := by
  dsimp only
  let A := lawOf hp hq a n
  let B := lawOf hp hq b n
  change earlier A A*earlier B A-(n:Real)*A.prob ≤∑' t,pi A B t*tail (full A) (t+1)
  rw [pi_weighted A B (fun t=> tail (full A) (t+1)) (fun t=> tail_abs_le_one A (t+1))]
  have Hinner (i : Nat) : tail (full A) i*earlier B A-(n:Real)*A.prob ≤
      ∑' j,full B j*tail (full A) (i+j+1) := by
    have HH := full_bounded_summable B (tail (full A)) (tail_abs_le_one A)
    have he (j : Nat) : full B j*(tail (full A) i*tail (full A) j-(n:Real)*A.prob)=
      tail (full A) i*(full B j*tail (full A) j)-full B j*((n:Real)*A.prob) := by ring
    have HL : Summable (fun j=> full B j*(tail (full A) i*tail (full A) j-(n:Real)*A.prob)) := by
      simp_rw [he]
      exact (HH.mul_left _).sub ((full_summable B).mul_right _)
    have HR := full_bounded_summable B (fun j=> tail (full A) (i+j+1)) (fun j=> tail_abs_le_one A _)
    have H : (∑' j,full B j*(tail (full A) i*tail (full A) j-(n:Real)*A.prob))≤
        ∑' j,full B j*tail (full A) (i+j+1) := HL.tsum_le_tsum (fun j=>mul_le_mul_of_nonneg_left
        (RiisSurvivalSplit.survival_split hp hq a n i j) (full_nonneg B j)) HR
    simp_rw [he] at H
    rw [Summable.tsum_sub (HH.mul_left _) ((full_summable B).mul_right _),
      tsum_mul_left,tsum_mul_right,full_sum,one_mul,← earlier_as_full_tail A B] at H
    exact H
  have he (i : Nat) : full A i*(tail (full A) i*earlier B A-(n:Real)*A.prob)=
      (full A i*tail (full A) i)*earlier B A-full A i*((n:Real)*A.prob) := by ring
  have HL : Summable (fun i=> full A i*(tail (full A) i*earlier B A-(n:Real)*A.prob)) := by
    simp_rw [he]
    exact ((full_bounded_summable A _ (tail_abs_le_one A)).mul_right _).sub ((full_summable A).mul_right _)
  have HR : Summable (fun i=> full A i*∑' j,full B j*tail (full A) (i+j+1)) := by
    apply full_bounded_summable
    intro i
    have HS := full_bounded_summable B (fun j=> tail (full A) (i+j+1)) (fun j=> tail_abs_le_one A _)
    have H0 : 0 ≤∑' j,full B j*tail (full A) (i+j+1) :=
      tsum_nonneg (fun j=> mul_nonneg (full_nonneg B j) (tail_nonneg A _))
    rw [abs_of_nonneg H0,← full_sum B]
    exact HS.tsum_le_tsum (fun j=> mul_le_of_le_one_right (full_nonneg B j) (tail_le_one A _)) (full_summable B)
  have H : (∑' i,full A i*(tail (full A) i*earlier B A-(n:Real)*A.prob))≤
      ∑' i,full A i*∑' j,full B j*tail (full A) (i+j+1) :=
    HL.tsum_le_tsum (fun i=> mul_le_mul_of_nonneg_left (Hinner i) (full_nonneg A i)) HR
  simp_rw [he] at H
  rw [Summable.tsum_sub ((full_bounded_summable A _ (tail_abs_le_one A)).mul_right _)
      ((full_summable A).mul_right _),tsum_mul_right,tsum_mul_right,full_sum,one_mul,
      ← earlier_as_full_tail A A] at H
  exact H

theorem actual_G0_lower {p : Real} (hp : 0 < p) (hq : p < 1) (a b : Bits) (n : Nat) :
    let A := lawOf hp hq a n
    let B := lawOf hp hq b n
    (1-A.prob)*earlier B A-2*(n:Real)*A.prob ≤ mean A*G A B 0 := by
  dsimp only
  let A := lawOf hp hq a n
  let B := lawOf hp hq b n
  change (1-A.prob)*earlier B A-2*(n:Real)*A.prob ≤ mean A*G A B 0
  have hmono : Antitone A.mass := RiisRenewalMonotonic.mass_antitone hp.le hq.le a n
  have H1 := G0_tail_lower A B (coin_pos hp hq a n) hmono (fun d _=> actual_h_nonneg hp hq a n d)
  have H2 := actual_pi_survival_lower hp hq a b n
  have H3 := mul_le_mul_of_nonneg_right (self_earlier_lower A hmono) (earlier_nonneg B A)
  linarith

theorem actual_x_lower {p : Real} (hp : 0 < p) (hq : p < 1) (a b : Bits) (n : Nat) (hn : 0 < n) :
    let A := lawOf hp hq a n
    let B := lawOf hp hq b n
    (mean A*(1-A.prob)-(n:Real)*mean A*mean B*A.prob*B.prob)/(mean A+mean B)≤ earlier B A := by
  dsimp only
  let A := lawOf hp hq a n
  let B := lawOf hp hq b n
  change (mean A*(1-A.prob)-(n:Real)*mean A*mean B*A.prob*B.prob)/(mean A+mean B)≤ earlier B A
  have HA : 0 < mean A := (one_div_pos.mpr (coin_pos hp hq a n)).trans_le (actual_mean_ge_inv hp hq a n hn)
  have HB : 0 < mean B := (one_div_pos.mpr (coin_pos hp hq b n)).trans_le (actual_mean_ge_inv hp hq b n hn)
  apply (div_le_iff₀ (add_pos HA HB)).2
  have H := (abs_le.mp (actual_renewal_race_bound hp hq a b n)).2
  have Hpart := race_partition A B
  have Htie := tie_bound A B (RiisRenewalMonotonic.mass_antitone hp.le hq.le a n)
  have H1 := mul_le_mul_of_nonneg_left Htie HA.le
  change mean A*earlier A B-mean B*earlier B A ≤(n:Real)*mean A*mean B*A.prob*B.prob at H
  have H2 : mean A*(earlier A B+earlier B A+tie A B)=mean A := by rw [Hpart,mul_one]
  linarith

end RiisSourceLower
#print axioms RiisSourceLower.actual_G0_lower
#print axioms RiisSourceLower.actual_x_lower

