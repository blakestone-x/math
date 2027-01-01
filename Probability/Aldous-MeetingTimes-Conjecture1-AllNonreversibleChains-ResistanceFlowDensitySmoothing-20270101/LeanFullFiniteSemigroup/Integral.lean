import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.Tactic
open MeasureTheory Set
namespace AldousMeeting

theorem shifted_exp_integrable (a T : ℝ) (ha : 0<a) :
    IntegrableOn (fun t:ℝ=>Real.exp (-a*(t-T))) (Ioi T) := by
  have he : (fun t:ℝ=>Real.exp (-a*(t-T)))=
      fun t=>Real.exp (a*T)*Real.exp (-a*t) := by
    funext t
    rw [←Real.exp_add]
    congr 1
    ring
  rw [he]
  exact (integrableOn_exp_mul_Ioi (a:= -a) (by linarith) T).const_mul _

theorem shifted_exp_integral (a T : ℝ) (ha : 0<a) :
    (∫ t in Ioi T,Real.exp (-a*(t-T)))=1/a := by
  have he : (fun t:ℝ=>Real.exp (-a*(t-T)))=
      fun t=>Real.exp (a*T)*Real.exp (-a*t) := by
    funext t
    rw [←Real.exp_add]
    congr 1
    ring
  rw [he,integral_const_mul,integral_exp_mul_Ioi (by linarith : -a<0)]
  rw [neg_mul,Real.exp_neg]
  field_simp [(Real.exp_pos (a*T)).ne',ha.ne']

theorem burnin_exponential_identity (R t : ℝ) (hR : 0<R) :
    3*Real.exp (-(2/R)*(t-R/4))=
      Real.exp (-(2/R)*(t-(R/4+(R/2)*Real.log 3))) := by
  nth_rw 1 [←Real.exp_log (show 0<(3:ℝ) by norm_num)]
  rw [←Real.exp_add]
  congr 1
  field_simp [hR.ne']
  ring

theorem exact_tail_integral_bound (tail : ℝ→ℝ) (R : ℝ) (hR : 0<R)
    (hI : IntegrableOn tail (Ioi 0))
    (hprob : ∀t≥0,tail t≤1)
    (hTail : ∀t≥R/4,tail t≤3*Real.exp (-(2/R)*(t-R/4))) :
    (∫ t in Ioi 0,tail t)≤(3/4+Real.log 3/2)*R := by
  let T:=R/4+(R/2)*Real.log 3
  have hT : 0≤T := by
    unfold T
    exact add_nonneg (by positivity) (mul_nonneg (by positivity) (Real.log_nonneg (by norm_num)))
  have hT' : R/4≤T := by
    unfold T
    have H:=mul_nonneg (show 0≤R/2 by positivity) (Real.log_nonneg (show (1:ℝ)≤3 by norm_num))
    linarith
  have hI1 : IntegrableOn tail (Ioc 0 T) := hI.mono_set Ioc_subset_Ioi_self
  have hI2 : IntegrableOn tail (Ioi T) := hI.mono_set (fun t ht=>hT.trans_lt ht)
  have hconst : IntegrableOn (fun _ : ℝ=>(1:ℝ)) (Ioc 0 T) :=
    (continuous_const.intervalIntegrable 0 T).1
  have hfirst : (∫ t in Ioc 0 T,tail t)≤T := by
    calc
      _ ≤ ∫ t in Ioc 0 T,(1:ℝ) := setIntegral_mono_on hI1 hconst measurableSet_Ioc
        (fun t ht=>hprob t ht.1.le)
      _ = T := by rw [←intervalIntegral.integral_of_le hT]; simp
  have ha : 0<2/R := by positivity
  have hE:=shifted_exp_integrable (2/R) T ha
  have hsecond : (∫ t in Ioi T,tail t)≤R/2 := by
    calc
      _ ≤ ∫ t in Ioi T,Real.exp (-(2/R)*(t-T)) := setIntegral_mono_on hI2 hE measurableSet_Ioi (fun t ht=>by
        have H:=hTail t (hT'.trans ht.le)
        rw [burnin_exponential_identity R t hR] at H
        exact H)
      _ = 1/(2/R) := shifted_exp_integral _ _ ha
      _ = R/2 := by field_simp [hR.ne']
  rw [←Ioc_union_Ioi_eq_Ioi hT,setIntegral_union Ioc_disjoint_Ioi_same measurableSet_Ioi hI1 hI2]
  have H:=add_le_add hfirst hsecond
  unfold T at H
  linarith

end AldousMeeting

#print axioms AldousMeeting.shifted_exp_integrable
#print axioms AldousMeeting.shifted_exp_integral
#print axioms AldousMeeting.burnin_exponential_identity
#print axioms AldousMeeting.exact_tail_integral_bound
