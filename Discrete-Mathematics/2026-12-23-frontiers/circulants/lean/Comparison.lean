import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Nat.Prime.Defs
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-! An exact comparison of the order with the square of the degree.
All constants in the strict inequality are natural numbers. -/

namespace Lewis
open Finset

private theorem constants :
    2*(18*((10:ℕ)^20 + 10^12)^19)^2 < 5*(130*((10:ℕ)^20)^19*((10:ℕ)^20)^19) := by
  decide +kernel

theorem compare (x : ℕ) (hx : 10^25 ≤ x) (p : Fin 19 → ℕ)
    (hp : ∀ i, Nat.Prime (p i) ∧ 10^20*x < p i ∧ p i ≤ (10^20+1)*x)
    (d : ℕ) (hd : d ≤ 18 * ((10^20 + 10^12) * x)^19) :
    2*d^2 < 5 * ((130 * ∏ i, (p i - 1)) * ∏ i, p i) ∧
    x^2 + 3 ≤ (130 * ∏ i, (p i - 1)) * ∏ i, p i := by
  have hx' : 0 < x := by omega
  have prod (f : Fin 19 → ℕ) (hf : ∀ i, 10^20*x ≤ f i) :
      (10^20*x)^19 ≤ ∏ i, f i := by
    have h : (∏ _ : Fin 19, 10^20*x) ≤ ∏ i, f i := prod_le_prod fun i _ => hf i
    simpa using h
  have h₁ := prod (fun i => p i-1) (fun i => Nat.le_sub_one_of_lt (hp i).2.1)
  have h₂ := prod p (fun i => (hp i).2.1.le)
  have hlo := Nat.mul_le_mul (Nat.mul_le_mul_left 130 h₁) h₂
  constructor
  · calc
      _ ≤ 2*(18 * ((10^20+10^12)*x)^19)^2 := Nat.mul_le_mul_left _ (Nat.pow_le_pow_left hd 2)
      _ = 2*(18*(10^20+10^12)^19)^2*x^38 := by
        rw [mul_pow _ x, ← mul_assoc, mul_pow (_ * _), ← pow_mul, mul_assoc 2 _ _]
      _ < 5*(130*(10^20)^19*(10^20)^19)*x^38 :=
        Nat.mul_lt_mul_of_pos_right constants (by positivity)
      _ = 5*(130*(10^20*x)^19*(10^20*x)^19) := by ring
      _ ≤ _ := Nat.mul_le_mul_left 5 hlo
  · have hx₁ : x ≤ (10^20*x)^19 := by
      calc
        _ ≤ 10^20*x := Nat.le_mul_of_pos_left _ (by decide)
        _ ≤ _ := Nat.le_self_pow (by decide) _
    have h3 := Nat.mul_le_mul (Nat.mul_le_mul_left 130 hx₁) hx₁
    rw [mul_assoc, ← sq] at h3
    have h4 : 0 < x^2 := by positivity
    exact (show x^2 + 3 ≤ 130*x^2 by omega).trans (h3.trans hlo)

#print axioms compare
end Lewis
