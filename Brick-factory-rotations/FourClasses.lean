import Mathlib.Tactic.Linarith

/-! The weighted triangle inequality for four rotation classes. Costs are
normalized by the same-rotation bound. The geometric inputs appear separately
in the manuscript. -/

namespace BrickFactory

theorem four_class_bound
    {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    (a b c d u v w x y z : K)
    (hd : 0 ≤ d) (hcd : d ≤ c) (hbc : c ≤ b) (hab : b ≤ a)
    (hu : 0 ≤ u) (hv : 0 ≤ v) (hw : 0 ≤ w)
    (habc : 1 ≤ u + v + x) (habd : 1 ≤ u + w + y)
    (hacd : 1 ≤ v + w + z) (hbcd : 1 ≤ x + y + z) :
    b*c + d*min a (b+c) ≤ a*b*u + a*c*v + a*d*w + b*c*x + b*d*y + c*d*z := by
  have hc : 0 ≤ c := le_trans hd hcd
  have hb : 0 ≤ b := le_trans hc hbc
  have h1 := sub_nonneg.mpr habc
  have h2 := sub_nonneg.mpr habd
  have h3 := sub_nonneg.mpr hacd
  have h4 := sub_nonneg.mpr hbcd
  by_cases h : b+c ≤ a
  · rw [min_eq_right h]
    have ha1 : 0 ≤ a-c-d := by linarith
    have ha2 : 0 ≤ a-b-d := by linarith
    have ha3 : 0 ≤ a-b-c := by linarith
    nlinarith only [
      mul_nonneg (mul_nonneg hb hc) h1, mul_nonneg (mul_nonneg hb hd) h2,
      mul_nonneg (mul_nonneg hc hd) h3, mul_nonneg (mul_nonneg hb ha1) hu,
      mul_nonneg (mul_nonneg hc ha2) hv, mul_nonneg (mul_nonneg hd ha3) hw]
  · have ha : a ≤ b+c := le_of_lt (lt_of_not_ge h)
    rw [min_eq_left ha]
    have hbd : 0 ≤ b-d := by linarith
    have hcd' : 0 ≤ c-d := by linarith
    have hac : 0 ≤ a-c := by linarith
    have hab' : 0 ≤ a-b := by linarith
    have A : 0 ≤ 2*b*c - d*(b+c-a) := by
      nlinarith only [mul_nonneg hb hc, mul_nonneg hc hbd, mul_nonneg hd hab']
    have B : 0 ≤ d*(a+b-c) := mul_nonneg hd (by linarith)
    have C : 0 ≤ d*(a+c-b) := mul_nonneg hd (by linarith)
    have D : 0 ≤ d*(b+c-a) := mul_nonneg hd (by linarith)
    nlinarith only [
      mul_nonneg A h1, mul_nonneg B h2, mul_nonneg C h3, mul_nonneg D h4,
      mul_nonneg (mul_nonneg hac hbd) hu, mul_nonneg (mul_nonneg hab' hcd') hv]

end BrickFactory
