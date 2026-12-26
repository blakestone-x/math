import Mathlib.Analysis.Complex.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-!
Finite complex super-resolution. Witness and cancellation identities
for the lifted program, and quantitative control of a normalized test.
Functions are evaluated on a finite set. All pairings are bilinear.
The polynomial spaces and products being measured are hypotheses.
-/

namespace LinearResolution

variable {X : Type} [Fintype X]

def pair (a b : X → ℂ) : ℂ := ∑ x, a x * b x

/-- Noise-free data and truth agree on the specified test. -/
def measured (Y Z μ q : X → ℂ) : Prop := pair q (Y - Z) = pair q μ

theorem witness (P h J Y Z μ : X → ℂ)
    (interp : ∀ x, μ x ≠ 0 → J x = h x)
    (low : measured Y Z μ (P * J)) :
    pair (P * h) μ = pair (P * J) Y + pair P (-(Z * J)) := by
  have same : pair (P * h) μ = pair (P * J) μ := by
    unfold pair
    refine Finset.sum_congr rfl fun x _ => ?_
    simp only [Pi.mul_apply]
    by_cases hx : μ x = 0
    · simp [hx]
    · rw [interp x hx]
  unfold measured at low
  rw [same, ← low]
  unfold pair
  rw [← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun x _ => ?_
  simp only [Pi.mul_apply, Pi.sub_apply, Pi.neg_apply]
  ring

/-- I is the fitted map at h, and R is the fitted residual at h.
This step places no interpolation condition on I. -/
theorem cancellation (P h I R Y Z μ ν : X → ℂ)
    (vanish : ∀ x, P x * μ x = 0)
    (low : measured Y Z μ (P * I))
    (fit : pair (P * h) ν = pair (P * I) Y + pair P R) :
    pair (P * h) (ν - μ) = pair (P * I) Z + pair P R := by
  have zeros (u : X → ℂ) : pair (P * u) μ = 0 := by
    unfold pair
    refine Finset.sum_eq_zero fun x _ => ?_
    change P x * u x * μ x = 0
    rw [mul_right_comm, vanish, zero_mul]
  unfold measured at low
  rw [zeros] at low
  have diff (q a b : X → ℂ) : pair q (a-b) = pair q a - pair q b := by
    simp only [pair, Pi.sub_apply, mul_sub, Finset.sum_sub_distrib]
  rw [diff] at low
  rw [diff, zeros, sub_zero, fit, sub_eq_zero.mp low]

theorem decomposition (g B P h I R v Y Z μ ν : X → ℂ)
    (split : g = B + P * h)
    (vanish : ∀ x, P x * μ x = 0)
    (low : measured Y Z μ (P * I)) (lowB : measured Y Z μ B)
    (fit : pair (P * h) ν = pair (P * I) Y + pair P R)
    (fitB : pair B ν = pair B (Y + v)) :
    pair g (ν-μ) = pair B (Z+v) + (pair (P * I) Z + pair P R) := by
  have split' : pair g (ν-μ) = pair B (ν-μ) + pair (P*h) (ν-μ) := by
    simp only [split, pair, Pi.add_apply, add_mul, Finset.sum_add_distrib]
  rw [split', cancellation P h I R Y Z μ ν vanish low fit]
  congr 1
  unfold measured at lowB
  have diff : pair B (ν-μ) = pair B ν - pair B μ := by
    simp only [pair, Pi.sub_apply, mul_sub, Finset.sum_sub_distrib]
  rw [diff, fitB, ← lowB]
  unfold pair
  rw [← Finset.sum_sub_distrib]
  refine Finset.sum_congr rfl fun x _ => ?_
  simp only [Pi.add_apply, Pi.sub_apply]
  ring

theorem row_bound (U d : X → ℂ) (w : X → ℝ) (B : ℝ)
    (hd : ∀ x, ‖d x‖ ≤ B * w x) :
    ‖pair U d‖ ≤ B * ∑ x, w x * ‖U x‖ := by
  unfold pair
  refine (norm_sum_le _ _).trans ?_
  rw [Finset.mul_sum]
  refine Finset.sum_le_sum fun x _ => ?_
  rw [norm_mul, ← mul_assoc, mul_comm (B * w x)]
  exact mul_le_mul_of_nonneg_left (hd x) (norm_nonneg _)

/-- Pointwise row conclusions are inputs to this inequality. In the
manuscript A x absorbs both the scaled power and the reciprocal weight.
The proof is for arbitrary complex amplitudes and error. -/
theorem localized (g B P h I R v Y Z μ ν : X → ℂ) (A τ : X → ℝ)
    (split : g = B + P * h) (vanish : ∀ x, P x * μ x = 0)
    (low : measured Y Z μ (P * I)) (lowB : measured Y Z μ B)
    (fit : pair (P * h) ν = pair (P * I) Y + pair P R)
    (fitB : pair B ν = pair B (Y + v))
    (bB : ∀ x, ‖B x‖ ≤ A x) (bP : ∀ x, ‖P x‖ ≤ 1)
    (bI : ∀ x, ‖I x‖ ≤ A x) (bR : ∀ x, ‖R x‖ ≤ A x * τ x)
    (bv : ∀ x, ‖v x‖ ≤ τ x) :
    ‖pair g (ν - μ)‖ ≤ ∑ x, 2 * A x * (‖Z x‖ + τ x) := by
  rw [decomposition g B P h I R v Y Z μ ν split vanish low lowB fit fitB]
  simp only [pair, ← Finset.sum_add_distrib]
  refine (norm_sum_le _ _).trans ?_
  refine Finset.sum_le_sum fun x _ => ?_
  simp only [Pi.add_apply, Pi.mul_apply]
  have nn : 0 ≤ A x := (norm_nonneg _).trans (bB x)
  have part1 : ‖B x * (Z x + v x)‖ ≤ A x * (‖Z x‖ + τ x) := by
    rw [norm_mul]
    exact mul_le_mul (bB x) ((norm_add_le _ _).trans
      (add_le_add le_rfl (bv x))) (norm_nonneg _) nn
  have part2 : ‖P x * I x * Z x‖ ≤ A x * ‖Z x‖ := by
    rw [norm_mul, norm_mul]
    apply mul_le_mul_of_nonneg_right _ (norm_nonneg _)
    exact (mul_le_mul_of_nonneg_right (bP x) (norm_nonneg _)).trans
      (by simpa using bI x)
  have part3 : ‖P x * R x‖ ≤ A x * τ x := by
    rw [norm_mul]
    exact (mul_le_mul_of_nonneg_right (bP x) (norm_nonneg _)).trans
      (by simpa using bR x)
  refine (norm_add_le _ _).trans ?_
  refine (add_le_add part1 ((norm_add_le _ _).trans (add_le_add part2 part3))).trans ?_
  exact le_of_eq (by ring)

#print axioms witness
#print axioms cancellation
#print axioms decomposition
#print axioms row_bound
#print axioms localized

end LinearResolution
