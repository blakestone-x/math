import Mathlib
import RiisKernelIdentityFormal
/-! Mean waiting-time identity and actual border weights for the Riis
    opponent-kernel comparison. Prior mathematical identity credited to
    Riis / Guibas-Odlyzko; derived here in the normalized Law formalism. -/
noncomputable section
open Finset Filter Classical
open scoped BigOperators
namespace RiisRenewalMean
open RiisUnequal RiisKernelIdentity

def mean {n : Nat} (A : Law n) : Real := ∑ d∈range n,h A d
def weightedDeficit {n : Nat} (A : Law n) : Real := ∑ d∈range n,(d:Real)*h A d

theorem full_shift_sum {n : Nat} (A : Law n) (k : Nat) (hk : k ≤ n) :
    ∑' t,full A (t+k)=1 := by
  have H := (full_summable A).sum_add_tsum_nat_add k
  rw [sum_eq_zero (fun i hi=> full_zero A i ((mem_range.mp hi).trans_le hk)),zero_add,full_sum] at H
  exact H

theorem shifted_full_summable {n : Nat} (A : Law n) (k : Nat) :
    Summable (fun t=> full A (t+k)) := (summable_nat_add_iff k).2 (full_summable A)

theorem tail_summable {n : Nat} (A : Law n) (hp : 0 < A.prob) :
    Summable (tail (full A)) := by
  change Summable (fun t => tail (full A) t)
  simp_rw [tail_formula A hp]
  have H (k : Nat) : Summable (fun t => ∑ d∈range k,h A d*full A (t+(n-d))) := by
    induction k with
    | zero => simpa using (summable_zero : Summable (fun _ : Nat => (0:Real)))
    | succ k ih =>
      simp_rw [sum_range_succ]
      exact ih.add ((shifted_full_summable A (n-k)).mul_left (h A k))
  exact H n

theorem tail_sum_mean {n : Nat} (A : Law n) (hp : 0 < A.prob) :
    ∑' t,tail (full A) t=mean A := by
  simp_rw [tail_formula A hp]
  rw [Summable.tsum_finsetSum (fun d _ => (shifted_full_summable A (n-d)).mul_left (h A d))]
  unfold mean
  apply sum_congr rfl
  intro d hd
  rw [tsum_mul_left,full_shift_sum A (n-d) (by omega),mul_one]

theorem tail_indicator_summable {n : Nat} (A : Law n) (t : Nat) :
    Summable (fun j=> if t < j then full A j else 0) := by
  apply Summable.of_nonneg_of_le _ _ (full_summable A)
  · intro j; split <;> first | exact full_nonneg A j | exact le_rfl
  · intro j; split <;> first | exact le_rfl | exact full_nonneg A j

theorem tail_indicator {n : Nat} (A : Law n) (t : Nat) :
    tail (full A) t=∑' j,if t < j then full A j else 0 := by
  have H (j : Nat) : (if t < j then full A j else 0)=full A j-clipped A (t+1) j := by
    unfold clipped
    by_cases hh : t < j
    · simp [hh,show ¬j < t+1 by omega]
    · simp [hh,show j < t+1 by omega]
  simp_rw [H]
  rw [Summable.tsum_sub (full_summable A) (clipped_summable A (t+1)),full_sum,clipped_sum]
  rfl

theorem mean_expectation {n : Nat} (A : Law n) (hp : 0 < A.prob) :
    ∑' (j:Nat),(j:Real)*full A j=mean A := by
  let H (i j : Nat) := if i < j then full A j else 0
  have Hpos : 0 ≤ Function.uncurry H := by
    rintro ⟨i,j⟩
    dsimp [H,Function.uncurry]
    split <;> first | exact full_nonneg A _ | exact le_rfl
  have HS : Summable (Function.uncurry H) := by
    rw [summable_prod_of_nonneg Hpos]
    constructor
    · intro i; exact tail_indicator_summable A i
    · change Summable (fun i=>∑' j,H i j)
      have he (i : Nat) : (∑' j,H i j)=tail (full A) i := (tail_indicator A i).symm
      simp_rw [he]
      exact tail_summable A hp
  have Hj (j : Nat) : (∑' i,H i j)=(j:Real)*full A j := by
    have Hzero (i : Nat) : H (i+j) j=0 := by simp [H,show ¬i+j < j by omega]
    have hs : Summable (fun i=> H i j) := by
      rw [← summable_nat_add_iff j]
      simp_rw [Hzero]
      exact summable_zero
    rw [← hs.sum_add_tsum_nat_add j]
    simp_rw [Hzero,tsum_zero,add_zero]
    calc
      _ = ∑ i∈range j,full A j := by apply sum_congr rfl; intro i hi; simp [H,mem_range.mp hi]
      _ = _ := by simp [nsmul_eq_mul]
  rw [← tail_sum_mean A hp]
  simp_rw [tail_indicator A]
  change (∑' (j:Nat),(j:Real)*full A j)=∑' i,∑' j,H i j
  rw [← HS.tsum_comm]
  simp_rw [Hj]

theorem coin_pos {p : Real} (hp : 0 < p) (hq : p < 1) (w : Bits) (n : Nat) :
    0 < coin p w n := by
  unfold coin
  apply prod_pos
  intro i hi
  split <;> linarith

theorem coin_split (p : Real) (w : Bits) (n d : Nat) (hd : d ≤ n) :
    coin p w n=coin p w (n-d)*coin p (fun j=> w (n-d+j)) d := by
  have H : coin p w (n-d+d)=coin p w (n-d)*coin p (fun j=> w (n-d+j)) d := by
    unfold coin
    rw [prod_range_add]
  rwa [Nat.sub_add_cancel hd] at H

theorem actual_h_border {p : Real} (hp : 0 < p) (hq : p < 1) (w : Bits)
    (n d : Nat) (hd : d < n) :
    h (lawOf hp hq w n) d =
      if overlap w n d then 1/coin p w (n-d) else 0 := by
  unfold h
  change ret p w n d/coin p w n=_
  rw [ret_short p w n d hd.le]
  by_cases H : overlap w n d
  · rw [if_pos H,if_pos H,coin_split p w n d hd.le]
    field_simp [(coin_pos hp hq w (n-d)).ne',(coin_pos hp hq (fun j=> w (n-d+j)) d).ne']
    ring
  · simp [H]

theorem actual_h_nonneg {p : Real} (hp : 0 < p) (hq : p < 1) (w : Bits) (n d : Nat) :
    0 ≤ h (lawOf hp hq w n) d := by
  change 0 ≤ ret p w n d/coin p w n
  exact div_nonneg (pr_bound hp.le hq.le d _).1 (coin_pos hp hq w n).le

theorem actual_mean_ge_inv {p : Real} (hp : 0 < p) (hq : p < 1) (w : Bits) (n : Nat) (hn : 0 < n) :
    1/coin p w n ≤ mean (lawOf hp hq w n) := by
  have H := actual_h_border hp hq w n 0 hn
  have hb : overlap w n 0 := by simp [overlap]
  rw [if_pos hb,Nat.sub_zero] at H
  rw [← H]
  exact single_le_sum (fun d hd => actual_h_nonneg hp hq w n d) (mem_range.mpr hn)

end RiisRenewalMean
#print axioms RiisRenewalMean.mean_expectation
#print axioms RiisRenewalMean.actual_h_border

