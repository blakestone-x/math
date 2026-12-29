import Mathlib.Tactic
import Mathlib.Analysis.SpecialFunctions.Log.Deriv

open Filter
open scoped Topology

namespace BRWBarrierFormal

noncomputable def V (J s : ℝ) :=
  1/s + Real.log s/s^2 + J*(Real.log s)^2/s^3

noncomputable def V1 (J s : ℝ) :=
  -1/s^2 + (1-2*Real.log s)/s^3 + J*(2*Real.log s-3*(Real.log s)^2)/s^4

noncomputable def V2 (J s : ℝ) :=
  2/s^3 + (6*Real.log s-5)/s^4 +
    J*(12*(Real.log s)^2-14*Real.log s+2)/s^5

theorem V_deriv (J s : ℝ) (hs : s ≠ 0) : HasDerivAt (V J) (V1 J s) s := by
  have h := hasDerivAt_id s
  have hl := Real.hasDerivAt_log hs
  have h1 := (hasDerivAt_const s (1:ℝ)).div h hs
  have h2 := hl.div (h.pow 2) (pow_ne_zero _ hs)
  have h3 := ((hl.pow 2).const_mul J).div (h.pow 3) (pow_ne_zero _ hs)
  convert h1.add h2 |>.add h3 using 1
  simp [V1,id]
  field_simp

theorem V1_deriv (J s : ℝ) (hs : s ≠ 0) : HasDerivAt (V1 J) (V2 J s) s := by
  have h := hasDerivAt_id s
  have hl := Real.hasDerivAt_log hs
  have h1 := (hasDerivAt_const s (-1:ℝ)).div (h.pow 2) (pow_ne_zero _ hs)
  have h2 := ((hasDerivAt_const s (1:ℝ)).sub (hl.const_mul 2)).div (h.pow 3) (pow_ne_zero _ hs)
  have h3 := (((hl.const_mul 2).sub ((hl.pow 2).const_mul 3)).const_mul J).div
    (h.pow 4) (pow_ne_zero _ hs)
  convert h1.add h2 |>.add h3 using 1
  simp [V2,id]
  field_simp
  ring

noncomputable def residual (J s : ℝ) := V2 J s / 2 - V1 J s - (V J s)^2

theorem residual_formula (J s : ℝ) (hs : s ≠ 0) :
    residual J s =
      ((J-1)*(Real.log s)^2+(3-2*J)*Real.log s-5/2)/s^4 +
      J*(-2*(Real.log s)^3+6*(Real.log s)^2-7*Real.log s+1)/s^5 -
      J^2*(Real.log s)^4/s^6 := by
  unfold residual V V1 V2
  field_simp
  ring

noncomputable def normalizedResidual (J s : ℝ) :=
  residual J s*s^4/(Real.log s)^2

theorem normalized_formula (J s : ℝ) (hs : s≠0) (hl : Real.log s≠0) :
    normalizedResidual J s =
      J-1+(3-2*J)/Real.log s-(5/2)/(Real.log s)^2 +
      J*(-2*(Real.log s/s)+6/s-7/(s*Real.log s)+1/(s*(Real.log s)^2)) -
      J^2*(Real.log s/s)^2 := by
  unfold normalizedResidual
  rw [residual_formula J s hs]
  field_simp

noncomputable def H (C t : ℝ) := t^2-2*t*Real.log t+C*t
noncomputable def H1 (C t : ℝ) := 2*t-2*Real.log t-2+C
noncomputable def H2 (t : ℝ) := 2-2/t

theorem H_deriv (C t : ℝ) (ht : t≠0) : HasDerivAt (H C) (H1 C t) t := by
  have h := hasDerivAt_id t
  have hl := Real.hasDerivAt_log ht
  convert ((h.pow 2).sub ((h.const_mul 2).mul hl)).add (h.const_mul C) using 1
  simp [H1,id]
  field_simp
  ring

theorem H1_deriv (C t : ℝ) (ht : t≠0) : HasDerivAt (H1 C) (H2 t) t := by
  have h := hasDerivAt_id t
  have hl := Real.hasDerivAt_log ht
  convert (((h.const_mul 2).sub (hl.const_mul 2)).sub (hasDerivAt_const t (2:ℝ))).add
    (hasDerivAt_const t C) using 1
  simp [H2,div_eq_mul_inv]

theorem harmonic_exact_residual (C t : ℝ) (ht : t≠0) :
    H1 C t + H2 t /2 - 2*(1/t+Real.log t/t^2)*H C t =
      -1-C-1/t +4*(Real.log t)^2/t-2*C*Real.log t/t := by
  unfold H H1 H2
  field_simp
  ring


