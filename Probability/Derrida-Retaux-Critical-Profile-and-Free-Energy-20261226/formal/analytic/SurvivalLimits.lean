import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-!
Analytic lemmas for the classification of critical survival.
All functions and times below are real. No assumptions about the
model, compactness of the rescaled laws or their flux are encoded.
-/

open Filter Real

namespace SurvivalLimits

/-- A bounded solution of a scalar equation with growth coefficient
at least one must vanish. The bound is needed only forward in time. -/
theorem expansive_zero (w a : ℝ → ℝ) (B : ℝ)
    (der : ∀ t, HasDerivAt w (a t * w t) t)
    (low : ∀ t, 1 ≤ a t) (bd : ∀ t, |w t| ≤ B) (t : ℝ) :
    w t = 0 := by
  let F : ℝ → ℝ := fun s => exp (-(2 * s)) * (w s) ^ 2
  have dF : ∀ s, HasDerivAt F
      (exp (-(2 * s)) * (2 * (a s - 1) * w s ^ 2)) s := by
    intro s
    have h := (((hasDerivAt_id' s).const_mul (2 : ℝ)).neg.exp).mul ((der s).pow 2)
    convert h using 1
    simp only [Pi.neg_apply, Pi.pow_apply, Nat.cast_ofNat]
    ring
  have mF : Monotone F := by
    apply monotone_of_deriv_nonneg (fun s => (dF s).differentiableAt)
    intro s
    rw [(dF s).deriv]
    have ha : 0 ≤ a s - 1 := sub_nonneg.mpr (low s)
    positivity
  by_contra hn
  have hp : 0 < F t := mul_pos (exp_pos _) (sq_pos_of_ne_zero hn)
  let s := |t| + 1 + B^2 / F t
  have hs : t ≤ s := by
    have hx : 0 ≤ B^2 / F t := by positivity
    dsimp [s]
    linarith [le_abs_self t]
  have hx : B^2 / F t < exp (2 * s) := by
    refine lt_of_lt_of_le ?_ (Real.add_one_le_exp _)
    dsimp [s]
    linarith [abs_nonneg t, show 0 ≤ B^2 / F t by positivity]
  have hf : F t ≤ F s := mF hs
  change F t ≤ exp (-(2*s)) * w s ^ 2 at hf
  rw [exp_neg, inv_mul_eq_div] at hf
  have hb : w s ^ 2 ≤ B^2 :=
    sq_le_sq.mpr ((bd s).trans (le_abs_self B))
  nlinarith [(div_lt_iff₀ hp).mp hx, (le_div_iff₀ (exp_pos (2*s))).mp hf]

/-- The autonomous Riccati equation at the end of the real-input
survival converse. Only the nonnegative bounded branch is possible. -/
theorem survival_rigidity (Y : ℝ → ℝ) (M b : ℝ) (hb : 0 ≤ b)
    (nn : ∀ t, 0 ≤ Y t) (bound : ∀ t, Y t ≤ M)
    (ode : ∀ t, HasDerivAt Y (Y t + Y t ^ 2 / 2 - b) t)
    (t : ℝ) : Y t = √(1 + 2 * b) - 1 := by
  let r := √(1 + 2 * b) - 1
  have h1 : 1 ≤ √(1 + 2*b) :=
    (Real.le_sqrt (by norm_num) (by positivity)).mpr (by linarith)
  have hr : 0 ≤ r := sub_nonneg.mpr h1
  have hroot : r + r^2/2 = b := by
    dsimp [r]
    nlinarith [Real.sq_sqrt (show 0 ≤ 1 + 2*b by positivity)]
  have hw := expansive_zero (fun s => Y s - r)
    (fun s => 1 + (Y s + r) / 2) (M + r)
  have eq : Y t - r = 0 := by
    apply hw
    · intro s
      convert (ode s).sub_const r using 1
      nlinarith
    · intro s
      linarith [nn s]
    · intro s
      exact abs_le.mpr ⟨by linarith [nn s, bound s], by linarith [bound s]⟩
  exact sub_eq_zero.mp eq

end SurvivalLimits

#print axioms SurvivalLimits.expansive_zero
#print axioms SurvivalLimits.survival_rigidity
