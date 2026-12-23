import Mathlib
import RiisP16NormalizationFormal
/-! Genuine border-profile descriptor coverage: elementary period difference
    under n≥a+b, greatest common divisor period, and exact long-border
    composition chains for overlapping least periods. -/
open Finset
open scoped BigOperators
namespace RiisBorderPeriods
open RiisUnequal RiisProfile RiisBorderGeometry RiisBorderCounts
set_option maxHeartbeats 2000000

def period (w : Bits) (n d : Nat) : Prop :=
  d ≤ n ∧ ∀ i, i+d < n → w (i+d)=w i

theorem period_iff_overlap (w : Bits) (n d : Nat) (hd : d ≤ n) :
    period w n d ↔ overlap w n d := by
  constructor
  · intro H i hi
    rw [Nat.add_comm]
    exact H.2 i (by omega)
  · intro H
    refine ⟨hd,?_⟩
    intro i hi
    rw [Nat.add_comm]
    exact H i (by omega)

theorem border_iff_period (w : Bits) (n j : Nat) (hj : j ≤ n) :
    border w n j ↔ period w n (n-j) := by
  rw [period_iff_overlap w n (n-j) (Nat.sub_le _ _)]
  exact ⟨fun H=> H.2,fun H=>⟨hj,H⟩⟩

theorem period_zero (w : Bits) (n : Nat) : period w n 0 := by
  refine ⟨Nat.zero_le _,?_⟩
  intro i hi; rfl

theorem difference_period (w : Bits) (n a b : Nat)
    (ha : period w n a) (hb : period w n b) (hab : a ≤ b) (hsize : a+b ≤ n) :
    period w n (b-a) := by
  refine ⟨by omega,?_⟩
  intro i hi
  by_cases H : a ≤ i
  · have H1 := ha.2 (i-a) (by omega)
    have H2 := hb.2 (i-a) (by omega)
    rw [Nat.sub_add_cancel H] at H1
    rw [show i-a+b=i+(b-a) by omega] at H2
    exact H2.trans H1.symm
  · have H1 := hb.2 i (by omega)
    have H2 := ha.2 (i+(b-a)) (by omega)
    rw [show i+(b-a)+a=i+b by omega] at H2
    exact H2.symm.trans H1

theorem gcd_period (w : Bits) (n a b : Nat)
    (ha : period w n a) (hb : period w n b) (hsize : a+b ≤ n) :
    period w n (Nat.gcd a b) := by
  by_cases h0 : a=0
  · subst a; simpa using hb
  by_cases h1 : b=0
  · subst b; simpa using ha
  rcases le_total a b with h|h
  · rw [← Nat.gcd_sub_self_right h]
    exact gcd_period w n a (b-a) ha (difference_period w n a b ha hb h hsize) (by omega)
  · rw [← Nat.gcd_sub_self_left h]
    exact gcd_period w n (a-b) b (difference_period w n b a hb ha h (by omega)) hb (by omega)
termination_by a+b
decreasing_by all_goals omega

theorem period_multiple (w : Bits) (n d : Nat) (hd : period w n d) (k : Nat)
    (hk : k*d ≤ n) : period w n (k*d) := by
  induction k with
  | zero => simpa using period_zero w n
  | succ k ih =>
    have Hmul : (k+1)*d=k*d+d := Nat.succ_mul _ _
    have Hk : k*d ≤ n := by rw [Hmul] at hk;omega
    have H := ih Hk
    refine ⟨hk,?_⟩
    intro i hi
    rw [Hmul] at hi ⊢
    have H1 := H.2 i (by omega)
    have H2 := hd.2 (i+k*d) (by omega)
    rw [← Nat.add_assoc] 
    exact H2.trans H1

def leastPeriod (w : Bits) (n d : Nat) : Prop :=
  0 < d ∧ period w n d ∧ ∀ p, 0 < p→period w n p→d ≤ p

theorem short_period_multiple (w : Bits) (n d p : Nat)
    (hd : leastPeriod w n d) (hp : period w n p) (hsize : d+p ≤ n) :
    d∣p := by
  by_cases h0 : p=0
  · simp [h0]
  have HG := gcd_period w n d p hd.2.1 hp hsize
  have hgpos : 0 < Nat.gcd d p := Nat.gcd_pos_of_pos_left _ hd.1
  have H1 := hd.2.2 _ hgpos HG
  have H2 := Nat.gcd_le_left p hd.1
  have he : Nat.gcd d p=d := Nat.le_antisymm H2 H1
  rw [← he]
  exact Nat.gcd_dvd_right d p

/-- Every long border of a word of least period d has deleted length a
    multiple of d, and conversely. Requires only the elementary stronger
    sum-of-periods length condition, not the full Fine-Wilf theorem. -/
theorem long_border_iff (w : Bits) (n d j : Nat)
    (hd : leastPeriod w n d) (hj : j ≤ n) (hjd : d ≤ j) :
    border w n j ↔ d∣(n-j) := by
  rw [border_iff_period w n j hj]
  constructor
  · intro hp
    exact short_period_multiple w n d (n-j) hd hp (by omega)
  · rintro ⟨k,hk⟩
    rw [hk,Nat.mul_comm]
    exact period_multiple w n d hd.2.1 k (by rw [Nat.mul_comm,← hk];omega)

