import Mathlib.RingTheory.Coprime.Basic
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! The digit on two ordinary fibers. We solve modulo r and p,
then correct the carry without disturbing either congruence. -/
namespace Lewis

private theorem centeredDigit (s r : ℤ) (hr : 0 < r) :
    ∃ x k : ℤ, 2* |x| ≤ r ∧ x = s + r*k := by
  have h := Int.emod_add_mul_ediv s r
  have h₀ := Int.emod_nonneg s hr.ne'
  have h₁ := Int.emod_lt_of_pos s hr
  by_cases hm : 2*(s%r) ≤ r
  · refine ⟨s%r, -(s/r), ?_, ?_⟩
    · rw [abs_of_nonneg h₀]
      exact hm
    · linear_combination h
  · refine ⟨s%r-r, -(s/r)-1, ?_, ?_⟩
    · rw [abs_of_neg (by omega : s%r-r < 0)]
      omega
    · linear_combination h

private theorem carryDigit (y p r : ℤ) (hr : 0 < r) (hh : 2* |y| ≤ p+r) :
    ∃ k : ℤ, |k| ≤ 1 ∧ 2* |y-r*k| ≤ r+|p-r| := by
  have hm := le_abs_self y
  have hn := neg_le_abs y
  have hp := le_abs_self (p-r)
  have hz := abs_nonneg (p-r)
  by_cases h : r < 2*y
  · refine ⟨1, by decide, ?_⟩
    rw [mul_one, abs_eq_max_neg]
    omega
  by_cases h' : 2*y < -r
  · refine ⟨-1, by decide, ?_⟩
    rw [mul_neg_one, abs_eq_max_neg]
    omega
  · refine ⟨0, by decide, ?_⟩
    rw [mul_zero, abs_eq_max_neg]
    omega

theorem pairDigit (p r i j H : ℤ) (hp : 0 < p) (hr : 0 < r)
    (hi : |i| ≤ 1000000000) (hj : |j| ≤ 1000000000) (hne : i ≠ j)
    (hd : i-j ∣ j) (hc : IsCoprime (i-j) p)
    (hh : r + 10000000000 * |p-r| + 10 ≤ 2*H) (s z : ℤ) :
    ∃ x y : ℤ, |x| ≤ H ∧ |y| ≤ H ∧ (x+y-s)%r = 0 ∧ (i*x+j*y-z)%p = 0 := by
  obtain ⟨a,b,hab⟩ := hc
  obtain ⟨c,hc⟩ := hd
  obtain ⟨m,l,hm,hl⟩ := centeredDigit s r hr
  obtain ⟨x,q,hx,hq⟩ := centeredDigit (a*(z-j*m)) p hp
  have hy : 2* |m-x| ≤ p+r := by linarith [abs_sub m x]
  obtain ⟨k,hk,hky⟩ := carryDigit (m-x) p r hr hy
  let w := c*(r-p)*k
  have hmod : (i-j)*w = j*(r-p)*k := by
    unfold w
    linear_combination -(r-p)*k*hc
  have hc' : |c| ≤ 1000000000 := by
    have he := Int.one_le_abs (sub_ne_zero.mpr hne)
    calc
      |c| ≤ |i-j| * |c| := le_mul_of_one_le_left (abs_nonneg c) he
      _ = |j| := by rw [← abs_mul, ← hc]
      _ ≤ max |i| |j| := le_max_right _ _
      _ ≤ _ := max_le hi hj
  have hw : |w| ≤ 1000000000* |p-r| := by
    unfold w
    rw [abs_mul, abs_mul, abs_sub_comm r p]
    exact (mul_le_mul_of_nonneg_left hk (mul_nonneg (abs_nonneg _) (abs_nonneg _))).trans
      (by rw [mul_one]; exact mul_le_mul_of_nonneg_right hc' (abs_nonneg _))
  have h₀ := abs_nonneg (p-r)
  have h₁ := le_abs_self (p-r)
  refine ⟨x+w, (m-x-r*k)-w, ?_, ?_, ?_, ?_⟩
  · linarith [abs_add_le x w]
  · linarith [abs_sub (m-x-r*k) w]
  · apply Int.emod_eq_zero_of_dvd
    refine ⟨l-k, ?_⟩
    linear_combination hl
  · apply Int.emod_eq_zero_of_dvd
    refine ⟨(i-j)*q-b*(z-j*m)-j*k, ?_⟩
    linear_combination (i-j)*hq + (z-j*m)*hab + hmod

#print axioms pairDigit
end Lewis
