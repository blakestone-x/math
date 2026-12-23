import Mathlib
import DualDPFullFormal

namespace DualDPStirling

/-- Number of set partitions with d already distinguished nonempty classes,
    k new elements, and j new nonempty classes. First-element recurrence. -/
def stir (d : Nat) : Nat → Nat → Nat
  | 0, 0 => 1
  | 0, _+1 => 0
  | k+1, 0 => d * stir d k 0
  | k+1, j+1 => d * stir d k (j+1) + stir (d+1) k j

theorem from_zero_new (d k : Nat) :
    stir d (k+1) 0 = d * stir d k 0 := rfl

/-- The equivalent last-element recurrence, crucial for weighted Stirling count. -/
theorem from_last (d k j : Nat) :
    stir d (k+1) (j+1) = (d+j+1)*stir d k (j+1)+stir d k j := by
  induction k generalizing d j with
  | zero =>
    cases j <;> simp [stir]
  | succ k ih =>
    cases j with
    | zero =>
      change d * stir d (k+1) 1 + stir (d+1) (k+1) 0 =
        (d+1) * stir d (k+1) 1 + stir d (k+1) 0
      conv_lhs => rw [ih d 0, from_zero_new (d+1) k]
      conv_rhs => rw [show stir d (k+1) 1 = d*stir d k 1+stir (d+1) k 0 by rfl, from_zero_new d k]
      ring
    | succ j =>
      change d * stir d (k+1) (j+1+1) + stir (d+1) (k+1) (j+1) =
        (d+(j+1)+1)*stir d (k+1) (j+1+1)+stir d (k+1) (j+1)
      conv_lhs => rw [ih d (j+1),ih (d+1) j]
      conv_rhs => rw [show stir d (k+1) (j+1+1) = d*stir d k (j+1+1)+stir (d+1) k (j+1) by rfl, show stir d (k+1) (j+1) = d*stir d k (j+1)+stir (d+1) k j by rfl]
      ring


/-- Standard Stirling numbers of the second kind by the last-element recurrence. -/
def stirlingSecond : Nat → Nat → Nat
  | 0, 0 => 1
  | 0, _+1 => 0
  | _+1, 0 => 0
  | k+1, j+1 => (j+1)*stirlingSecond k (j+1)+stirlingSecond k j

theorem stir_zero_eq_standard (k j : Nat) :
    stir 0 k j = stirlingSecond k j := by
  induction k generalizing j with
  | zero => cases j <;> rfl
  | succ k ih =>
    cases j with
    | zero => simp [stir,stirlingSecond]
    | succ j =>
      rw [from_last]
      simp only [Nat.zero_add,stirlingSecond,ih]

end DualDPStirling
#print axioms DualDPStirling.from_last
#print axioms DualDPStirling.stir_zero_eq_standard


namespace DualDPStirling
open scoped BigOperators

def weight (m j : Nat) : Nat := 2^j * m.descFactorial j

theorem desc_shift (m j : Nat) :
    m.descFactorial (j+1) = m * (m-1).descFactorial j := by
  induction j with
  | zero => simp
  | succ j ih =>
    rw [Nat.descFactorial_succ, ih, Nat.descFactorial_succ]
    have H : m-(j+1) = m-1-j := by omega
    rw [H]
    ring

theorem weight_shift (m j : Nat) :
    weight m (j+1) = 2*m*weight (m-1) j := by
  simp only [weight,pow_succ,desc_shift]
  ring

def weighted (h k d : Nat) : Nat :=
  ∑ j ∈ Finset.range (h-d+1), weight (h-d) j * stir d k j