theorem normalized_limit (J : ℝ) : Tendsto (normalizedResidual J) atTop (𝓝 (J-1)) := by
  have ha : Tendsto (fun s : ℝ => (Real.log s)⁻¹) atTop (𝓝 0) :=
    Real.tendsto_log_atTop.inv_tendsto_atTop
  have hb : Tendsto (fun s : ℝ => s⁻¹) atTop (𝓝 0) := tendsto_inv_atTop_zero
  have hc : Tendsto (fun s : ℝ => Real.log s/s) atTop (𝓝 0) := by
    simpa using Real.tendsto_pow_log_div_mul_add_atTop 1 0 1 one_ne_zero
  have hconst : Tendsto (fun _ : ℝ => J-1) atTop (𝓝 (J-1)) := tendsto_const_nhds
  have hpart := (((hc.const_mul (-2)).add (hb.const_mul 6)).sub ((hb.mul ha).const_mul 7)).add (hb.mul (ha.pow 2))
  have hr := (((hconst.add (ha.const_mul (3-2*J))).sub ((ha.pow 2).const_mul (5/2))).add
    (hpart.const_mul J)).sub ((hc.pow 2).const_mul (J^2))
  have hr' : Tendsto (fun s : ℝ =>
      J-1+(3-2*J)*(Real.log s)⁻¹-(5/2)*((Real.log s)⁻¹)^2 +
      J*(-2*(Real.log s/s)+6*s⁻¹-7*(s⁻¹*(Real.log s)⁻¹)+
        s⁻¹*((Real.log s)⁻¹)^2)-J^2*(Real.log s/s)^2) atTop (𝓝 (J-1)) := by
    simpa using hr
  apply hr'.congr'
  filter_upwards [eventually_gt_atTop (1:ℝ)] with s hs
  have hs0 : s≠0 := by linarith
  have hl : Real.log s≠0 := ne_of_gt (Real.log_pos hs)
  rw [normalized_formula J s hs0 hl]
  field_simp

theorem upper_residual_eventually :
    ∀ᶠ s : ℝ in atTop, residual 0 s < -(1/2)*(Real.log s)^2/s^4 := by
  have h0 : Tendsto (normalizedResidual 0) atTop (𝓝 (-1:ℝ)) := by
    simpa using normalized_limit 0
  have hconst : Tendsto (fun _ : ℝ => -(1/2:ℝ)) atTop (𝓝 (-(1/2:ℝ))) := tendsto_const_nhds
  filter_upwards [h0.eventually_lt hconst (by norm_num),eventually_gt_atTop (1:ℝ)] with s h hs
  have hs0 : 0<s := by linarith
  have hl : 0<Real.log s := Real.log_pos hs
  unfold normalizedResidual at h
  have hh := (div_lt_iff₀ (sq_pos_of_pos hl)).mp h
  apply (lt_div_iff₀ (pow_pos hs0 _)).mpr
  rw [mul_comm (residual 0 s)]
  simpa [mul_comm] using hh

theorem lower_residual_eventually :
    ∀ᶠ s : ℝ in atTop, (1/2)*(Real.log s)^2/s^4 < residual 2 s := by
  have h2 : Tendsto (normalizedResidual 2) atTop (𝓝 (1:ℝ)) := by
    convert normalized_limit 2 using 1
    norm_num
  have hconst : Tendsto (fun _ : ℝ => (1/2:ℝ)) atTop (𝓝 (1/2:ℝ)) := tendsto_const_nhds
  filter_upwards [hconst.eventually_lt h2 (by norm_num),eventually_gt_atTop (1:ℝ)] with s h hs
  have hs0 : 0<s := by linarith
  have hl : 0<Real.log s := Real.log_pos hs
  unfold normalizedResidual at h
  have hh := (lt_div_iff₀ (sq_pos_of_pos hl)).mp h
  apply (div_lt_iff₀ (pow_pos hs0 _)).mpr
  exact hh


theorem harmonic_residual_limit (C : ℝ) :
    Tendsto (fun t : ℝ => H1 C t+H2 t/2-2*(1/t+Real.log t/t^2)*H C t)
      atTop (𝓝 (-1-C)) := by
  have h1 : Tendsto (fun t : ℝ => t⁻¹) atTop (𝓝 0) := tendsto_inv_atTop_zero
  have h2 : Tendsto (fun t : ℝ => (Real.log t)^2/t) atTop (𝓝 0) := by
    simpa using Real.tendsto_pow_log_div_mul_add_atTop 1 0 2 one_ne_zero
  have h3 : Tendsto (fun t : ℝ => Real.log t/t) atTop (𝓝 0) := by
    simpa using Real.tendsto_pow_log_div_mul_add_atTop 1 0 1 one_ne_zero
  have h0 : Tendsto (fun _ : ℝ => -1-C) atTop (𝓝 (-1-C)) := tendsto_const_nhds
  have hh := ((h0.sub h1).add (h2.const_mul 4)).sub (h3.const_mul (2*C))
  have hf : Tendsto (fun t : ℝ => -1-C-t⁻¹+4*((Real.log t)^2/t)-2*C*(Real.log t/t))
      atTop (𝓝 (-1-C)) := by simpa using hh
  apply hf.congr'
  filter_upwards [eventually_gt_atTop (0:ℝ)] with t ht
  rw [harmonic_exact_residual C t (ne_of_gt ht)]
  ring

#print axioms harmonic_residual_limit
#print axioms normalized_limit
#print axioms upper_residual_eventually
#print axioms lower_residual_eventually
#print axioms V_deriv
#print axioms V1_deriv
#print axioms residual_formula
#print axioms normalized_formula
#print axioms H_deriv
#print axioms H1_deriv
#print axioms harmonic_exact_residual
end BRWBarrierFormal
