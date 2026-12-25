module

public import FPTGaussianHullTransferBase
public import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics

@[expose] public section

open MeasureTheory ProbabilityTheory Set Finset Filter
open scoped ENNReal BigOperators Topology

namespace FPT

/-- At a square-root-width window, a target barrier smaller by δ√m
than log N has vanishing explicit grid-capture error. This is still
an analytic bound, not a distributional CLT. -/
theorem sqrt_window_grid_error_tends_zero (N : ℕ→ℕ) (a t δ c : ℝ)
    (ha : 0<a) (hδ : 0<δ) (hc : 0<c) (hc1 : c≤1)
    (hN : ∀ᶠ m : ℕ in atTop,
      Real.exp (a*(m:ℝ)+t*Real.sqrt (m:ℝ))≤(N m:ℝ)) :
    Tendsto (fun m : ℕ=>let b:=a*(m:ℝ)+(t-δ)*Real.sqrt (m:ℝ)
      let q:=c*Real.exp (-b)/(1+(m:ℝ))
      Real.exp ((m:ℝ)*Real.log (131*(m:ℝ)/q^2)-(N m:ℝ)*q/2)) atTop (𝓝 0) := by
  let A := Real.log 131-2*Real.log c
  let C := A+3+2*(a+|t-δ|)
  have hA : 0≤A := by
    unfold A
    have h1 : 0≤Real.log (131:ℝ) := Real.log_nonneg (by norm_num)
    have h2 := Real.log_nonpos hc.le hc1
    linarith
  have hC : 0<C+1 := by unfold C; linarith [abs_nonneg (t-δ)]
  have hsqrt : Tendsto (fun m : ℕ=>Real.sqrt (m:ℝ)) atTop atTop :=
    by simpa only [Real.sqrt_eq_rpow] using
      (tendsto_rpow_atTop (by norm_num : 0<(1/2:ℝ))).comp tendsto_natCast_atTop_atTop
  have hsδ : Tendsto (fun m : ℕ=>δ*Real.sqrt (m:ℝ)) atTop atTop :=
    (tendsto_const_mul_atTop_of_pos hδ).mpr hsqrt
  have hGrowth : Tendsto (fun m : ℕ=>
    Real.exp (δ*Real.sqrt (m:ℝ))/(δ*Real.sqrt (m:ℝ))^6) atTop atTop :=
    (Real.tendsto_exp_div_pow_atTop 6).comp hsδ
  have hBig : ∀ᶠ m : ℕ in atTop,
    4*(C+1)/(c*δ^6)≤Real.exp (δ*Real.sqrt (m:ℝ))/(δ*Real.sqrt (m:ℝ))^6 :=
    (tendsto_atTop.1 hGrowth) _
  have hbd : ∀ᶠ m : ℕ in atTop,
      (let b:=a*(m:ℝ)+(t-δ)*Real.sqrt (m:ℝ)
       let q:=c*Real.exp (-b)/(1+(m:ℝ))
       Real.exp ((m:ℝ)*Real.log (131*(m:ℝ)/q^2)-(N m:ℝ)*q/2))≤Real.exp (-(m:ℝ)) := by
    filter_upwards [hN,hBig,eventually_ge_atTop (1:ℕ)] with m hmN hmBig hm
    let M := (m:ℝ)
    let S := Real.sqrt M
    have hM : 1≤M := by unfold M; exact_mod_cast hm
    have hM0 : 0<M := by linarith
    have hS0 : 0<S := Real.sqrt_pos.mpr hM0
    have hS2 : S^2=M := Real.sq_sqrt hM0.le
    have hSle : S≤M := by
      have hOne : 1≤S := by
        apply (sq_le_sq₀ (by norm_num : 0≤(1:ℝ)) hS0.le).mp
        simpa only [one_pow,hS2] using hM
      nlinarith [mul_nonneg hS0.le (sub_nonneg.mpr hOne)]
    let b:=a*M+(t-δ)*S
    let q:=c*Real.exp (-b)/(1+M)
    have hq : 0<q := by positivity
    have hlogq : Real.log q=Real.log c-b-Real.log (1+M) := by
      unfold q
      rw [Real.log_div (by positivity) (by positivity),Real.log_mul hc.ne' (Real.exp_pos _).ne',Real.log_exp]
      ring
    have hB : b≤(a+|t-δ|)*M := by
      have h₁ := mul_le_mul_of_nonneg_right (le_abs_self (t-δ)) hS0.le
      have h₂ := mul_le_mul_of_nonneg_left hSle (abs_nonneg (t-δ))
      unfold b
      nlinarith
    have hlog : Real.log (131*M/q^2)≤C*M := by
      have h1 : Real.log M≤M := (Real.log_le_sub_one_of_pos hM0).trans (by linarith)
      have h2 : Real.log (1+M)≤M := by
        have h := Real.log_le_sub_one_of_pos (show 0<1+M by positivity)
        linarith
      rw [Real.log_div (by positivity) (by positivity),Real.log_mul (by norm_num) hM0.ne',
          Real.log_pow,hlogq]
      have hA' : A≤A*M := by nlinarith
      change Real.log 131+Real.log M-2*(Real.log c-b-Real.log (1+M))≤C*M
      calc
        _≤A*M+M+2*((a+|t-δ|)*M)+2*M := by
          unfold A at hA' ⊢
          linarith
        _=_ := by unfold C; ring
    have hNq : (N m:ℝ)*q/2≥c*Real.exp (δ*S)/(2*(1+M)) := by
      have hprod := mul_le_mul_of_nonneg_right hmN hq.le
      have he : Real.exp (a*M+t*S)*q/2=c*Real.exp (δ*S)/(2*(1+M)) := by
        unfold q b
        rw [show Real.exp (a*M+t*S)*(c*Real.exp (-(a*M+(t-δ)*S))/(1+M))/2=
          c*(Real.exp (a*M+t*S)*Real.exp (-(a*M+(t-δ)*S)))/(2*(1+M)) by
          field_simp [show 1+M≠0 by positivity] <;> ring,
          ←Real.exp_add]
        congr 2
        ring
      rw [←he]
      exact div_le_div_of_nonneg_right hprod (by norm_num)
    have hgrow : 4*(C+1)*M^3≤c*Real.exp (δ*S) := by
      have hh := (le_div_iff₀ (pow_pos (mul_pos hδ hS0) 6)).mp hmBig
      have hhc := mul_le_mul_of_nonneg_left hh hc.le
      have he : c*((4*(C+1)/(c*δ^6))*(δ*S)^6)=4*(C+1)*M^3 := by
        rw [mul_pow,show S^6=(S^2)^3 by ring,hS2]
        field_simp [hc.ne',hδ.ne']
      rwa [he] at hhc
    have hbig : (C+1)*M^2≤c*Real.exp (δ*S)/(2*(1+M)) := by
      apply (le_div_iff₀ (by positivity : 0<2*(1+M))).mpr
      have hnonneg : 0≤(C+1)*M^2 := by positivity
      have hle : 2*(1+M)≤4*M := by linarith
      calc
        _≤(C+1)*M^2*(4*M) := mul_le_mul_of_nonneg_left hle hnonneg
        _=4*(C+1)*M^3 := by ring
        _≤_ := hgrow
    change Real.exp (M*Real.log (131*M/q^2)-(N m:ℝ)*q/2)≤_
    apply Real.exp_le_exp.mpr
    have hlog' := mul_le_mul_of_nonneg_left hlog hM0.le
    have hMm : M≤M^2 := by nlinarith
    nlinarith
  have hzero : Tendsto (fun m : ℕ=>Real.exp (-(m:ℝ))) atTop (𝓝 0) :=
    Real.tendsto_exp_neg_atTop_nhds_zero.comp tendsto_natCast_atTop_atTop
  exact tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds hzero
    (Eventually.of_forall fun _=>Real.exp_nonneg _) hbd