theorem weighted_base (h d : Nat) : weighted h 0 d = 1 := by
  unfold weighted
  rw [Finset.sum_range_succ']
  simp [stir,weight]

theorem stir_step_ite (d k j : Nat) :
    stir d (k+1) j =
      d*stir d k j + (if j=0 then 0 else stir (d+1) k (j-1)) := by
  cases j <;> simp [stir]

theorem weighted_step (h k d : Nat) (hd : d < h) :
    weighted h (k+1) d =
      d*weighted h k d + (2*(h-d))*weighted h k (d+1) := by
  unfold weighted
  simp_rw [stir_step_ite, Nat.mul_add]
  rw [Finset.sum_add_distrib]
  have H₁ :
    (∑ j ∈ Finset.range (h-d+1), weight (h-d) j * (d*stir d k j)) =
      d * (∑ j ∈ Finset.range (h-d+1), weight (h-d) j * stir d k j) := by
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro j hj
    ring
  rw [H₁]
  congr 1
  rw [Finset.sum_range_succ']
  simp only [Nat.add_one_ne_zero, if_false, Nat.add_sub_cancel, if_true, mul_zero, add_zero]
  simp_rw [weight_shift, Nat.mul_assoc]
  rw [← Finset.mul_sum]
  have E : h-d = h-(d+1)+1 := by omega
  have E' : h-d-1 = h-(d+1) := by omega
  rw [E', E]
  congr 1
  rw [Finset.mul_sum]

theorem stir_zero_new_pow (d k : Nat) : stir d k 0 = d^k := by
  induction k <;> simp [stir,pow_succ, *, Nat.mul_comm]

theorem weighted_cap (h k d : Nat) (hd : h ≤ d) :
    weighted h k d = d^k := by
  simp [weighted,Nat.sub_eq_zero_of_le hd,weight,stir_zero_new_pow]

end DualDPStirling

namespace DualDPStirling
open scoped BigOperators

theorem weighted_eq_potential (h k d : Nat) (hd : d ≤ h) :
    (weighted h k d : Int) = DualDP.potential h k d := by
  induction k generalizing d with
  | zero =>
    rw [weighted_base]
    rfl
  | succ k ih =>
    by_cases he : d=h
    · subst d
      rw [weighted_cap h (k+1) h (le_refl h), DualDP.potential_cap h (k+1) h (le_refl h)]
      push_cast
      rfl
    · have H : d<h := by omega
      rw [weighted_step h k d H,DualDP.potential_step h k d hd]
      push_cast [Nat.cast_sub hd]
      rw [ih d hd, ih (d+1) (by omega)]
      ring

theorem stir_above (d k j : Nat) (H : k<j) :
    stir d k j=0 := by
  induction k generalizing d j with
  | zero =>
    cases j with
    | zero => omega
    | succ j => rfl
  | succ k ih =>
    cases j with
    | zero => omega
    | succ j =>
      change d*stir d k (j+1)+stir (d+1) k j = 0
      rw [ih d (j+1) (by omega),ih (d+1) j (by omega)]
      simp

theorem weighted_initial_closed (h n : Nat) :
    weighted h n 0 =
      ∑ j ∈ Finset.range (min h n+1), 2^j * h.descFactorial j * stirlingSecond n j := by
  unfold weighted
  simp only [Nat.sub_zero,weight,stir_zero_eq_standard]
  symm
  apply Finset.sum_subset
  · intro j hj
    simp only [Finset.mem_range] at hj ⊢
    omega
  · intro j hj hj'
    simp only [Finset.mem_range] at hj hj'
    have H : n<j := by omega
    rw [← stir_zero_eq_standard, stir_above 0 n j H]
    simp

/-- Closed exact Stirling formula for the actual antipodal cover count. -/
theorem antipodal_closed_stirling (h : Nat) (vs : List Nat) (hnd : vs.Nodup) :
    CoverCount.coverCount (DualDP.antipodalFullCover h).pal vs (fun _ _ => false)
      (DualDP.antipodalFullCover h).bad =
      ∑ j ∈ Finset.range (min h vs.length+1), 2^j * h.descFactorial j * stirlingSecond vs.length j := by
  have H := DualDP.antipodal_attains h vs hnd
  rw [← weighted_eq_potential h vs.length 0 (Nat.zero_le h)] at H
  exact (Int.ofNat.inj H).trans (weighted_initial_closed h vs.length)

/-- Full maximum theorem expressed as the closed Stirling sum, for every finite full cover. -/
theorem finite_palette_closed_stirling_upper (h : Nat) (C : DualDP.FinitePaletteCover h)
    (vs : List Nat) (hnd : vs.Nodup) (hn : 1 ≤ vs.length) :
    CoverCount.coverCount C.pal vs (fun _ _ => false)
      (fun v w a b => C.matchLabel v w a == b) ≤
      ∑ j ∈ Finset.range (min h vs.length+1), 2^j * h.descFactorial j * stirlingSecond vs.length j := by
  exact (DualDP.finite_palette_extremal C vs hnd hn).trans_eq (antipodal_closed_stirling h vs hnd)

end DualDPStirling
#print axioms DualDPStirling.weight_shift
#print axioms DualDPStirling.weighted_step
#print axioms DualDPStirling.weighted_eq_potential
#print axioms DualDPStirling.weighted_initial_closed
#print axioms DualDPStirling.antipodal_closed_stirling
#print axioms DualDPStirling.finite_palette_closed_stirling_upper
