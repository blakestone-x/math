module

public import FPTGaussianNormalized430V3
public import Mathlib.Probability.Moments.Tilted
public import Mathlib.Analysis.SpecialFunctions.Gamma.Beta
public import Mathlib.Analysis.Calculus.ContDiff.Deriv
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.FunProp

@[expose] public section

open MeasureTheory Measure ProbabilityTheory Set Filter Finset
open scoped ENNReal Topology BigOperators

namespace FPTGaussian

noncomputable def logGammaReal (s : ℝ) : ℝ := Real.log (Real.Gamma s)

theorem unit_exp_density_integral (g : ℝ→ℝ) :
    (∫ x,g x ∂expMeasure 1)=∫ x in Ioi (0:ℝ),Real.exp (-x)*g x := by
  change ∫ x,g x ∂volume.withDensity (exponentialPDF 1)=_
  have hPDF : Measurable (exponentialPDF 1) := (measurable_exponentialPDFReal 1).ennreal_ofReal
  have hfinite : ∀ᵐ x ∂volume, exponentialPDF 1 x<∞ := ae_of_all _ (fun _=>ENNReal.ofReal_lt_top)
  rw [integral_withDensity_eq_integral_toReal_smul hPDF hfinite]
  simp only [smul_eq_mul]
  have hEq : (fun x : ℝ=>(exponentialPDF 1 x).toReal*g x)=
      (Ici (0:ℝ)).indicator (fun x=>Real.exp (-x)*g x) := by
    funext x
    by_cases hp : 0≤x
    · rw [exponentialPDF_of_nonneg hp,ENNReal.toReal_ofReal (by positivity),
        indicator_of_mem (show x∈Ici (0:ℝ) from hp)]
      simp
    · rw [exponentialPDF_of_neg (lt_of_not_ge hp),ENNReal.toReal_zero,zero_mul,
        indicator_of_notMem (show x∉Ici (0:ℝ) from hp)]
  rw [hEq,integral_indicator measurableSet_Ici,integral_Ici_eq_integral_Ioi]

