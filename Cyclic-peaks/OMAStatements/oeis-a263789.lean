import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Data.Fintype.Perm

/-!
# Fixed columns of the cyclic-valley triangle

Source: https://oeis.org/A263789 (Václav Kotešovec, 2015).
Text credit: OEIS Foundation, CC BY-SA 4.0.
For a nonempty word its two neighbors use modular indices. The empty word
contributes one to column zero. Powers are given as natural powers because
for each fixed positive k the exponents agree with the source when n ≥ 2*k.
-/

namespace OMA.S_oeis_a263789

def count : ℕ → ℕ → ℕ
  | 0, k => if k = 0 then 1 else 0
  | n + 1, k => by
    classical
    exact Fintype.card {p : Equiv.Perm (Fin (n + 1)) //
      (Finset.univ.filter (fun i : Fin (n + 1) =>
        p i < p (i - 1) ∧ p i < p (i + 1))).card = k}

open Filter
open scoped Topology

theorem main : ∀ k : ℕ, 0 < k →
    Tendsto (fun n : ℕ => (count n k : ℝ) /
      ((n : ℝ) * 2 ^ (n - 2 * k) * (k : ℝ) ^ (n - 1))) atTop (𝓝 1) := by
  sorry

end OMA.S_oeis_a263789
