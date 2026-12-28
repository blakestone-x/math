import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-! Pairing and aggregation in the finite tree proof.
Use counting measure on the original leaves, so no equal-size assumption
on the atoms of a partition is needed. -/
noncomputable section
namespace Packing
open Finset
variable {Ω : Type*} [Fintype Ω]

/-- A binary split tested against one vector. -/
theorem split_bound (Z A a r s t : ℝ)
    (hA : 16 * A^2 ≤ Z) (har : a^2 + r^2 ≤ Z)
    (hs : |s| ≤ |A| + |r| / 8)
    (ht : |t| ≤ (|r| + 4 * (|A| + |a|)) / 1000) :
    s^2 + t^2 ≤ Z := by
  have hs' := pow_le_pow_left₀ (abs_nonneg s) hs 2
  have ht' := pow_le_pow_left₀ (abs_nonneg t) ht 2
  have h1 := sq_nonneg (|A| - |r| / 8)
  have h2 := sq_nonneg (|r| - 4 * (|A| + |a|))
  have h3 := sq_nonneg (|A| - |a|)
  rw [sq_abs] at hs' ht'
  rw [← sq_abs A] at hA
  rw [← sq_abs a, ← sq_abs r] at har
  nlinarith [sq_nonneg |A|, sq_nonneg |a|, sq_nonneg |r|]

/-- The state can depend on the final leaf. We charge the output only on
selected transitions. The last term is permitted to have either sign if
its sum is zero, as for the martingale cross term. -/
theorem selected_energy (n : ℕ) (E D I cross : ℕ → Ω → ℝ)
    (terminal : ∀ x, 0 ≤ E n x)
    (step : ∀ t < n, ∀ x, E (t+1) x ≤ E t x - D t x / 2 + 3 * I t x + cross t x)
    (orthogonal : ∀ t < n, ∑ x, cross t x = 0) :
    (∑ t ∈ range n, ∑ x, D t x) ≤
        2 * (∑ x, E 0 x) + 6 * (∑ t ∈ range n, ∑ x, I t x) := by
  have bound : ∀ k ≤ n, 2 * (∑ x, E k x) + (∑ t ∈ range k, ∑ x, D t x) ≤
        2 * (∑ x, E 0 x) + 6 * (∑ t ∈ range k, ∑ x, I t x) := by
    intro k
    induction k with
    | zero => intro _; simp
    | succ k ih =>
      intro hk
      have hk' : k < n := hk
      have h := sum_le_sum (s := univ) (fun x _ => step k hk' x)
      simp only [sum_add_distrib, sum_sub_distrib, ← sum_div,
        ← mul_sum, orthogonal k hk'] at h
      rw [sum_range_succ, sum_range_succ]
      linarith [ih hk'.le]
  linarith [bound n le_rfl, sum_nonneg (s := univ) (fun x _ => terminal x)]

/-- Transfer from successful transitions to every node, including the
error from replacing the varying state with its conditional mean.
D is the selected energy, B the energy of the adapted approximation
and R a squared error bound. -/
theorem all_energy (n : ℕ) (E D I cross B R : ℕ → Ω → ℝ) (c : ℝ)
    (terminal : ∀ x, 0 ≤ E n x)
    (step : ∀ t < n, ∀ x, E (t+1) x ≤ E t x - D t x / 2 + 3 * I t x + cross t x)
    (orthogonal : ∀ t < n, ∑ x, cross t x = 0)
    (a : ℕ → Ω → ℝ)
    (mass : ∀ t < n, c * (∑ x, B t x) ≤ ∑ x, a t x * B t x)
    (err : ∀ t < n, ∀ x, a t x * B t x ≤ 2 * D t x + 2 * R t x) :
    c * (∑ t ∈ range n, ∑ x, B t x) ≤ 4 * (∑ x, E 0 x)
      + 12 * (∑ t ∈ range n, ∑ x, I t x)
      + 2 * (∑ t ∈ range n, ∑ x, R t x) := by
  have aux (t : ℕ) (ht : t ∈ range n) :
      c * (∑ x, B t x) ≤ 2 * (∑ x, D t x) + 2 * (∑ x, R t x) := by
    rw [mem_range] at ht
    apply (mass t ht).trans
    rw [mul_sum, mul_sum, ← sum_add_distrib]
    exact sum_le_sum fun x _ => err t ht x
  have h := sum_le_sum aux
  simp only [sum_add_distrib, ← mul_sum] at h
  linarith [selected_energy n E D I cross terminal step orthogonal]

#print axioms split_bound
#print axioms selected_energy
#print axioms all_energy
end Packing
