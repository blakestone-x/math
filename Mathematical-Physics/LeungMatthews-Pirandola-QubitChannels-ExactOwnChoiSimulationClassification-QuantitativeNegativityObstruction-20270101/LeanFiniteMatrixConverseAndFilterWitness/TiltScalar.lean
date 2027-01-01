import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Analysis.SpecialFunctions.Pow.Real
namespace OwnChoi
noncomputable section
def optimalTilt (r : ℝ) : ℝ := r/(1+Real.sqrt (1-r^2))
theorem tilt_parameter (r : ℝ) (hr : 0<r) (hr1 : r<1) :
    let t := optimalTilt r
    0<t ∧ t<1 ∧ r=2*t/(1+t^2) := by
  dsimp [optimalTilt]
  let s := Real.sqrt (1-r^2)
  have hs2 : s^2=1-r^2 := Real.sq_sqrt (by nlinarith)
  have hs : 0<s := Real.sqrt_pos.mpr (by nlinarith)
  have h1 : 0<1+s := by positivity
  refine ⟨div_pos hr h1,(div_lt_one h1).mpr (by linarith),?_⟩
  change r=2*(r/(1+s))/(1+(r/(1+s))^2)
  field_simp
  nlinarith [congrArg (fun z : ℝ => r*z) hs2]
theorem filter_gain_exact (r t e : ℝ) (hr1 : r<1) (ht : 0<t) (ht1 : t<1)
    (he : 0≤e) (he1 : e<1) (hrt : r=2*t/(1+t^2)) :
    (1-e^2)/(1-e*r) ≤ 1+t^2 ∧ (1-t^2)/(1-t*r)=1+t^2 ∧ (r-t)/(1-r*t)=t := by
  have hp : 0<1-e*r := by nlinarith [mul_le_mul_of_nonneg_left hr1.le he]
  have hp' : 0<1-t*r := by nlinarith [mul_le_mul_of_nonneg_left hr1.le ht.le]
  have heq : r*(1+t^2)=2*t := (eq_div_iff (by positivity : (1+t^2:ℝ)≠0)).mp hrt
  refine ⟨(div_le_iff₀ hp).mpr ?_,(div_eq_iff hp'.ne').mpr ?_,(div_eq_iff (by rw [mul_comm r t]; exact hp'.ne')).mpr ?_⟩
  · have H : (1+t^2)*(1-e*r)-(1-e^2)=(e-t)^2 := by nlinarith [congrArg (fun z : ℝ => e*z) heq]
    linarith [sq_nonneg (e-t)]
  · nlinarith [congrArg (fun z : ℝ => t*z) heq]
  · nlinarith
theorem diameter_bound (t : ℝ) (ht : 0≤t) (ht1 : t≤1) :
    0<1+t+Real.sqrt (1-t^2) ∧ 1+t+Real.sqrt (1-t^2) ≤ 1+Real.sqrt 2 := by
  have h := Real.sq_sqrt (show 0≤1-t^2 by nlinarith)
  have hp := Real.sqrt_nonneg (1-t^2)
  have hp2 := Real.sqrt_nonneg 2
  have h2 := Real.sq_sqrt (by norm_num : 0≤(2:ℝ))
  refine ⟨by positivity,?_⟩
  have hs : (t+Real.sqrt (1-t^2))^2≤2 := by nlinarith [sq_nonneg (t-Real.sqrt (1-t^2))]
  have hh := (sq_le_sq₀ (by positivity : 0≤t+Real.sqrt (1-t^2)) hp2).mp (by linarith)
  linarith
theorem deterministic_error_bound (N r ε : ℝ) (hN : 0<N) (hr : 0<r) (hr1 : r<1)
    (hw : N*(optimalTilt r)^2 ≤ ((1+optimalTilt r+Real.sqrt (1-(optimalTilt r)^2))/2)*ε) :
    0 < 2*N*(optimalTilt r)^2/(1+Real.sqrt 2) ∧
    2*N*(optimalTilt r)^2/(1+Real.sqrt 2) ≤ 2*N*(optimalTilt r)^2/(1+optimalTilt r+Real.sqrt (1-(optimalTilt r)^2)) ∧
    2*N*(optimalTilt r)^2/(1+optimalTilt r+Real.sqrt (1-(optimalTilt r)^2)) ≤ ε := by
  obtain ⟨ht,ht1,_⟩ := tilt_parameter r hr hr1
  obtain ⟨hp,hp'⟩:=diameter_bound (optimalTilt r) ht.le ht1.le
  refine ⟨by positivity,div_le_div_of_nonneg_left (by positivity) hp hp', (div_le_iff₀ hp).mpr ?_⟩
  linarith
theorem heralded_exact_bound (r p : ℝ) (hr : 0<r) (hr1 : r<1) (h : 1+(optimalTilt r)^2≤p⁻¹) :
    p≤(1+(optimalTilt r)^2)⁻¹ ∧ (1+(optimalTilt r)^2)⁻¹<1 := by
  obtain ⟨ht,_,_⟩ := tilt_parameter r hr hr1
  have ht2 : 0<(optimalTilt r)^2 := sq_pos_of_pos ht
  refine ⟨?_,?_⟩
  · have h' := inv_anti₀ (by positivity : 0<1+(optimalTilt r)^2) h
    simpa using h'
  · exact inv_lt_one_of_one_lt₀ (by linarith)
end
end OwnChoi

#print axioms OwnChoi.optimalTilt
#print axioms OwnChoi.tilt_parameter
#print axioms OwnChoi.filter_gain_exact
#print axioms OwnChoi.diameter_bound
#print axioms OwnChoi.deterministic_error_bound
#print axioms OwnChoi.heralded_exact_bound
