import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Tactic
namespace Pole
noncomputable section
open MeasureTheory intervalIntegral
theorem integral_pow_exact (a b : ℝ) (n : ℕ) :
    (∫ x in a..b,x^n)=(b^(n+1)-a^(n+1))/(n+1:ℕ) := by
  have hh : ∀ x : ℝ,HasDerivAt (fun t : ℝ=>t^(n+1)/(n+1:ℕ)) (x^n) x := by
    intro x
    have h := ((hasDerivAt_id x).pow (n+1)).div_const ((n+1:ℕ):ℝ)
    convert h using 1
    · simp
      field_simp [show (n:ℝ)+1≠0 by positivity]
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt (fun x _=>hh x) ((continuous_id.pow _).intervalIntegrable _ _)]
  ring
/-- Exact integral over the private lower vertex and q-1 private upper leaves. -/
theorem gadget_inner (q : ℕ) (hq : 0<q) (y : ℝ) :
    (∫ x in (0:ℝ)..y,(1-x)^(q-1))=(1-(1-y)^q)/(q:ℝ) := by
  rw [intervalIntegral.integral_comp_sub_left (fun x : ℝ=>x^(q-1)),integral_pow_exact]
  rw [sub_zero,Nat.sub_add_cancel hq,one_pow]
/-- Equation (3): the height-two pendant gadget's conditional volume. -/
theorem gadget_volume (q : ℕ) (hq : 0<q) (M : ℝ) :
    (∫ y in M..1, ∫ x in (0:ℝ)..y,(1-x)^(q-1)) =
      (1/(q:ℝ))*((1-M)-(1-M)^(q+1)/(q+1:ℕ)) := by
  simp_rw [gadget_inner q hq]
  have hh : ∀ y : ℝ, (1-(1-y)^q)/(q:ℝ)=(1/(q:ℝ))*(1-(1-y)^q) := by intro y; ring
  simp_rw [hh]
  rw [intervalIntegral.integral_const_mul,intervalIntegral.integral_sub]
  · rw [intervalIntegral.integral_const,intervalIntegral.integral_comp_sub_left (fun x : ℝ=>x^q),integral_pow_exact]
    simp [smul_eq_mul]
  · exact continuous_const.intervalIntegrable _ _
  · exact ((continuous_const.sub continuous_id).pow _).intervalIntegrable _ _
/-- Actual iterated integration of the ordered-simplex monomial; exponents accumulate by prefix. -/
def simplexIntegral : List ℕ→ℝ→ℝ
  | [], _=>1
  | a::as, z=>∫ x in (0:ℝ)..z,(x^a)*simplexIntegral as x

def exponentSum : List ℕ→ℕ
  | []=>0
  | a::as=>a+1+exponentSum as

def cumulativeDen : List ℕ→ℝ
  | []=>1
  | a::as=>((a+1+exponentSum as:ℕ):ℝ)*cumulativeDen as

theorem cumulativeDen_ne_zero (as : List ℕ) : cumulativeDen as≠0 := by
  induction as with
  | nil=>simp [cumulativeDen]
  | cons a as ih=>rw [cumulativeDen]; apply mul_ne_zero _ ih; positivity
/-- Closed simplex integral when the exponent list is outermost-to-innermost. -/
theorem simplex_integral (as : List ℕ) (z : ℝ) :
    simplexIntegral as z=z^(exponentSum as)/cumulativeDen as := by
  induction as generalizing z with
  | nil=>simp [simplexIntegral,exponentSum,cumulativeDen]
  | cons a as ih=>
    rw [simplexIntegral,exponentSum,cumulativeDen]
    simp_rw [ih]
    have he : ∀ x : ℝ,x^a*(x^(exponentSum as)/cumulativeDen as)=
      (1/cumulativeDen as)*x^(a+exponentSum as) := by intro x; rw [pow_add]; ring
    simp_rw [he]
    rw [intervalIntegral.integral_const_mul,integral_pow_exact]
    have hpow : a+exponentSum as+1=a+1+exponentSum as := by omega
    rw [hpow,zero_pow (by omega : a+1+exponentSum as≠0),sub_zero]
    push_cast
    field_simp [cumulativeDen_ne_zero as,show (a:ℝ)+1+(exponentSum as:ℝ)≠0 by positivity]
end
end Pole

#print axioms Pole.integral_pow_exact
#print axioms Pole.gadget_inner
#print axioms Pole.gadget_volume
#print axioms Pole.simplexIntegral
#print axioms Pole.exponentSum
#print axioms Pole.cumulativeDen
#print axioms Pole.cumulativeDen_ne_zero
#print axioms Pole.simplex_integral
