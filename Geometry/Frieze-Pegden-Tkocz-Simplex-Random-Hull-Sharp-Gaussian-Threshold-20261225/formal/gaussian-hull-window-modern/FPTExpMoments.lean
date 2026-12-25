module

public import Mathlib.Probability.Distributions.Exponential
public import Mathlib.Data.Nat.Choose.Sum
public import Mathlib.MeasureTheory.Integral.Bochner.ContinuousLinearMap
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.NormNum

@[expose] public section

open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace FPT

lemma exponential_density_identity (r : ℝ) (hr : 0 < r) (n : ℕ) :
    (fun x => (exponentialPDF r x).toReal * x^n) =
      (Ici (0:ℝ)).indicator (fun x => r * (x^n * Real.exp (-(r*x)))) := by
  ext x
  by_cases hx : 0 ≤ x
  · rw [exponentialPDF_of_nonneg hx, ENNReal.toReal_ofReal (mul_nonneg hr.le (Real.exp_nonneg _)),
      indicator_of_mem (show x ∈ Ici (0:ℝ) from hx)]
    ring
  · rw [exponentialPDF_of_neg (lt_of_not_ge hx), ENNReal.toReal_zero, zero_mul,
      indicator_of_notMem (show x ∉ Ici (0:ℝ) from hx)]

/-- Exact nth raw moment of the actual exponential probability law. -/
theorem exponential_raw_moment (r : ℝ) (hr : 0 < r) (n : ℕ) :
    ∫ x, x^n ∂expMeasure r = (n.factorial : ℝ) / r^n := by
  change ∫ x, x^n ∂volume.withDensity (exponentialPDF r) = _
  have hmeas : Measurable (exponentialPDF r) := (measurable_exponentialPDFReal r).ennreal_ofReal
  have hfinite : ∀ᵐ x ∂volume, exponentialPDF r x < ∞ := ae_of_all _ (fun x => ENNReal.ofReal_lt_top)
  rw [integral_withDensity_eq_integral_toReal_smul hmeas hfinite]
  simp only [smul_eq_mul]
  rw [exponential_density_identity r hr n, integral_indicator measurableSet_Ici,
    integral_Ici_eq_integral_Ioi, integral_const_mul]
  have ha : 0 < (n : ℝ)+1 := by positivity
  have he := Real.integral_rpow_mul_exp_neg_mul_Ioi ha hr
  simp only [add_sub_cancel_right, Real.rpow_natCast] at he
  rw [Real.Gamma_nat_eq_factorial] at he
  have hpow : (1/r) ^ ((n:ℝ)+1) = (1/r)^(n+1) := by
    rw [← Nat.cast_one, ← Nat.cast_add, Real.rpow_natCast]
  rw [hpow] at he
  rw [he, pow_succ, one_div, inv_pow]
  field_simp [ne_of_gt hr]

