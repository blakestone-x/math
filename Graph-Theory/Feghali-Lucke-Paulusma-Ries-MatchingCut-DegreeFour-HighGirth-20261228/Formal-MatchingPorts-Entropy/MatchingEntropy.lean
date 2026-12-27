import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic
namespace MatchingEntropy

noncomputable def F (a b c : ℝ) : ℝ :=
  -a*Real.log a-b*Real.log b-c*Real.log c+2*c*Real.log 4+
  (4*a+3*c)/2*Real.log (4*a+3*c)+(4*b+3*c)/2*Real.log (4*b+3*c)-2*Real.log 4

theorem stationary_factor (a b c : ℝ)
    (h : b*(4*a+3*c)^2 = a*(4*b+3*c)^2) :
    a = b ∨ 16*a*b = 9*c^2 := by
  have hz : (a-b)*(16*a*b-9*c^2)=0 := by linear_combination h
  rcases mul_eq_zero.mp hz with h1 | h2
  · exact Or.inl (sub_eq_zero.mp h1)
  · exact Or.inr (sub_eq_zero.mp h2)

theorem stationary_value (a b c : ℝ) (ha : 0 < a) (hb : 0 < b) (hc : 0 < c)
    (hn : a+b+2*c=1)
    (hX : b*(4*a+3*c)^2 = a*(4*b+3*c)^2)
    (hY : 16*a*b = c*Real.sqrt ((4*a+3*c)*(4*b+3*c))) :
    F a b c = Real.log ((4*a+3*c)^2/a/16) := by
  let A := 4*a+3*c
  let B := 4*b+3*c
  have hA : 0 < A := by dsimp [A]; positivity
  have hB : 0 < B := by dsimp [B]; positivity
  have hX' := congrArg Real.log hX
  change Real.log (b*A^2) = Real.log (a*B^2) at hX'
  rw [Real.log_mul hb.ne' (pow_ne_zero _ hA.ne'), Real.log_mul ha.ne' (pow_ne_zero _ hB.ne'),
    Real.log_pow, Real.log_pow] at hX'
  have hY' := congrArg Real.log hY
  change Real.log (16*a*b) = Real.log (c*Real.sqrt (A*B)) at hY'
  rw [Real.log_mul (by positivity : (16*a:ℝ) ≠ 0) hb.ne',
    Real.log_mul (by norm_num : (16:ℝ) ≠ 0) ha.ne',
    Real.log_mul hc.ne' (Real.sqrt_pos.2 (mul_pos hA hB)).ne',
    Real.log_sqrt (mul_nonneg hA.le hB.le), Real.log_mul hA.ne' hB.ne'] at hY'
  have h16 : Real.log (16:ℝ) = 2*Real.log 4 := by
    rw [show (16:ℝ) = 4^2 by norm_num, Real.log_pow]; norm_num
  rw [h16] at hY'
  unfold F
  change -a*Real.log a-b*Real.log b-c*Real.log c+2*c*Real.log 4+
    A/2*Real.log A+B/2*Real.log B-2*Real.log 4 = Real.log (A^2/a/16)
  rw [Real.log_div (div_ne_zero (pow_ne_zero _ hA.ne') ha.ne') (by norm_num),
    Real.log_div (pow_ne_zero _ hA.ne') ha.ne', Real.log_pow, h16]
  push_cast at hX' ⊢
  dsimp [A,B] at *
  linear_combination -(b+c)*hX' + c*hY' + (2*Real.log (4*a+3*c)-Real.log a)*hn

theorem stationary_ratio_lt (a b c : ℝ) (ha : 0 < a) (hb : 0 < b) (hc : 0 < c)
    (hn : a+b+2*c=1)
    (hX : b*(4*a+3*c)^2 = a*(4*b+3*c)^2)
    (hY : 16*a*b = c*Real.sqrt ((4*a+3*c)*(4*b+3*c))) :
    (4*a+3*c)^2/a < 16 := by
  rcases stationary_factor a b c hX with hab | hab
  · subst b
    have hAc : 0 ≤ 4*a+3*c := by positivity
    rw [← pow_two, Real.sqrt_sq hAc] at hY
    have hpoly : 17*c^2-18*c+4=0 := by
      have haeq : a = 1/2-c := by linarith
      rw [haeq] at hY
      nlinarith
    have hcl : c < 1/2 := by linarith
    have hc32 : c < 8/25 := by
      by_contra hn32
      have hprod := mul_nonneg (sub_nonneg.mpr (le_of_not_gt hn32)) (show 0 ≤ 18-17*(c+8/25) by linarith)
      nlinarith
    apply (div_lt_iff₀ ha).2
    have hprod := mul_pos (show 0 < 8/25-c by linarith) (show 0 < c+8/25+12 by positivity)
    nlinarith
  · apply (div_lt_iff₀ ha).2
    have he : (4*a+3*c)^2= (16-8*c)*a := by nlinarith [congrArg (fun x : ℝ => 16*a*x) hn]
    rw [he]
    nlinarith [mul_pos ha hc]

theorem stationary_negative (a b c : ℝ) (ha : 0 < a) (hb : 0 < b) (hc : 0 < c)
    (hn : a+b+2*c=1)
    (hX : b*(4*a+3*c)^2 = a*(4*b+3*c)^2)
    (hY : 16*a*b = c*Real.sqrt ((4*a+3*c)*(4*b+3*c))) :
    F a b c < 0 := by
  rw [stationary_value a b c ha hb hc hn hX hY]
  apply Real.log_neg (by positivity)
  exact (div_lt_iff₀ (by norm_num : (0:ℝ)<16)).mpr (by simpa using stationary_ratio_lt a b c ha hb hc hn hX hY)

end MatchingEntropy

#print axioms MatchingEntropy.F
#print axioms MatchingEntropy.stationary_factor
#print axioms MatchingEntropy.stationary_value
#print axioms MatchingEntropy.stationary_ratio_lt
#print axioms MatchingEntropy.stationary_negative
