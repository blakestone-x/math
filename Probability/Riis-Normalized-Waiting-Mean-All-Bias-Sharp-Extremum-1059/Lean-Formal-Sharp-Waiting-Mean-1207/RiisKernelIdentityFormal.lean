import Mathlib
import RiisUnequalFormal

/-! Finite renewal/convolution identities for independent equal-length word
    races. Source opponent kernel credited to Riis arXiv:2612.33153,
    technical companion (cubic.tex). -/
noncomputable section
open Finset Filter
open scoped BigOperators
namespace RiisKernelIdentity
open RiisUnequal

def full {n : Nat} (A : Law n) (t : Nat) : Real := delayed A.mass n t
def cdf (f : Nat→Real) (t : Nat) : Real := ∑ i ∈ range (t+1), f i
def tail (f : Nat→Real) (t : Nat) : Real := 1-cdf f t
def conv (f g : Nat→Real) (t : Nat) : Real :=
  ∑ i ∈ range (t+1), f i*g (t-i)

theorem full_zero {n : Nat} (A : Law n) (t : Nat) (ht : t < n) : full A t=0 := by
  simp [full,delayed,not_le.mpr ht]

theorem full_shift {n : Nat} (A : Law n) (t : Nat) : full A (n+t)=A.mass t := by
  simp [full,delayed,Nat.le_add_right]

theorem full_nonneg {n : Nat} (A : Law n) (t : Nat) : 0 ≤ full A t := by
  unfold full delayed
  split <;> first | exact A.mass_nonneg _ | exact le_rfl

theorem full_summable {n : Nat} (A : Law n) : Summable (full A) := by
  rw [← summable_nat_add_iff n]
  have H (i : Nat) : full A (i+n)=A.mass i := by rw [Nat.add_comm i n,full_shift]
  simpa [H] using A.normalized.summable

theorem full_sum {n : Nat} (A : Law n) : ∑' t, full A t=1 := by
  rw [← (full_summable A).sum_add_tsum_nat_add n, sum_eq_zero (fun i hi => full_zero A i (mem_range.mp hi))]
  have H (i : Nat) : full A (i+n)=A.mass i := by rw [Nat.add_comm i n,full_shift]
  simp [H,A.normalized.tsum_eq]

/-- Split the full completion CDF by inserting its initial zero block. -/
theorem cdf_full {n : Nat} (A : Law n) (t : Nat) :
    cdf (full A) t = ∑ d∈range (t+1), if n ≤ d then A.mass (t-d) else 0 := by
  by_cases hn : n ≤ t
  · have ht : t+1=n+(t+1-n) := by omega
    unfold cdf
    rw [ht,sum_range_add,sum_range_add]
    rw [sum_eq_zero (fun i hi => full_zero A i (mem_range.mp hi))]
    rw [sum_eq_zero (fun i hi => if_neg (not_le.mpr (mem_range.mp hi)))]
    simp only [zero_add]
    rw [← sum_range_reflect]
    apply sum_congr rfl
    intro i hi
    rw [full_shift,if_pos (by omega)]
    congr 1
    omega
  · have H : t < n := by omega
    unfold cdf
    rw [sum_eq_zero (fun i hi => full_zero A i (by have := mem_range.mp hi; omega))]
    symm
    apply sum_eq_zero
    intro i hi
    exact if_neg (by have := mem_range.mp hi; omega)

/-- Border coefficient indexed by deleted suffix length. -/
def h {n : Nat} (A : Law n) (d : Nat) : Real := A.ret d/A.prob