theorem period_shift (w : Bits) (n d : Nat) (hd : period w n d) (k i : Nat)
    (hi : k*d+i < n) : w (k*d+i)=w i := by
  have H := period_multiple w n d hd k (by omega)
  rw [Nat.add_comm]
  exact H.2 i (by omega)

theorem ones_block_add (w : Bits) (n d : Nat) (hd : period w n d) (k r : Nat)
    (hkr : k*d+r ≤ n) : ones w (k*d+r)=ones w (k*d)+ones w r := by
  unfold ones
  rw [sum_range_add]
  congr 1
  apply sum_congr rfl
  intro i hi
  rw [period_shift w n d hd k i (by have := mem_range.mp hi;omega)]

theorem ones_period_multiple (w : Bits) (n d : Nat) (hd : period w n d) (k : Nat)
    (hk : k*d ≤ n) : ones w (k*d)=k*ones w d := by
  induction k with
  | zero => simp [ones]
  | succ k ih =>
    have Hmul : (k+1)*d=k*d+d := Nat.succ_mul _ _
    rw [Hmul] at hk ⊢
    rw [ones_block_add w n d hd k d hk,ih (by omega)]
    rw [Nat.succ_mul]

theorem ones_period_prefix (w : Bits) (n d : Nat) (hd : period w n d) (k r : Nat)
    (hkr : k*d+r ≤ n) : ones w (k*d+r)=k*ones w d+ones w r := by
  rw [ones_block_add w n d hd k r hkr,ones_period_multiple w n d hd k (by omega)]

theorem period_full_count (w : Bits) (n d : Nat) (hd : period w n d) :
    ones w n=(n/d)*ones w d+ones w (n%d) := by
  have H : (n/d)*d+n%d=n := by simpa [Nat.mul_comm] using Nat.div_add_mod n d
  have E := ones_period_prefix w n d hd (n/d) (n%d) (by omega)
  rwa [H] at E

theorem period_chain_count (w : Bits) (n d k : Nat) (hd : period w n d) (hk : k ≤ n/d) :
    ones w (n-k*d)=ones w n-k*ones w d ∧
    (n-k*d)-ones w (n-k*d)=(n-ones w n)-k*(d-ones w d) := by
  let q := n/d
  let r := n%d
  have Hn : q*d+r=n := by simpa [Nat.mul_comm] using Nat.div_add_mod n d
  have Hprod : (q-k)*d+k*d=q*d := by rw [← Nat.add_mul,Nat.sub_add_cancel hk]
  have Hlen : n-k*d=(q-k)*d+r := by omega
  have H1 : ones w n=q*ones w d+ones w r := by
    have E := ones_period_prefix w n d hd q r (by omega)
    rwa [Hn] at E
  have H2 := ones_period_prefix w n d hd (q-k) r (by omega)
  rw [← Hlen] at H2
  have Honesprod : (q-k)*ones w d+k*ones w d=q*ones w d := by rw [← Nat.add_mul,Nat.sub_add_cancel hk]
  have Hdz : k*(d-ones w d)=k*d-k*ones w d := Nat.mul_sub_left_distrib _ _ _
  have Hld := ones_le w d
  have Hmk : k*ones w d ≤ k*d := Nat.mul_le_mul_left _ Hld
  have Hfull := ones_le w n
  have Hpart := ones_le w (n-k*d)
  omega

theorem remainder_border (w : Bits) (n d : Nat) (hd : period w n d) :
    border w n (n%d) := by
  have H : (n/d)*d+n%d=n := by simpa [Nat.mul_comm] using Nat.div_add_mod n d
  have hr : n%d ≤ n := by omega
  rw [border_iff_period w n (n%d) hr,show n-n%d=(n/d)*d by omega]
  exact period_multiple w n d hd (n/d) (by omega)

theorem disjoint_border_counts (w : Bits) (n j : Nat) (hsize : 2*j ≤ n)
    (hj : border w n j) :
    2*ones w j ≤ ones w n ∧ 2*(j-ones w j)≤ n-ones w n := by
  have H : ones w n=ones w (n-j)+ones w j := by
    have E : ones w (n-j+j)=ones w (n-j)+ones w j := by
      unfold ones
      rw [sum_range_add]
      congr 1
      apply sum_congr rfl
      intro i hi
      rw [hj.2 i (by have := mem_range.mp hi;omega)]
    rwa [Nat.sub_add_cancel hj.1] at E
  have H1 := ones_mono w (show j ≤ n-j by omega)
  have H2 := zeros_mono w (show j ≤ n-j by omega)
  have H3 := ones_le w j
  have H4 := ones_le w (n-j)
  omega

end RiisBorderPeriods
#print axioms RiisBorderPeriods.long_border_iff
#print axioms RiisBorderPeriods.period_chain_count
#print axioms RiisBorderPeriods.disjoint_border_counts

