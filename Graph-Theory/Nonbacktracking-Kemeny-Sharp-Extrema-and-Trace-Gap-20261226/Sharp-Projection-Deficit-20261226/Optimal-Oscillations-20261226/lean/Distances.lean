import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.FieldSimp
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

/-!
Finite distance comparison from the review in reviews/ties.md and
the scale change in the terminal problem. The prefix mass hypotheses
are inputs to the first result. The frontier identities are inputs
to the doubling result.
-/
namespace OptimalDistances
open Finset

-- s and h are sequences of nonroot internal subtree masses.
-- s n repeats the last entry when the list has n entries.
theorem prefix_gap (N : ℝ) (s h : ℕ → ℝ) (n : ℕ)
    (ordered : ∀ i < n, s i ≤ s (i+1))
    (partialSums : ∀ k ≤ n, 0 ≤ ∑ i ∈ range k, (s i - h i)) :
    (N-2*s n)*(∑ i ∈ range n, (s i - h i)) + (∑ i ∈ range n, (s i - h i)^2)
    ≤ (∑ i ∈ range n, s i * (N-s i)) - (∑ i ∈ range n, h i * (N-h i)) := by
  induction n with
  | zero => simp
  | succ n ih =>
    have prev := ih (fun i hi => ordered i (by omega))
      (fun k hk => partialSums k (by omega))
    have diff := mul_nonneg (sub_nonneg.mpr (ordered n (by omega)))
      (partialSums (n+1) le_rfl)
    rw [sum_range_succ] at diff
    simp only [sum_range_succ]
    linarith only [diff, prev]

theorem wiener_gap (N : ℝ) (s h : ℕ → ℝ) (n : ℕ)
    (ordered : ∀ i < n, s i ≤ s (i+1)) (centroid : 2*s n ≤ N)
    (partialSums : ∀ k ≤ n, 0 ≤ ∑ i ∈ range k, (s i - h i)) :
    (∑ i ∈ range n, (s i - h i)^2)
    ≤ (∑ i ∈ range n, s i * (N-s i)) - (∑ i ∈ range n, h i * (N-h i)) := by
  exact le_trans (le_add_of_nonneg_left
    (mul_nonneg (sub_nonneg.mpr centroid) (partialSums n le_rfl)))
    (prefix_gap N s h n ordered partialSums)

-- The formulas are written for arbitrary frontier m, raw square sum S
-- after scaling, mismatch series U and upper plan cost H.
noncomputable def atFrontier (K m p h S U H : ℝ) : ℝ :=
  2*(h*K+2*(K-m*p))/K - 2*(p^2*S-K+p^2*U)/K^2 + H

theorem scale_change (K m p h S U H : ℝ) (hK : 0 < K) :
    atFrontier (2*K) m (2*p) (h+1) S U H =
    atFrontier K m p h S U H + 2 - 1/K := by
  unfold atFrontier
  field_simp
  ring

theorem lower_envelope (v w : ℕ → ℝ) (K : ℝ) (i j : ℕ)
    (first : v i ≤ v j) (second : w j ≤ w i)
    (rule : ∀ k, w k = v k + 2 - 1/K) :
    w j = v i + 2 - 1/K := by
  linarith [rule i, rule j]

#print axioms prefix_gap
#print axioms wiener_gap
#print axioms scale_change
#print axioms lower_envelope
end OptimalDistances