/-- At the opposite side of the window a target barrier exceeding log N by
δ√m has vanishing N-times-depth upper bound. -/
theorem sqrt_window_high_barrier_error_tends_zero (N : ℕ→ℕ) (a t δ : ℝ)
    (hδ : 0<δ)
    (hN : ∀ᶠ m : ℕ in atTop,
      (N m:ℝ)≤Real.exp (a*(m:ℝ)+t*Real.sqrt (m:ℝ))) :
    Tendsto (fun m : ℕ=>(N m:ℝ)*Real.exp (-(a*(m:ℝ)+(t+δ)*Real.sqrt (m:ℝ))))
      atTop (𝓝 0) := by
  have hsqrt : Tendsto (fun m : ℕ=>Real.sqrt (m:ℝ)) atTop atTop :=
    by simpa only [Real.sqrt_eq_rpow] using
      (tendsto_rpow_atTop (by norm_num : 0<(1/2:ℝ))).comp tendsto_natCast_atTop_atTop
  have hsδ : Tendsto (fun m : ℕ=>δ*Real.sqrt (m:ℝ)) atTop atTop :=
    (tendsto_const_mul_atTop_of_pos hδ).mpr hsqrt
  have hzero : Tendsto (fun m : ℕ=>Real.exp (-(δ*Real.sqrt (m:ℝ)))) atTop (𝓝 0) :=
    Real.tendsto_exp_neg_atTop_nhds_zero.comp hsδ
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds hzero
    (Eventually.of_forall fun m=>by positivity) ?_
  filter_upwards [hN] with m hmN
  calc
    _≤Real.exp (a*(m:ℝ)+t*Real.sqrt (m:ℝ))*
      Real.exp (-(a*(m:ℝ)+(t+δ)*Real.sqrt (m:ℝ))) :=
      mul_le_mul_of_nonneg_right hmN (Real.exp_nonneg _)
    _=_ := by rw [←Real.exp_add]; congr 1; ring

#print axioms sqrt_window_grid_error_tends_zero
#print axioms sqrt_window_high_barrier_error_tends_zero
end FPT
