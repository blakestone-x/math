import Mathlib
import RiisP16ActualRankFormal
import RiisP16SparseFormal
namespace RiisP16LowCountTail
open RiisUnequal RiisProfile RiisP16Normalization RiisActualRank RiisRenewalMean
open RiisP16Sparse (c)

/-- Rigorous uniform numerical threshold at length 260 for all words with
    at least two ones; this is sufficient for the sparse proper-mean gate. -/
theorem nu_small (w : Bits) (n : Nat) (hn : 260 ≤ n) (ho : 2 ≤ ones w n) :
    128*(n:Real)*coin p w n < 16*c := by
  have H := RiisP16Tail.nu_monotone 258 2 (n-ones w n) (ones w n) (by omega) (by rw [Nat.sub_add_cancel (ones_le w n)];omega) ho
  rw [Nat.sub_add_cancel (ones_le w n)] at H
  rw [P16.coin_u]
  have C : 128*(260:Real)*RiisP16Tail.u 258 2 < 16*c := by norm_num [RiisP16Tail.u,c]
  norm_num at H
  nlinarith
theorem nu_small_three (w : Bits) (n : Nat) (hn : 260 ≤ n) (ho : 3 ≤ ones w n) :
    2*(n:Real)*coin p w n*576 < 8 := by
  have H := RiisP16Tail.nu_monotone 257 3 (n-ones w n) (ones w n) (by omega) (by rw [Nat.sub_add_cancel (ones_le w n)];omega) ho
  rw [Nat.sub_add_cancel (ones_le w n)] at H
  rw [P16.coin_u]
  have C : 2*(260:Real)*RiisP16Tail.u 257 3*576 < 8 := by norm_num [RiisP16Tail.u]
  norm_num at H
  nlinarith

theorem sparse_tail_actual (a b : Bits) (n : Nat) (hn : 260 ≤ n) (ho : 2 ≤ ones a n) (he : ones a n=ones b n)
    (M : Real) (hM : 0 < M)
    (hS : S (lawOf hp hq a n) (lawOf hp hq b n) ≤ 64*M)
    (hV : 16*c*M < |mean (lawOf hp hq b n)-mean (lawOf hp hq a n)|) :
    (1/2 < W p n n a b ↔ mean (lawOf hp hq a n) < mean (lawOf hp hq b n)) ∧
    (W p n n a b < 1/2 ↔ mean (lawOf hp hq b n) < mean (lawOf hp hq a n)) := by
  apply RiisActualRank.p16_constant_gate_actual a b n ho he
  have H := nu_small a n hn ho
  have hu : 0 ≤ 2*(n:Real)*coin p a n := mul_nonneg (by positivity) (RiisRenewalMean.coin_pos hp hq a n).le
  refine (mul_le_mul_of_nonneg_left hS hu).trans_lt ?_
  have HH := mul_lt_mul_of_pos_right H hM
  have E : 2*(n:Real)*coin p a n*(64*M)=128*(n:Real)*coin p a n*M := by ring
  rw [E]
  exact HH.trans hV

theorem three_tail_actual (a b : Bits) (n : Nat) (hn : 260 ≤ n) (ho : 3 ≤ ones a n) (he : ones a n=ones b n)
    (M : Real) (hM : 0 < M)
    (hS : S (lawOf hp hq a n) (lawOf hp hq b n) ≤ 576*M)
    (hV : 8*M < |mean (lawOf hp hq b n)-mean (lawOf hp hq a n)|) :
    (1/2 < W p n n a b ↔ mean (lawOf hp hq a n) < mean (lawOf hp hq b n)) ∧
    (W p n n a b < 1/2 ↔ mean (lawOf hp hq b n) < mean (lawOf hp hq a n)) := by
  apply RiisActualRank.p16_constant_gate_actual a b n (by omega) he
  have H := nu_small_three a n hn ho
  have hu : 0 ≤ 2*(n:Real)*coin p a n := mul_nonneg (by positivity) (RiisRenewalMean.coin_pos hp hq a n).le
  refine (mul_le_mul_of_nonneg_left hS hu).trans_lt ?_
  have HH := mul_lt_mul_of_pos_right H hM
  have E : 2*(n:Real)*coin p a n*(576*M)=2*(n:Real)*coin p a n*576*M := by ring
  rw [E]
  exact HH.trans hV
end RiisP16LowCountTail
#print axioms RiisP16LowCountTail.sparse_tail_actual
#print axioms RiisP16LowCountTail.three_tail_actual

