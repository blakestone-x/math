import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Tactic
namespace Orthoscheme
open Real
theorem scalar_coord {a b Ft Fs Gt Gs : ℝ}
    (hFt : 0 ≤ Ft) (hFs : 0 ≤ Fs) (hGs : 0 < Gs)
    (hGt : Gt ≤ 0) (hsec : Gs * (Ft - 1) - Gt * (Fs - 1) < 0)
    (hzero : a * Gt + b * Gs = 0) :
    |a * Ft + b * Fs| ≤ |a| + |b| ∧
      (a ≠ 0 → |a * Ft + b * Fs| < |a| + |b|) := by
  let R := -Gt / Gs
  have hR : 0 ≤ R := div_nonneg (neg_nonneg.mpr hGt) hGs.le
  have hRmul : R * Gs = -Gt := div_mul_cancel₀ _ hGs.ne'
  have hb : b = R * a := by
    apply (mul_left_inj' hGs.ne').mp
    nlinarith [hRmul, hzero, congrArg (fun x : ℝ => x * a) hRmul]
  have hstrict : Ft + R * Fs < 1 + R := by
    apply (lt_of_mul_lt_mul_right ?_ hGs.le)
    nlinarith [hsec, hRmul, congrArg (fun x : ℝ => x * Fs) hRmul]
  have hnon : 0 ≤ Ft + R * Fs := by positivity
  have heq : a * Ft + b * Fs = a * (Ft + R * Fs) := by rw [hb]; ring
  rw [heq, abs_mul, abs_of_nonneg hnon, hb, abs_mul, abs_of_nonneg hR]
  constructor
  · nlinarith [mul_le_mul_of_nonneg_left hstrict.le (abs_nonneg a)]
  · intro ha
    nlinarith [mul_lt_mul_of_pos_left hstrict (abs_pos.mpr ha)]
theorem two_coordinate_contradiction {a b c d x y : ℝ}
    (ha : a^2 + c^2 = 1) (hb : b^2+d^2=1) (hxy : x^2+y^2=4)
    (hx : |x| ≤ |a| + |b|) (hy : |y| ≤ |c| + |d|)
    (hs : |x| < |a| + |b| ∨ |y| < |c| + |d|) : False := by
  have hcauchy : 0 ≤ (|a| * |d| - |c| * |b|)^2 := sq_nonneg _
  have hnorm : (|a| * |b| + |c| * |d|)^2 ≤ 1 := by
    have he : (|a| * |b| + |c| * |d|)^2 + (|a| * |d| - |c| * |b|)^2 =
        (|a|^2+|c|^2)*(|b|^2+|d|^2) := by ring
    rw [sq_abs, sq_abs, sq_abs, sq_abs, ha, hb] at he
    nlinarith
  have hdot : |a| * |b| + |c| * |d| ≤ 1 := by nlinarith [sq_nonneg (|a| * |b| + |c| * |d| - 1)]
  have hx2 : |x|^2 ≤ (|a| + |b|)^2 := by gcongr
  have hy2 : |y|^2 ≤ (|c| + |d|)^2 := by gcongr
  rcases hs with hx'|hy'
  · have hstrict : |x|^2 < (|a| + |b|)^2 := by gcongr
    nlinarith [sq_abs a,sq_abs b,sq_abs c,sq_abs d,sq_abs x,sq_abs y]
  · have hstrict : |y|^2 < (|c| + |d|)^2 := by gcongr
    nlinarith [sq_abs a,sq_abs b,sq_abs c,sq_abs d,sq_abs x,sq_abs y]
end Orthoscheme

#print axioms Orthoscheme.scalar_coord
#print axioms Orthoscheme.two_coordinate_contradiction