/-- Exact source renewal tail formula, valid for every nonnegative time. -/
theorem tail_formula {n : Nat} (A : Law n) (hp : A.prob > 0) (t : Nat) :
    tail (full A) t=∑ d∈range n, h A d*full A (t+(n-d)) := by
  have Hr := A.renewal t
  have Hsplit :
      (∑ d∈range (t+1), A.ret d*A.mass (t-d)) =
      (∑ d∈range (t+1), if d < n then A.ret d*A.mass (t-d) else 0) +
      A.prob*(∑ d∈range (t+1), if n ≤ d then A.mass (t-d) else 0) := by
    rw [Finset.mul_sum,← Finset.sum_add_distrib]
    apply sum_congr rfl
    intro d hd
    by_cases H : d < n
    · simp [H,show ¬n ≤ d by omega]
    · simp [H,show n ≤ d by omega,A.memory d (by omega)]
  rw [Hsplit,← cdf_full A t] at Hr
  have Hsmall :
      (∑ d∈range (t+1), if d < n then A.ret d*A.mass (t-d) else 0) =
      ∑ d∈range n,A.ret d*full A (t+(n-d)) := by
    let g (d : Nat) := if d < n then A.ret d*full A (t+(n-d)) else 0
    have Hg (d : Nat) (hd : d∈range (t+1)) :
        (if d < n then A.ret d*A.mass (t-d) else 0)=g d := by
      have hdt : d ≤ t := by have := mem_range.mp hd; omega
      by_cases hh : d < n
      · simp only [g,if_pos hh]
        rw [show t+(n-d)=n+(t-d) by omega,full_shift]
      · simp [g,hh]
    rw [sum_congr rfl Hg]
    have Hextend : (∑ d∈range (t+1),g d)=∑ d∈range n,g d := by
      rcases le_total (t+1) n with H|H
      · apply sum_subset (range_mono H)
        intro d hd hn
        have hd1 := mem_range.mp hd
        have hdt : t < d := by by_contra! H; exact hn (mem_range.mpr (by omega))
        have Hzero : full A (t+(n-d))=0 := full_zero A _ (by omega)
        simp [g,hd1,Hzero]
      · symm
        apply sum_subset (range_mono H)
        intro d hd hn
        simp [g,show ¬d < n by intro hh; exact hn (mem_range.mpr hh)]
    rw [Hextend]
    apply sum_congr rfl
    intro d hd
    simp [g,mem_range.mp hd]
  rw [Hsmall] at Hr
  unfold tail h
  have Hmul : A.prob*(∑ d∈range n, A.ret d/A.prob*full A (t+(n-d))) =
      ∑ d∈range n,A.ret d*full A (t+(n-d)) := by
    rw [Finset.mul_sum]
    apply sum_congr rfl
    intro d hd
    field_simp
  apply mul_left_cancel₀ hp.ne'
  rw [Hmul]
  linarith


theorem conv_comm (f g : Nat→Real) (t : Nat) : conv f g t=conv g f t := by
  unfold conv
  rw [← sum_range_reflect]
  apply sum_congr rfl
  intro i hi
  rw [show t+1-1-i=t-i by omega,show t-(t-i)=i by have := mem_range.mp hi; omega,mul_comm]

/-- Finite triangular double sum commutation, with explicit domain extension. -/
theorem cdf_cross (f g : Nat→Real) (t : Nat) :
    (∑ i∈range (t+1), f i*cdf g (t-i)) =
      ∑ j∈range (t+1), g j*cdf f (t-j) := by
  have H (a b : Nat→Real) :
      (∑ i∈range (t+1), a i*cdf b (t-i)) =
        ∑ i∈range (t+1), ∑ j∈range (t+1), if i+j ≤ t then a i*b j else 0 := by
    apply sum_congr rfl
    intro i hi
    have hit : i ≤ t := by have := mem_range.mp hi; omega
    unfold cdf
    rw [mul_sum]
    calc
      _ = ∑ j∈range (t-i+1), if i+j ≤ t then a i*b j else 0 := by
        apply sum_congr rfl
        intro j hj
        rw [if_pos (by have := mem_range.mp hj; omega)]
      _ = _ := by
        apply sum_subset (range_mono (by omega))
        intro j hj hnot
        rw [if_neg (by intro H; exact hnot (mem_range.mpr (by omega)))]
  rw [H f g,H g f,sum_comm]
  apply sum_congr rfl
  intro i hi
  apply sum_congr rfl
  intro j hj
  rw [add_comm i j,mul_comm]