/-- All nonnegative integer powers are genuinely Bochner integrable under the
actual rate-r exponential distribution. -/
theorem exponential_pow_integrable (r : ℝ) (hr : 0 < r) (n : ℕ) :
    Integrable (fun x => x^n) (expMeasure r) := by
  change Integrable (fun x => x^n) (volume.withDensity (exponentialPDF r))
  have hmeas : Measurable (exponentialPDF r) := (measurable_exponentialPDFReal r).ennreal_ofReal
  have hfinite : ∀ᵐ x ∂volume, exponentialPDF r x < ∞ := ae_of_all _ (fun x => ENNReal.ofReal_lt_top)
  rw [integrable_withDensity_iff_integrable_smul' hmeas hfinite]
  simp only [smul_eq_mul]
  rw [exponential_density_identity r hr n, integrable_indicator_iff measurableSet_Ici,
    integrableOn_Ici_iff_integrableOn_Ioi]
  have ha : 0 < (n : ℝ)+1 := by positivity
  have hG := Real.GammaIntegral_convergent ha
  rw [add_sub_cancel_right] at hG
  simp only [Real.rpow_natCast] at hG
  have hcomp : IntegrableOn (fun x : ℝ => Real.exp (-(r*x)) * (r*x)^n) (Ioi 0) := by
    apply (integrableOn_Ioi_comp_mul_left_iff (fun x : ℝ => Real.exp (-x) * x^n) 0 hr).mpr
    simpa using hG
  have hscale := hcomp.const_mul (r / r^n)
  change Integrable (fun x => r * (x^n * Real.exp (-(r*x)))) (volume.restrict (Ioi 0))
  refine hscale.congr ?_
  filter_upwards [] with x
  rw [mul_pow]
  field_simp [ne_of_gt hr]

#print axioms FPT.exponential_raw_moment
#print axioms FPT.exponential_pow_integrable
/-- All integer powers of the centered standardized rate-r exponential are integrable. -/
theorem centered_exp_pow_integrable (r : ℝ) (hr : 0 < r) (n : ℕ) :
    Integrable (fun x => (r*x-1)^n) (expMeasure r) := by
  have hterm (i : ℕ) (hi : i ∈ Finset.range (n+1)) :
      Integrable (fun x => ((n.choose i : ℝ) * r^i * (-1:ℝ)^(n-i)) * x^i) (expMeasure r) :=
    (exponential_pow_integrable r hr i).const_mul _
  rw [show (fun x => (r*x-1)^n) =
    fun x => ∑ i ∈ Finset.range (n+1), ((n.choose i : ℝ)*r^i*(-1:ℝ)^(n-i))*x^i by
      ext x
      rw [sub_eq_add_neg, add_pow]
      apply Finset.sum_congr rfl
      intro i hi
      rw [mul_pow]
      ring]
  exact integrable_finset_sum _ hterm

/-- Exact centered exponential moments, a finite binomial transform of n!. -/
theorem centered_exp_raw_moment (r : ℝ) (hr : 0 < r) (n : ℕ) :
    ∫ x, (r*x-1)^n ∂expMeasure r =
      ∑ i ∈ Finset.range (n+1), (n.choose i : ℝ)*(-1:ℝ)^(n-i)*(i.factorial : ℝ) := by
  have hterm (i : ℕ) (hi : i ∈ Finset.range (n+1)) :
      Integrable (fun x => ((n.choose i : ℝ) * r^i * (-1:ℝ)^(n-i)) * x^i) (expMeasure r) :=
    (exponential_pow_integrable r hr i).const_mul _
  rw [show (fun x => (r*x-1)^n) =
    fun x => ∑ i ∈ Finset.range (n+1), ((n.choose i : ℝ)*r^i*(-1:ℝ)^(n-i))*x^i by
      ext x
      rw [sub_eq_add_neg, add_pow]
      apply Finset.sum_congr rfl
      intro i hi
      rw [mul_pow]
      ring]
  rw [integral_finset_sum _ hterm]
  apply Finset.sum_congr rfl
  intro i hi
  rw [integral_const_mul, exponential_raw_moment r hr i]
  field_simp [ne_of_gt hr]

/-- Actual standardized exponential mean, second and fourth moments. -/
theorem centered_exp_moments (r : ℝ) (hr : 0 < r) :
    (∫ x, r*x-1 ∂expMeasure r) = 0 ∧
    (∫ x, (r*x-1)^2 ∂expMeasure r) = 1 ∧
    (∫ x, (r*x-1)^4 ∂expMeasure r) = 9 := by
  have h1 := centered_exp_raw_moment r hr 1
  have h2 := centered_exp_raw_moment r hr 2
  have h4 := centered_exp_raw_moment r hr 4
  norm_num [Finset.sum_range_succ, Nat.choose, Nat.factorial] at h1 h2 h4
  exact ⟨h1,h2,h4⟩

#print axioms FPT.centered_exp_pow_integrable
#print axioms FPT.centered_exp_raw_moment
#print axioms FPT.centered_exp_moments
end FPT
