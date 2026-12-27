import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

noncomputable section
open Finset
namespace Ordered

variable {H K : Type*} [NormedAddCommGroup H] [NormedAddCommGroup K]

/-- Action in chronological order. Step s uses the letter at index s. -/
def forward (u : ℕ → H → H) (x : H) : ℕ → H
  | 0 => x
  | s+1 => u s (forward u x s)

/-- Action in reverse order. With adjoints this gives the adjoint of the prefix. -/
def back (v : ℕ → K → K) : ℕ → K → K
  | 0 => id
  | s+1 => back v s ∘ v s

theorem back_bound {v : ℕ → K → K} (hv : ∀ s x, ‖v s x‖ ≤ ‖x‖) (s : ℕ) (x : K) :
    ‖back v s x‖ ≤ ‖x‖ := by
  induction s generalizing x with
  | zero => exact le_rfl
  | succ s ih => exact (ih (v s x)).trans (hv s x)

def pull (u : ℕ → H → H) (v : ℕ → K → K) (y : ℕ → H → K) (s : ℕ) (x : H) :=
  back v s (y s (forward u x s))

theorem telescope (u : ℕ → H → H) (v : ℕ → K → K) (y : ℕ → H → K)
    {δ : ℝ} (hd : 0 ≤ δ) (hv : ∀ s x, ‖v s x‖ ≤ ‖x‖)
    (hc : ∀ s x, δ * ‖y s x‖ ^ 2 ≤ ‖x‖ ^ 2 - ‖u s x‖ ^ 2)
    (m : ℕ) (x : H) :
    δ * ∑ s ∈ range m, ‖pull u v y s x‖ ^ 2 ≤ ‖x‖ ^ 2 - ‖forward u x m‖ ^ 2 := by
  induction m with
  | zero => simp [forward]
  | succ m ih =>
    rw [sum_range_succ, mul_add, forward]
    have hb := back_bound hv m (y m (forward u x m))
    have hb' : ‖pull u v y m x‖ ^ 2 ≤ ‖y m (forward u x m)‖ ^ 2 := by
      unfold pull
      exact pow_le_pow_left₀ (norm_nonneg _) hb 2
    linarith [mul_le_mul_of_nonneg_left hb' hd, hc m (forward u x m)]

/-- Both square sums in quadratic form order on test vectors. -/
theorem two_sides (u ua : ℕ → H → H) (v va : ℕ → K → K)
    (y : ℕ → H → K) (ya : ℕ → K → H) {δ : ℝ} (hd : 0 ≤ δ)
    (hu : ∀ s x, ‖ua s x‖ ≤ ‖x‖) (hv : ∀ s x, ‖va s x‖ ≤ ‖x‖)
    (hc : ∀ s x, δ * ‖y s x‖ ^ 2 ≤ ‖x‖ ^ 2 - ‖u s x‖ ^ 2)
    (hr : ∀ s x, δ * ‖ya s x‖ ^ 2 ≤ ‖x‖ ^ 2 - ‖v s x‖ ^ 2)
    (m : ℕ) :
    (∀ x, δ * ∑ s ∈ range m, ‖pull u va y s x‖ ^ 2 ≤ ‖x‖ ^ 2) ∧
    (∀ x, δ * ∑ s ∈ range m, ‖pull v ua ya s x‖ ^ 2 ≤ ‖x‖ ^ 2) := by
  exact ⟨fun x => (telescope u va y hd hv hc m x).trans (sub_le_self _ (sq_nonneg _)),
         fun x => (telescope v ua ya hd hu hr m x).trans (sub_le_self _ (sq_nonneg _))⟩

end Ordered
#print axioms Ordered.back_bound
#print axioms Ordered.telescope
#print axioms Ordered.two_sides
