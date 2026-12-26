import Mathlib.Analysis.Normed.Ring.Lemmas
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp

/-!
Normalized determinant of the tangent map, its implication for the
passage constant, and the two independent incoming impulses.
The derivative bounds and asymptotics are hypotheses here.
-/

open Filter
open scoped Topology

namespace CriticalArea

/-- For two solutions of the tangent recurrences, the determinant
divided by the current height is constant at every finite time.
The common shear coefficient q may be arbitrary. -/
theorem normalized_area (h w q s t x y : ℕ → ℝ)
    (wh : ∀ n, w n ≠ 0)
    (hh : ∀ n, h (n+1) = h n * w n)
    (hs : ∀ n, s (n+1) = s n + t n)
    (ht : ∀ n, t (n+1) = w n * t n + q n * s (n+1))
    (hx : ∀ n, x (n+1) = x n + y n)
    (hy : ∀ n, y (n+1) = w n * y n + q n * x (n+1))
    (n : ℕ) :
    (s n * y n - t n * x n) / h n =
      (s 0 * y 0 - t 0 * x 0) / h 0 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [← ih, ht n, hy n, hs n, hx n, hh n]
    have key : (s n + t n) * (w n * y n + q n * (x n + y n)) -
        (w n * t n + q n * (s n + t n)) * (x n + y n) =
        (s n * y n - t n * x n) * w n := by ring
    rw [key, mul_div_mul_right _ _ (wh n)]

/-- Here s,t are the time tangent and x,y are the activation
tangent. The functions a,b represent I_x,I_h on the critical orbit.
The hypotheses on their differences incorporate the two chart
asymptotics. The conclusion identifies the actual derivative limit. -/
theorem transverse_limit (h w q s t x y a b : ℕ → ℝ) (p : ℝ)
    (wh : ∀ n, w n ≠ 0)
    (hh : ∀ n, h (n+1) = h n * w n)
    (hs : ∀ n, s (n+1) = s n + t n)
    (ht : ∀ n, t (n+1) = w n * t n + q n * s (n+1))
    (hx : ∀ n, x (n+1) = x n + y n)
    (hy : ∀ n, y (n+1) = w n * y n + q n * x (n+1))
    (x0 : x 0 = 0) (y0 : y 0 ≠ 0) (h0 : h 0 = p * y 0)
    (yb : IsBoundedUnder (· ≤ ·) atTop (norm ∘ y))
    (xb : IsBoundedUnder (· ≤ ·) atTop (norm ∘ (fun n : ℕ => x n / ((n : ℝ)+1))))
    (ds : Tendsto (fun n => b n - s n / h n) atTop (𝓝 0))
    (dt : Tendsto (fun n : ℕ => ((n : ℝ)+1) * (a n + t n / h n)) atTop (𝓝 0)) :
    Tendsto (fun n => a n * x n + b n * y n) atTop (𝓝 (s 0 / p)) := by
  have dy := ds.zero_mul_isBoundedUnder_le yb
  have dx := dt.zero_mul_isBoundedUnder_le xb
  have sum := (dx.add dy).add (tendsto_const_nhds (x := s 0 / p))
  rw [zero_add, zero_add] at sum
  apply sum.congr'
  filter_upwards with n
  have inv := normalized_area h w q s t x y wh hh hs ht hx hy n
  rw [x0, mul_zero, sub_zero, h0, mul_div_mul_right _ _ y0] at inv
  simp only [← inv]
  have hn : (n : ℝ) + 1 ≠ 0 := by positivity
  rw [mul_comm ((n : ℝ)+1), mul_assoc, mul_div_cancel₀ _ hn]
  simp only [div_eq_mul_inv]
  ring

/-- An inverse step preserves the sum of the output coordinates
as the first input. In particular the image of (1,-1) is
(1+r,-r) for some r. The two kicks span the whole plane. -/
theorem two_kicks (a b r s t : ℝ) (ha : a ≠ 0) (hb : b ≠ 0) :
    ∃ u v : ℝ, a * u + (1+r) * (b * v) = s ∧
      -(a * u) - r * (b * v) = t := by
  refine ⟨(s - (1+r)*(s+t))/a, (s+t)/b, ?_⟩
  rw [mul_div_cancel₀ _ ha, mul_div_cancel₀ _ hb]
  constructor <;> ring

#print axioms normalized_area
#print axioms transverse_limit
#print axioms two_kicks

end CriticalArea