theorem conv_tail_diff (f g : Nat→Real) (t : Nat) :
    conv f (tail g) t-conv g (tail f) t=tail g t-tail f t := by
  unfold conv tail
  simp only [mul_sub,mul_one,Finset.sum_sub_distrib]
  change (cdf f t-(∑ i∈range (t+1),f i*cdf g (t-i)))-
    (cdf g t-(∑ i∈range (t+1),g i*cdf f (t-i)))=(1-cdf g t)-(1-cdf f t)
  rw [cdf_cross f g t]
  ring

theorem conv_shift_short {n : Nat} (A : Law n) (f : Nat→Real)
    (t d : Nat) (hd : d < n) :
    (∑ i∈range (t+1),f i*full A ((t-i)+(n-d)))=conv f (full A) (t+(n-d)) := by
  unfold conv
  calc
    _ = ∑ i∈range (t+1),f i*full A (t+(n-d)-i) := by
      apply sum_congr rfl
      intro i hi
      rw [show t-i+(n-d)=t+(n-d)-i by have := mem_range.mp hi; omega]
    _ = _ := by
      apply sum_subset (range_mono (by omega))
      intro i hi hnot
      have hi' := mem_range.mp hi
      have Ht : t < i := by by_contra! H; exact hnot (mem_range.mpr (by omega))
      rw [full_zero A _ (by omega : t+(n-d)-i < n),mul_zero]

theorem conv_tail_formula {n : Nat} (A : Law n) (hp : A.prob > 0) (f : Nat→Real) (t : Nat) :
    conv f (tail (full A)) t =
      ∑ d∈range n,h A d*conv f (full A) (t+(n-d)) := by
  unfold conv
  simp_rw [tail_formula A hp,Finset.mul_sum]
  rw [sum_comm]
  apply sum_congr rfl
  intro d hd
  have H := conv_shift_short A f t d (mem_range.mp hd)
  unfold conv at H
  calc
    _ = h A d * (∑ i∈range (t+1),f i*full A ((t-i)+(n-d))) := by
      rw [Finset.mul_sum]
      apply sum_congr rfl
      intro i hi
      ring
    _ = _ := by rw [H,Finset.mul_sum]

theorem tail_difference {n : Nat} (A B : Law n) (hA : A.prob > 0) (hB : B.prob > 0) (t : Nat) :
    tail (full B) t-tail (full A) t =
      ∑ d∈range n,(h B d-h A d)*conv (full A) (full B) (t+(n-d)) := by
  rw [← conv_tail_diff (full A) (full B) t,conv_tail_formula B hB,conv_tail_formula A hA,
    ← sum_sub_distrib]
  apply sum_congr rfl
  intro d hd
  rw [conv_comm (full B) (full A)]
  ring

end RiisKernelIdentity
#print axioms RiisKernelIdentity.tail_formula
#print axioms RiisKernelIdentity.tail_difference


namespace RiisKernelIdentity
open RiisUnequal

theorem full_bounded_summable {n : Nat} (A : Law n) (g : Nat→Real)
    (hg : ∀ t, |g t| ≤ 1) : Summable (fun t => full A t*g t) := by
  apply Summable.of_norm_bounded (full A) (full_summable A)
  intro i
  rw [Real.norm_eq_abs,abs_mul,abs_of_nonneg (full_nonneg A i)]
  exact mul_le_of_le_one_right (full_nonneg A i) (hg i)

