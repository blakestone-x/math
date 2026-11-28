import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-! Closed forms for the first three columns of the interior-peak insertion
recurrence, indexed by m = t+1. Multipliers 4 and 16 avoid division. -/
namespace CyclicPeaks

def peak0 : ℕ → ℤ
  | 0 => 1
  | t+1 => 2 * peak0 t

def peak1 : ℕ → ℤ
  | 0 => 0
  | t+1 => 4 * peak1 t + t * peak0 t

def peak2 : ℕ → ℤ
  | 0 => 0
  | t+1 => 6 * peak2 t + ((t : ℤ) - 2) * peak1 t

theorem three_columns (t : ℕ) :
    peak0 t = 2^t ∧
    4 * peak1 t = 2^t * (2 * 2^t - 2*t - 2) ∧
    16 * peak2 t = 2^t * (3 * 3^t - 4 * (t : ℤ) * 2^t + 2*t^2 - 3) := by
  induction t with
  | zero => decide
  | succ t ih =>
    obtain ⟨h0,h1,h2⟩ := ih
    simp only [peak0, peak1, peak2, Nat.cast_succ, pow_succ]
    constructor
    · rw [h0]; ring
    constructor
    · linear_combination 4*h1 + 4*(t:ℤ)*h0
    · linear_combination 6*h2 + 4*((t:ℤ)-2)*h1

end CyclicPeaks
