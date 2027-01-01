import Mathlib.Analysis.SpecialFunctions.Trigonometric.Sinc
import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Analysis.Calculus.Deriv.Prod
import Mathlib.Analysis.Calculus.Deriv.Slope
import Mathlib.Topology.EMetricSpace.BoundedVariation
import Mathlib.Tactic
open scoped BigOperators
namespace HelixChord
theorem sin_cubic_lower {x : ℝ} (hx : 0 ≤ x) : x-x^3/6 ≤ Real.sin x := by
  let f : ℝ → ℝ := fun y => Real.sin y-y+y^3/6
  have hd (y : ℝ) : HasDerivAt f (Real.cos y-1+y^2/2) y := by
    convert ((Real.hasDerivAt_sin y).sub (hasDerivAt_id y)).add
      (((hasDerivAt_id y).pow 3).div_const 6) using 1; simp only [id_eq]; ring
  have hm : MonotoneOn f (Set.Ici 0) := by
    apply monotoneOn_of_deriv_nonneg (convex_Ici 0)
    · exact fun y _ => (hd y).continuousAt.continuousWithinAt
    · exact fun y _ => (hd y).differentiableAt.differentiableWithinAt
    · intro y _
      rw [(hd y).deriv]
      linarith [Real.one_sub_sq_div_two_le_cos (x:=y)]
  have h := hm (show (0:ℝ) ∈ Set.Ici 0 by simp) (show x ∈ Set.Ici 0 from hx) hx
  simp [f] at h
  linarith
theorem sinc_low {x : ℝ} (hx : 0 < x) (h1 : x ≤ 1) : (5:ℝ)/6 ≤ Real.sinc x := by
  rw [Real.sinc_of_ne_zero hx.ne']
  apply (le_div_iff₀ hx).2
  have h := sin_cubic_lower hx.le
  have hx3 : x^3 ≤ x := by nlinarith [mul_nonneg hx.le (show 0 ≤ 1-x^2 by nlinarith)]
  linarith
theorem sinc_high {x : ℝ} (hx : 0 < x) : -1/x ≤ Real.sinc x := by
  rw [Real.sinc_of_ne_zero hx.ne']
  exact div_le_div_of_nonneg_right (Real.neg_one_le_sin x) hx.le
theorem sinc_global {x : ℝ} (hx : 0 < x) : -(1:ℝ)/4 ≤ Real.sinc x := by
  rw [Real.sinc_of_ne_zero hx.ne']
  apply (le_div_iff₀ hx).2
  by_cases hpi : x ≤ Real.pi
  · have h := Real.sin_nonneg_of_nonneg_of_le_pi hx.le hpi
    linarith
  · by_cases h4 : x ≤ 4
    · have h := Real.sin_le (show 0 ≤ x-Real.pi by linarith)
      rw [Real.sin_sub_pi] at h
      linarith [Real.pi_gt_three]
    · linarith [Real.neg_one_le_sin x]
noncomputable def w (j : ℕ) : ℝ := 3*4^j
noncomputable def sumS (n : ℕ) (x : ℝ) : ℝ := ∑ j ∈ Finset.range n, w j * Real.sinc ((200:ℝ)^j*x)
theorem sumS_succ (n : ℕ) (x : ℝ) :
    sumS (n+1) x = 3*Real.sinc x + 4*sumS n (200*x) := by
  unfold sumS
  rw [Finset.sum_range_succ']
  rw [Finset.mul_sum,add_comm]
  simp only [w,pow_zero,mul_one,one_mul]
  congr 1
  apply Finset.sum_congr rfl
  intro j _
  rw [pow_succ,pow_succ]
  rw [show (200:ℝ)^j*200*x = (200:ℝ)^j*(200*x) by ring]
  ring
theorem sumS_high (n : ℕ) (x : ℝ) (hx : 0 < x) : -(150:ℝ)/(49*x) ≤ sumS n x := by
  induction n generalizing x with
  | zero => simp [sumS]; exact div_nonpos_of_nonpos_of_nonneg (by norm_num) (by positivity)
  | succ n ih =>
    rw [sumS_succ]
    have h1 := sinc_high hx
    have h2 := ih (200*x) (by positivity)
    have h3 : -(150:ℝ)/(49*x) = 3*(-1/x)+4*(-(150:ℝ)/(49*(200*x))) := by
      field_simp
      ring
    rw [h3]
    exact add_le_add (mul_le_mul_of_nonneg_left h1 (by norm_num)) (mul_le_mul_of_nonneg_left h2 (by norm_num))
theorem sumS_lower (n : ℕ) (x : ℝ) (hx : 0 < x) : -(159:ℝ)/196 ≤ sumS n x := by
  induction n generalizing x with
  | zero => norm_num [sumS]
  | succ n ih =>
    by_cases h1 : x ≤ 1
    · rw [sumS_succ]
      have h2 := sinc_low hx h1
      have h3 := ih (200*x) (by positivity)
      linarith
    · rw [sumS_succ]
      have h := sumS_high n (200*x) (by positivity)
      have hb : -(3:ℝ)/196 ≤ -(150:ℝ)/(49*(200*x)) := by
        rw [le_div_iff₀ (by positivity)]
        nlinarith
      have h1 := sinc_global hx
      linarith [hb.trans h]
theorem sumS_positive (n : ℕ) (x : ℝ) (hx : 0 < x) : (37:ℝ)/196 ≤ 1+sumS n x := by
  linarith [sumS_lower n x hx]
end HelixChord

#print axioms HelixChord.sin_cubic_lower
#print axioms HelixChord.sinc_low
#print axioms HelixChord.sinc_high
#print axioms HelixChord.sinc_global
#print axioms HelixChord.w
#print axioms HelixChord.sumS
#print axioms HelixChord.sumS_succ
#print axioms HelixChord.sumS_high
#print axioms HelixChord.sumS_lower
#print axioms HelixChord.sumS_positive