theorem full_tsum_shift {n : Nat} (A : Law n) (g : Nat→Real)
    (hg : ∀ t, |g t| ≤ 1) :
    (∑' t, full A t*g t)=∑' s,A.mass s*g (s+n) := by
  have HS := full_bounded_summable A g hg
  rw [← HS.sum_add_tsum_nat_add n, sum_eq_zero (fun i hi => by rw [full_zero A i (mem_range.mp hi),zero_mul])]
  simp only [zero_add]
  have H (i : Nat) : full A (i+n)=A.mass i := by rw [Nat.add_comm i n,full_shift]
  simp_rw [H]

def expectation {n : Nat} (B : Law n) (i : Nat) : Real :=
  ∑' j, full B j*payoff i j

theorem full_expectation {n : Nat} (B : Law n) (i : Nat) :
    expectation B i = ∑' j,B.mass j*payoff i (j+n) := by
  exact full_tsum_shift B (fun j=> payoff i j) (fun j=> payoff_bound i j)

theorem expectation_bound {n : Nat} (B : Law n) (i : Nat) :
    |expectation B i| ≤ 1 := by
  rw [full_expectation]
  exact bounded_expectation B i n

theorem score_full {m n : Nat} (A : Law m) (B : Law n) :
    score A B m n = ∑' i, full A i*expectation B i := by
  rw [full_tsum_shift A (expectation B) (expectation_bound B)]
  unfold score
  simp_rw [full_expectation]

def prefixSum (f : Nat→Real) (k : Nat) : Real := ∑ i∈range k,f i
def clipped {n : Nat} (A : Law n) (k i : Nat) : Real := if i < k then full A i else 0

theorem clipped_summable {n : Nat} (A : Law n) (k : Nat) : Summable (clipped A k) := by
  apply Summable.of_nonneg_of_le _ _ (full_summable A)
  · intro i; unfold clipped; split <;> first | exact full_nonneg A i | exact le_rfl
  · intro i; unfold clipped; split <;> first | exact le_rfl | exact full_nonneg A i

theorem clipped_sum {n : Nat} (A : Law n) (k : Nat) :
    ∑' i,clipped A k i=prefixSum (full A) k := by
  rw [← (clipped_summable A k).sum_add_tsum_nat_add k]
  have H (i : Nat) : clipped A k (i+k)=0 := by simp [clipped,show ¬i+k < k by omega]
  simp_rw [H,tsum_zero,add_zero]
  unfold prefixSum
  apply sum_congr rfl
  intro i hi
  simp [clipped,mem_range.mp hi]

theorem expectation_cdf {n : Nat} (A : Law n) (i : Nat) :
    expectation A i=1-cdf (full A) i-prefixSum (full A) i := by
  have H (j : Nat) : full A j*payoff i j =
      full A j-clipped A (i+1) j-clipped A i j := by
    unfold payoff clipped
    split_ifs <;> try ring
    all_goals omega
  unfold expectation
  simp_rw [H]
  rw [Summable.tsum_sub ((full_summable A).sub (clipped_summable A (i+1))) (clipped_summable A i),
      Summable.tsum_sub (full_summable A) (clipped_summable A (i+1)),
      full_sum,clipped_sum,clipped_sum]
  rfl

theorem expectation_tail {n : Nat} (A : Law n) (i : Nat) (hi : 0 < i) :
    expectation A i=tail (full A) i+tail (full A) (i-1)-1 := by
  rw [expectation_cdf]
  unfold tail prefixSum cdf
  rw [show i-1+1=i by omega]
  ring

theorem full_le_one {n : Nat} (A : Law n) (i : Nat) : full A i ≤ 1 := by
  have H := (full_summable A).sum_le_tsum {i} (fun j _=> full_nonneg A j)
  simpa [full_sum] using H

theorem cdf_le_one {n : Nat} (A : Law n) (i : Nat) : cdf (full A) i ≤ 1 := by
  have H := (full_summable A).sum_le_tsum (range (i+1)) (fun j _=> full_nonneg A j)
  simpa [cdf,full_sum] using H

theorem conv_full_nonneg {m n : Nat} (A : Law m) (B : Law n) (i : Nat) :
    0 ≤ conv (full A) (full B) i := by
  unfold conv
  exact sum_nonneg (fun j hj=> mul_nonneg (full_nonneg A j) (full_nonneg B _))

theorem conv_full_le_one {m n : Nat} (A : Law m) (B : Law n) (i : Nat) :
    conv (full A) (full B) i ≤ 1 := by
  unfold conv
  calc
    _ ≤ ∑ j∈range (i+1),full A j := by
      apply sum_le_sum
      intro j hj
      exact mul_le_of_le_one_right (full_nonneg A j) (full_le_one B _)
    _ ≤ _ := cdf_le_one A i

/-- The opponent kernel, written with the tester's completion time as the
    summation variable. The standard form with pi(t) as the variable is a
    shift of these two terms. -/
def kernel {n : Nat} (A B : Law n) (d : Nat) : Real :=
  ∑' i,full A i*(conv (full A) (full B) (i+(n-d))+
    conv (full A) (full B) (i-1+(n-d)))

