import SpectralTransfer
import Mathlib.Probability.Distributions.Poisson.Basic
import Mathlib.Probability.Independence.Integration
import Mathlib.Analysis.Complex.ExponentialBounds

noncomputable section
open MeasureTheory ProbabilityTheory
open scoped NNReal BigOperators
namespace AldousLi

theorem poisson_mgf_summable (r : ℝ≥0) (t : ℝ) :
    HasSum (fun n : ℕ => Real.exp (-(r:ℝ))*(r:ℝ)^n/(n.factorial:ℝ)*Real.exp (t*n))
      (Real.exp ((r:ℝ)*(Real.exp t-1))) := by
  convert (NormedSpace.expSeries_div_hasSum_exp ((r:ℝ)*Real.exp t)).mul_left (Real.exp (-(r:ℝ))) using 1
  · funext n
    rw [mul_comm t (n:ℝ),Real.exp_nat_mul,mul_pow]
    ring
  · rw [← Real.exp_eq_exp_ℝ,← Real.exp_add]
    congr 1
    ring

theorem poisson_mgf_integrable (r : ℝ≥0) (t : ℝ) :
    Integrable (fun n : ℕ=>Real.exp (t*n)) (poissonMeasure r) := by
  rw [integrable_poissonMeasure_iff]
  simpa [Real.norm_eq_abs,abs_of_nonneg (Real.exp_pos _).le] using (poisson_mgf_summable r t).summable

theorem poisson_mgf (r : ℝ≥0) (t : ℝ) :
    ∫ n : ℕ, Real.exp (t*n) ∂poissonMeasure r = Real.exp ((r:ℝ)*(Real.exp t-1)) := by
  rw [integral_poissonMeasure]
  simpa [smul_eq_mul] using (poisson_mgf_summable r t).tsum_eq

theorem poisson_exp_markov (r : ℝ≥0) (t z : ℝ) :
    Real.exp z * (poissonMeasure r).real {n : ℕ | z≤t*n} ≤
      Real.exp ((r:ℝ)*(Real.exp t-1)) := by
  have h := mul_meas_ge_le_integral_of_nonneg
    (μ:=poissonMeasure r) (f:=fun n : ℕ=>Real.exp (t*n))
    (Filter.Eventually.of_forall (fun n=> (Real.exp_pos _).le))
    (poisson_mgf_integrable r t) (Real.exp z)
  rw [poisson_mgf] at h
  have he : {n : ℕ | Real.exp z≤Real.exp (t*n)}={n : ℕ | z≤t*n} := by ext n; simp
  rwa [he] at h

theorem poisson_upper_quarter (r : ℝ≥0) (z : ℝ) (hz : 0≤z) (hr : (r:ℝ)≤z/4) :
    (poissonMeasure r).real {n : ℕ | z≤(n:ℝ)}≤Real.exp (-z/2) := by
  have hl : 0<Real.log 4 := Real.log_pos (by norm_num)
  have hm := poisson_exp_markov r (Real.log 4) (Real.log 4*z)
  have he : {n : ℕ | Real.log 4*z≤Real.log 4*n}={n : ℕ | z≤(n:ℝ)} := by
    ext n
    simp [mul_le_mul_iff_of_pos_left hl]
  rw [Real.exp_log (by norm_num : (0:ℝ)<4),he] at hm
  have hlog : (5:ℝ)/4≤Real.log 4 := by
    rw [show (4:ℝ)=2*2 by norm_num,Real.log_mul (by norm_num) (by norm_num)]
    linarith [Real.log_two_gt_d9]
  have hE : Real.exp ((r:ℝ)*(4-1))≤Real.exp (3*z/4) := Real.exp_le_exp.mpr (by linarith)
  have hM := hm.trans hE
  have hpos := Real.exp_pos (Real.log 4*z)
  have hh : (poissonMeasure r).real {n : ℕ | z≤(n:ℝ)}≤Real.exp (3*z/4)/Real.exp (Real.log 4*z) :=
    (le_div_iff₀ hpos).mpr (by simpa [mul_comm] using hM)
  rw [← Real.exp_sub] at hh
  exact hh.trans (Real.exp_le_exp.mpr (by nlinarith [mul_le_mul_of_nonneg_right hlog hz]))

theorem poisson_lower_half (r : ℝ≥0) :
    (poissonMeasure r).real {n : ℕ | (n:ℝ)≤(r:ℝ)/2}≤Real.exp (-(r:ℝ)/8) := by
  have hl : 0<Real.log 2 := Real.log_pos (by norm_num)
  have hm := poisson_exp_markov r (-Real.log 2) (-Real.log 2*((r:ℝ)/2))
  have he : {n : ℕ | -Real.log 2*((r:ℝ)/2)≤ -Real.log 2*n}={n : ℕ | (n:ℝ)≤(r:ℝ)/2} := by
    ext n
    simp [mul_le_mul_iff_of_pos_left hl]
  rw [Real.exp_neg,Real.exp_log (by norm_num : (0:ℝ)<2),he] at hm
  have hh : (poissonMeasure r).real {n : ℕ | (n:ℝ)≤(r:ℝ)/2}≤
      Real.exp ((r:ℝ)*(2⁻¹-1))/Real.exp (-Real.log 2*((r:ℝ)/2)) :=
    (le_div_iff₀ (Real.exp_pos _)).mpr (by simpa [mul_comm] using hm)
  rw [← Real.exp_sub] at hh
  have hlog : Real.log 2≤3/4 := by linarith [Real.log_two_lt_d9]
  exact hh.trans (Real.exp_le_exp.mpr (by nlinarith [mul_le_mul_of_nonneg_right hlog r.coe_nonneg]))

end AldousLi

#print axioms AldousLi.poisson_mgf_summable
#print axioms AldousLi.poisson_mgf_integrable
#print axioms AldousLi.poisson_mgf
#print axioms AldousLi.poisson_exp_markov
#print axioms AldousLi.poisson_upper_quarter
#print axioms AldousLi.poisson_lower_half
