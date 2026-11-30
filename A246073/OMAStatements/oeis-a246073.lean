import Mathlib.Analysis.Real.Sqrt
import Mathlib.Data.Fintype.Perm
import Mathlib.GroupTheory.Perm.Basic
import Mathlib.Order.LiminfLimsup

/-!
# Kotešovec's lower limit for A246073

Source: https://oeis.org/A246073 (Václav Kotešovec, 2014).
Text credit: OEIS Foundation, CC BY-SA 4.0.
Labels are zero-based. The source specifies the first three digits after the
decimal point of the lower limit. Values at zero do not affect that limit.
-/

namespace OMA.S_oeis_a246073

def count (n : ℕ) : ℕ := by
  classical
  exact Fintype.card {p : Equiv.Perm (Fin (2 * n)) //
    ∀ i : Fin (2 * n), i.val < n → (p ^ n) i = i}

noncomputable def normalized (n : ℕ) : ℝ :=
  (count n : ℝ) / ((Nat.factorial (n - 1) : ℝ) ^ 2 *
    4 ^ (n - 1) / Real.sqrt n)

theorem main : (1128 / 1000 : ℝ) ≤ Filter.liminf normalized Filter.atTop ∧
    Filter.liminf normalized Filter.atTop < (1129 / 1000 : ℝ) := by
  sorry

end OMA.S_oeis_a246073