theorem kernel_term_summable {n : Nat} (A B : Law n) (d : Nat) :
    Summable (fun i=> full A i*(conv (full A) (full B) (i+(n-d))+
      conv (full A) (full B) (i-1+(n-d)))) := by
  apply Summable.of_nonneg_of_le _ _ ((full_summable A).mul_right 2)
  · intro i
    exact mul_nonneg (full_nonneg A i) (add_nonneg (conv_full_nonneg A B _) (conv_full_nonneg A B _))
  · intro i
    apply mul_le_mul_of_nonneg_left _ (full_nonneg A i)
    linarith [conv_full_le_one A B (i+(n-d)),conv_full_le_one A B (i-1+(n-d))]

/-- The exact source kernel identity for an actual normalized renewal law.
    Coefficient d corresponds to border length n-d. -/
theorem score_kernel_identity {n : Nat} (A B : Law n) (hn : 0 < n)
    (hA : 0 < A.prob) (hB : 0 < B.prob) :
    score A B n n = ∑ d∈range n, (h B d-h A d)*kernel A B d := by
  have Hself : score A A n n=0 := by linarith [score_swap A A n n]
  have H0 : (∑' i,full A i*expectation A i)=0 := by rwa [← score_full]
  rw [score_full]
  have Hdiff : (∑' i, full A i*expectation B i)=
      ∑' i,full A i*(expectation B i-expectation A i) := by
    simp_rw [mul_sub]
    rw [Summable.tsum_sub (full_bounded_summable A _ (expectation_bound B))
      (full_bounded_summable A _ (expectation_bound A)),H0,sub_zero]
  rw [Hdiff]
  have Hpoint (i : Nat) : full A i*(expectation B i-expectation A i)=
      ∑ d∈range n,(h B d-h A d)*
        (full A i*(conv (full A) (full B) (i+(n-d))+
          conv (full A) (full B) (i-1+(n-d)))) := by
    by_cases hi : i=0
    · subst i
      simp [full_zero A 0 hn]
    · rw [expectation_tail B i (Nat.pos_of_ne_zero hi),expectation_tail A i (Nat.pos_of_ne_zero hi)]
      have HE : tail (full B) i+tail (full B) (i-1)-1-
          (tail (full A) i+tail (full A) (i-1)-1) =
        (tail (full B) i-tail (full A) i)+(tail (full B) (i-1)-tail (full A) (i-1)) := by ring
      rw [HE,tail_difference A B hA hB,tail_difference A B hA hB,
        ← sum_add_distrib,mul_sum]
      apply sum_congr rfl
      intro d hd
      ring
  simp_rw [Hpoint]
  rw [Summable.tsum_finsetSum (fun d _ => (kernel_term_summable A B d).mul_left (h B d-h A d))]
  simp_rw [tsum_mul_left,kernel]

end RiisKernelIdentity
#print axioms RiisKernelIdentity.score_kernel_identity