theorem unit_exp_density_integrable (g : ℝ→ℝ) :
    Integrable g (expMeasure 1) ↔
      IntegrableOn (fun x=>Real.exp (-x)*g x) (Ioi (0:ℝ)) := by
  change Integrable g (volume.withDensity (exponentialPDF 1)) ↔ _
  have hPDF : Measurable (exponentialPDF 1) := (measurable_exponentialPDFReal 1).ennreal_ofReal
  have hfinite : ∀ᵐ x ∂volume, exponentialPDF 1 x<∞ := ae_of_all _ (fun _=>ENNReal.ofReal_lt_top)
  rw [integrable_withDensity_iff_integrable_smul' hPDF hfinite]
  simp only [smul_eq_mul]
  have hEq : (fun x : ℝ=>(exponentialPDF 1 x).toReal*g x)=
      (Ici (0:ℝ)).indicator (fun x=>Real.exp (-x)*g x) := by
    funext x
    by_cases hp : 0≤x
    · rw [exponentialPDF_of_nonneg hp,ENNReal.toReal_ofReal (by positivity),
        indicator_of_mem (show x∈Ici (0:ℝ) from hp)]
      simp
    · rw [exponentialPDF_of_neg (lt_of_not_ge hp),ENNReal.toReal_zero,zero_mul,
        indicator_of_notMem (show x∉Ici (0:ℝ) from hp)]
  rw [hEq,integrable_indicator_iff measurableSet_Ici,integrableOn_Ici_iff_integrableOn_Ioi]

/-- The two-parameter exponential/log-exponential mixed moment is a
Gamma integral, with precisely sufficient integrability conditions. -/
theorem exp_log_mixed_integrable (u v w : ℝ) (hu : u<1) (hv : -1<v) :
    Integrable (fun x : ℝ=>Real.exp (u*x+v*Real.log x+w)) (expMeasure 1) := by
  rw [unit_exp_density_integrable]
  let r := 1-u
  have hr : 0<r := by unfold r; linarith
  have ha : 0<v+1 := by linarith
  have hG := Real.GammaIntegral_convergent ha
  rw [add_sub_cancel_right] at hG
  have hcomp : IntegrableOn (fun x : ℝ => Real.exp (-(r*x))*(r*x)^v) (Ioi 0) := by
    exact (integrableOn_Ioi_comp_mul_left_iff
      (fun x : ℝ=>Real.exp (-x)*x^v) 0 hr).mpr (by simpa using hG)
  have hscale := hcomp.const_mul (Real.exp w/(r^v))
  refine hscale.congr ?_
  filter_upwards [ae_restrict_mem measurableSet_Ioi] with x hx
  have hx' : 0<x:=hx
  change Real.exp w/r^v*(Real.exp (-(r*x))*(r*x)^v)=
    Real.exp (-x)*Real.exp (u*x+v*Real.log x+w)
  rw [Real.mul_rpow hr.le hx'.le,Real.rpow_def_of_pos hx',←Real.exp_add]
  have hrpow : r^v≠0 := (Real.rpow_pos_of_pos hr _).ne'
  rw [show Real.exp w/r^v*(Real.exp (-(r*x))*(r^v*Real.exp (Real.log x*v)))=
      Real.exp w*Real.exp (-(r*x))*Real.exp (Real.log x*v) by
        field_simp [hrpow],
    ←Real.exp_add,←Real.exp_add]
  congr 1
  unfold r
  ring

theorem exp_log_mixed_integral (u v w : ℝ) (hu : u<1) (hv : -1<v) :
    (∫ x : ℝ,Real.exp (u*x+v*Real.log x+w) ∂expMeasure 1)=
      Real.exp w * (1/(1-u))^(v+1:ℝ) * Real.Gamma (v+1) := by
  rw [unit_exp_density_integral]
  let r := 1-u
  have hr : 0<r := by unfold r; linarith
  have ha : 0<v+1 := by linarith
  have hEq : (∫ x : ℝ in Ioi 0,Real.exp (-x)*Real.exp (u*x+v*Real.log x+w)) =
      ∫ x : ℝ in Ioi 0,Real.exp w*(x^v*Real.exp (-(r*x))) := by
    apply setIntegral_congr_fun measurableSet_Ioi
    intro x hx
    have hx' : 0<x:=hx
    change Real.exp (-x)*Real.exp (u*x+v*Real.log x+w)=Real.exp w*(x^v*Real.exp (-(r*x)))
    rw [Real.rpow_def_of_pos hx',←Real.exp_add,←Real.exp_add,←Real.exp_add]
    congr 1
    unfold r
    ring
  rw [hEq,integral_const_mul]
  have hG := Real.integral_rpow_mul_exp_neg_mul_Ioi ha hr
  rw [add_sub_cancel_right] at hG
  rw [hG]
  unfold r
  ring

theorem log_exp_integrableExpSet (t : ℝ) (ht : -1<t) :
    t∈interior (integrableExpSet Real.log (expMeasure 1)) := by
  refine mem_interior_iff_mem_nhds.mpr ?_
  have hset : Ioi (-1:ℝ)⊆integrableExpSet Real.log (expMeasure 1) := by
    intro u hu
    exact (by simpa using exp_log_mixed_integrable 0 u 0 (by norm_num) hu :
      Integrable (fun x : ℝ=>Real.exp (u*Real.log x)) (expMeasure 1))
  exact Filter.mem_of_superset (Ioi_mem_nhds ht) hset

theorem log_exp_cgf (t : ℝ) (ht : -1<t) :
    cgf Real.log (expMeasure 1) t=logGammaReal (t+1) := by
  unfold cgf mgf logGammaReal
  congr 1
  simpa using exp_log_mixed_integral 0 t 0 (by norm_num) ht

theorem logGammaReal_analytic (s : ℝ) (hs : 0<s) : AnalyticAt ℝ logGammaReal s := by
  have h := analyticAt_cgf (log_exp_integrableExpSet (s-1) (by linarith))
  have hlin : AnalyticAt ℝ (fun x : ℝ=>x-1) s := analyticAt_id.sub analyticAt_const
  have hc := AnalyticAt.comp (f:=fun x : ℝ=>x-1) (x:=s) h hlin
  apply hc.congr
  filter_upwards [Ioi_mem_nhds hs] with x hx
  change cgf Real.log (expMeasure 1) (x-1)=logGammaReal x
  rw [log_exp_cgf _ (by have hx' : 0<x:=hx; linarith : -1<x-1)]
  congr 1
  ring

theorem logGammaReal_diff (s : ℝ) (hs : 0<s) : DifferentiableAt ℝ logGammaReal s :=
  (logGammaReal_analytic s hs).differentiableAt

theorem logGammaReal_deriv_diff (s : ℝ) (hs : 0<s) :
    DifferentiableAt ℝ (deriv logGammaReal) s := by
  have h : ContDiffAt ℝ 2 logGammaReal s := (logGammaReal_analytic s hs).contDiffAt
  exact (h.derivWithin (m:=1) (by norm_num)).differentiableAt (by norm_num)

theorem logGammaReal_reflection (s : ℝ) (hs : 0<s) (hs1 : s<1) :
    logGammaReal s+logGammaReal (1-s)=Real.log Real.pi-Real.log (Real.sin (Real.pi*s)) := by
  have h1 : 0<1-s := by linarith
  have hsin : 0<Real.sin (Real.pi*s) :=
    Real.sin_pos_of_pos_of_lt_pi (mul_pos Real.pi_pos hs) (by nlinarith [Real.pi_pos])
  unfold logGammaReal
  rw [←Real.log_mul (Real.Gamma_pos_of_pos hs).ne' (Real.Gamma_pos_of_pos h1).ne',
    Real.Gamma_mul_Gamma_one_sub,Real.log_div Real.pi_ne_zero hsin.ne']

theorem logGammaReal_duplication (s : ℝ) (hs : 0<s) :
    logGammaReal s+logGammaReal (s+1/2)=
      logGammaReal (2*s)+(1-2*s)*Real.log 2+Real.log (Real.sqrt Real.pi) := by
  have h2 : 0<s+1/2 := by positivity
  have h3 : 0<2*s := by positivity
  unfold logGammaReal
  rw [←Real.log_mul (Real.Gamma_pos_of_pos hs).ne' (Real.Gamma_pos_of_pos h2).ne',
    Real.Gamma_mul_Gamma_add_half,
    Real.log_mul (mul_ne_zero (Real.Gamma_pos_of_pos h3).ne' (Real.rpow_pos_of_pos (by norm_num) _).ne')
      (Real.sqrt_pos.mpr Real.pi_pos).ne',
    Real.log_mul (Real.Gamma_pos_of_pos h3).ne' (Real.rpow_pos_of_pos (by norm_num) _).ne',
    Real.log_rpow (by norm_num : 0<(2:ℝ))]


theorem logGammaReal_reflection_deriv (s : ℝ) (hs : 0<s) (hs1 : s<1) :
    deriv logGammaReal s-deriv logGammaReal (1-s)=
      -(Real.pi*Real.cos (Real.pi*s)/Real.sin (Real.pi*s)) := by
  have hg1 := (logGammaReal_diff s hs).hasDerivAt
  have hg2 := (logGammaReal_diff (1-s) (by linarith)).hasDerivAt
  have hl := hg1.add (hg2.comp s ((hasDerivAt_const s (1:ℝ)).sub (hasDerivAt_id s)))
  have hsin : 0<Real.sin (Real.pi*s) :=
    Real.sin_pos_of_pos_of_lt_pi (mul_pos Real.pi_pos hs) (by nlinarith [Real.pi_pos])
  have hsind := (Real.hasDerivAt_sin (Real.pi*s)).comp s ((hasDerivAt_id s).const_mul Real.pi)
  have hr := (hasDerivAt_const s (Real.log Real.pi)).sub (hsind.log hsin.ne')
  have he : (fun t=>logGammaReal t+logGammaReal (1-t)) =ᶠ[𝓝 s]
      (fun t=>Real.log Real.pi-Real.log (Real.sin (Real.pi*t))) := by
    filter_upwards [Ioo_mem_nhds hs hs1] with t ht
    exact logGammaReal_reflection t ht.1 ht.2
  have hle : deriv (fun t=>logGammaReal t+logGammaReal (1-t)) s =
      deriv logGammaReal s-deriv logGammaReal (1-s) := by
    convert hl.deriv using 1 <;> simp [Function.comp_def] <;> ring
  have hre : deriv (fun t=>Real.log Real.pi-Real.log (Real.sin (Real.pi*t))) s =
      -(Real.pi*Real.cos (Real.pi*s)/Real.sin (Real.pi*s)) := by
    convert hr.deriv using 1 <;> simp [Function.comp_def] <;> ring
  exact hle.symm.trans (he.deriv_eq.trans hre)

theorem logGammaReal_second_half :
    deriv (deriv logGammaReal) (1/2)=Real.pi^2/2 := by
  let s : ℝ := 1/2
  have hg := (logGammaReal_deriv_diff s (by norm_num [s])).hasDerivAt
  have hg2 := (logGammaReal_deriv_diff (1-s) (by norm_num [s])).hasDerivAt
  have hlin : HasDerivAt (fun t : ℝ=>1-t) (-1) s := by
    simpa using (hasDerivAt_const s (1:ℝ)).sub (hasDerivAt_id s)
  have hl := hg.sub (hg2.comp s hlin)
  have hangle : Real.pi*s=Real.pi/2 := by unfold s; ring
  have hsin : Real.sin (Real.pi*s)=1 := by rw [hangle,Real.sin_pi_div_two]
  have hcos : Real.cos (Real.pi*s)=0 := by rw [hangle,Real.cos_pi_div_two]
  have hc := (Real.hasDerivAt_cos (Real.pi*s)).comp s ((hasDerivAt_id s).const_mul Real.pi)
  have hsind := (Real.hasDerivAt_sin (Real.pi*s)).comp s ((hasDerivAt_id s).const_mul Real.pi)
  have hr := ((hc.const_mul Real.pi).div hsind (by change Real.sin (Real.pi*s)≠0; rw [hsin]; norm_num)).neg
  have he : (fun t=>deriv logGammaReal t-deriv logGammaReal (1-t)) =ᶠ[𝓝 s]
      (fun t=>-(Real.pi*Real.cos (Real.pi*t)/Real.sin (Real.pi*t))) := by
    filter_upwards [Ioo_mem_nhds (show 0<s by norm_num [s]) (show s<1 by norm_num [s])] with t ht
    exact logGammaReal_reflection_deriv t ht.1 ht.2
  have hle : deriv (fun t=>deriv logGammaReal t-deriv logGammaReal (1-t)) s =
      2*deriv (deriv logGammaReal) s := by
    have hs : 1-s=s := by norm_num [s]
    convert hl.deriv using 1 <;> simp [hs] <;> ring
  have hre : deriv (fun t=>-(Real.pi*Real.cos (Real.pi*t)/Real.sin (Real.pi*t))) s =
      Real.pi^2 := by
    convert hr.deriv using 1 <;> simp [Function.comp_def,hsin,hcos] <;> ring
  have hh := hle.symm.trans (he.deriv_eq.trans hre)
  unfold s at hh
  linarith

theorem logGammaReal_duplication_deriv (s : ℝ) (hs : 0<s) :
    deriv logGammaReal s+deriv logGammaReal (s+1/2)=
      2*deriv logGammaReal (2*s)-2*Real.log 2 := by
  have hg1 := (logGammaReal_diff s hs).hasDerivAt
  have hg2 := (logGammaReal_diff (s+1/2) (by positivity)).hasDerivAt
  have hg3 := (logGammaReal_diff (2*s) (by positivity)).hasDerivAt
  have hl := hg1.add (hg2.comp s ((hasDerivAt_id s).add (hasDerivAt_const s (1/2:ℝ))))
  have hr := ((hg3.comp s ((hasDerivAt_id s).const_mul (2:ℝ))).add
    (((hasDerivAt_const s (1:ℝ)).sub ((hasDerivAt_id s).const_mul (2:ℝ))).mul_const (Real.log 2))).add
      (hasDerivAt_const s (Real.log (Real.sqrt Real.pi)))
  have he : (fun t=>logGammaReal t+logGammaReal (t+1/2)) =ᶠ[𝓝 s]
      (fun t=>logGammaReal (2*t)+(1-2*t)*Real.log 2+Real.log (Real.sqrt Real.pi)) := by
    filter_upwards [Ioi_mem_nhds hs] with t ht
    exact logGammaReal_duplication t ht
  have hle : deriv (fun t=>logGammaReal t+logGammaReal (t+1/2)) s =
      deriv logGammaReal s+deriv logGammaReal (s+1/2) := by
    convert hl.deriv using 1 <;> simp [Function.comp_def]
  have hre : deriv (fun t=>logGammaReal (2*t)+(1-2*t)*Real.log 2+Real.log (Real.sqrt Real.pi)) s =
      2*deriv logGammaReal (2*s)-2*Real.log 2 := by
    convert hr.deriv using 1 <;> simp [Function.comp_def] <;> ring
  exact hle.symm.trans (he.deriv_eq.trans hre)

theorem logGammaReal_second_one :
    deriv (deriv logGammaReal) 1=Real.pi^2/6 := by
  let s : ℝ := 1/2
  have hg1 := (logGammaReal_deriv_diff s (by norm_num [s])).hasDerivAt
  have hg2 := (logGammaReal_deriv_diff (s+1/2) (by norm_num [s])).hasDerivAt
  have hg3 := (logGammaReal_deriv_diff (2*s) (by norm_num [s])).hasDerivAt
  have hlin1 : HasDerivAt (fun t : ℝ=>t+1/2) 1 s := by
    exact (hasDerivAt_id s).add_const (1/2:ℝ)
  have hlin2 : HasDerivAt (fun t : ℝ=>2*t) 2 s := by
    simpa using (hasDerivAt_id s).const_mul (2:ℝ)
  have hl := hg1.add (HasDerivAt.comp (h:=fun t : ℝ=>t+1/2) s hg2 hlin1)
  have hr := ((HasDerivAt.comp (h:=fun t : ℝ=>2*t) s hg3 hlin2).const_mul (2:ℝ)).sub
      (hasDerivAt_const s (2*Real.log 2))
  have he : (fun t=>deriv logGammaReal t+deriv logGammaReal (t+1/2)) =ᶠ[𝓝 s]
      (fun t=>2*deriv logGammaReal (2*t)-2*Real.log 2) := by
    filter_upwards [Ioi_mem_nhds (show 0<s by norm_num [s])] with t ht
    exact logGammaReal_duplication_deriv t ht
  have hle : deriv (fun t=>deriv logGammaReal t+deriv logGammaReal (t+1/2)) s =
      deriv (deriv logGammaReal) s+deriv (deriv logGammaReal) 1 := by
    convert hl.deriv using 1 <;> norm_num [Function.comp_def,s]
  have hre : deriv (fun t=>2*deriv logGammaReal (2*t)-2*Real.log 2) s =
      4*deriv (deriv logGammaReal) 1 := by
    convert hr.deriv using 1 <;> simp [Function.comp_def,s] <;> ring
  have hh := hle.symm.trans (he.deriv_eq.trans hre)
  unfold s at hh
  rw [logGammaReal_second_half] at hh
  linarith

noncomputable def expCostReal (x : ℝ) : ℝ := x-1-Real.log x

theorem exp_cost_integrableExpSet (t : ℝ) (ht : t<1) :
    t∈interior (integrableExpSet expCostReal (expMeasure 1)) := by
  refine mem_interior_iff_mem_nhds.mpr ?_
  have hset : Iio (1:ℝ)⊆integrableExpSet expCostReal (expMeasure 1) := by
    intro u hu
    have hu' : u<1:=hu
    have h := exp_log_mixed_integrable u (-u) (-u) hu (by linarith : -1< -u)
    change Integrable (fun x : ℝ=>Real.exp (u*expCostReal x)) (expMeasure 1)
    refine h.congr (ae_of_all _ fun x=>?_)
    unfold expCostReal
    congr 1
    ring
  exact Filter.mem_of_superset (Iio_mem_nhds ht) hset

theorem exp_cost_cgf (t : ℝ) (ht : t<1) :
    cgf expCostReal (expMeasure 1) t =
      -t+(t-1)*Real.log (1-t)+logGammaReal (1-t) := by
  have h1 : 0<1-t := by linarith
  have h := exp_log_mixed_integral t (-t) (-t) ht (by linarith : -1< -t)
  have he : (∫ x : ℝ,Real.exp (t*expCostReal x) ∂expMeasure 1)=
      Real.exp (-t)*(1/(1-t))^(1-t:ℝ)*Real.Gamma (1-t) := by
    rw [show -t+1=1-t by ring] at h
    rw [←h]
    congr 1
    funext x
    unfold expCostReal
    congr 1
    ring
  unfold cgf mgf logGammaReal
  rw [he,Real.log_mul (mul_ne_zero (Real.exp_pos _).ne'
      (Real.rpow_pos_of_pos (by positivity) _).ne') (Real.Gamma_pos_of_pos h1).ne',
      Real.log_mul (Real.exp_pos _).ne' (Real.rpow_pos_of_pos (by positivity) _).ne',
      Real.log_exp,Real.log_rpow (by positivity),Real.log_div one_ne_zero h1.ne',Real.log_one]
  ring

theorem exp_cost_cgf_deriv (t : ℝ) (ht : t<1) :
    deriv (cgf expCostReal (expMeasure 1)) t=
      Real.log (1-t)-deriv logGammaReal (1-t) := by
  have h1 : 0<1-t := by linarith
  have hg := (logGammaReal_diff (1-t) h1).hasDerivAt
  have hlin := (hasDerivAt_const t (1:ℝ)).sub (hasDerivAt_id t)
  have hlog := hlin.log h1.ne'
  have hp := ((hasDerivAt_id t).sub (hasDerivAt_const t (1:ℝ))).mul hlog
  have hr := (((hasDerivAt_id t).neg).add hp).add (hg.comp t hlin)
  have he : cgf expCostReal (expMeasure 1) =ᶠ[𝓝 t]
      (fun s=>-s+(s-1)*Real.log (1-s)+logGammaReal (1-s)) := by
    filter_upwards [Iio_mem_nhds ht] with s hs
    exact exp_cost_cgf s hs
  rw [he.deriv_eq]
  convert hr.deriv using 1 <;> simp [Function.comp_def] <;> field_simp [h1.ne'] <;> ring

theorem exp_cost_cgf_second_zero :
    deriv (deriv (cgf expCostReal (expMeasure 1))) 0=
      Real.pi^2/6-1 := by
  have hg := (logGammaReal_deriv_diff (1-(0:ℝ)) (by norm_num)).hasDerivAt
  have hlin : HasDerivAt (fun t : ℝ=>1-t) (-1) 0 := by
    simpa using (hasDerivAt_const (0:ℝ) (1:ℝ)).sub (hasDerivAt_id 0)
  have hlog := hlin.log (by norm_num : (1:ℝ)-0≠0)
  have hr := hlog.sub (hg.comp (0:ℝ) hlin)
  have he : deriv (cgf expCostReal (expMeasure 1)) =ᶠ[𝓝 (0:ℝ)]
      (fun t=>Real.log (1-t)-deriv logGammaReal (1-t)) := by
    filter_upwards [Iio_mem_nhds (show (0:ℝ)<1 by norm_num)] with t ht
    exact exp_cost_cgf_deriv t ht
  rw [he.deriv_eq]
  rw [←logGammaReal_second_one]
  convert hr.deriv using 1 <;> simp [Function.comp_def] <;> ring

/-- Exact evaluated Gaussian variance, via the cumulant of X−1−log X. -/
theorem unitExpCostVariance_exact : unitExpCostVariance=Real.pi^2/6-1 := by
  letI : IsProbabilityMeasure (expMeasure 1) := isProbabilityMeasure_expMeasure zero_lt_one
  have ht := exp_cost_integrableExpSet 0 zero_lt_one
  have hv := variance_tilted_mul ht
  simp only [zero_mul,show (fun _ : ℝ=> (0:ℝ))=0 by rfl, tilted_zero] at hv
  change unitExpCostVariance=iteratedDeriv 2 (cgf expCostReal (expMeasure 1)) 0 at hv
  rw [iteratedDeriv_succ,iteratedDeriv_one] at hv
  exact hv.trans exp_cost_cgf_second_zero

#print axioms unitExpCostVariance_exact
end FPTGaussian
