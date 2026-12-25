import FPTSharpUpperFinite

open MeasureTheory ProbabilityTheory Set Filter
open scoped ENNReal BigOperators Topology

namespace FPT

/-- Exponential sample-size excess beats the polynomial-logarithmic
grid overhead at an exponential depth. -/
theorem exponential_sample_error_tends_zero (N : ℕ→ℕ) (a δ c : ℝ)
    (ha : 0<a) (hδ : 0<δ) (hc : 0<c) (hc1 : c≤1)
    (hN : ∀ᶠ m : ℕ in atTop,Real.exp ((m:ℝ)*(a+δ))≤(N m:ℝ)) :
    Tendsto (fun m : ℕ=>let q:=c*Real.exp (-a*(m:ℝ))/(1+(m:ℝ))
      Real.exp ((m:ℝ)*Real.log (131*(m:ℝ)/q^2)-(N m:ℝ)*q/2)) atTop (𝓝 0) := by
  let A := Real.log 131-2*Real.log c
  let C := A+3+2*a
  have hA : 0≤A := by
    unfold A
    have h1 : 0≤Real.log (131:ℝ) := Real.log_nonneg (by norm_num)
    have h2 := Real.log_nonpos hc.le hc1
    linarith
  have hC : 0<C+1 := by unfold C; linarith
  have hGrowth : Tendsto (fun m : ℕ=>Real.exp (δ*(m:ℝ))/(δ*(m:ℝ))^3) atTop atTop :=
    (Real.tendsto_exp_div_pow_atTop 3).comp
      ((tendsto_const_mul_atTop_of_pos hδ).mpr tendsto_natCast_atTop_atTop)
  have hBig : ∀ᶠ m : ℕ in atTop, 4*(C+1)/(c*δ^3)≤Real.exp (δ*(m:ℝ))/(δ*(m:ℝ))^3 :=
    (tendsto_atTop.1 hGrowth) _
  have hbd : ∀ᶠ m : ℕ in atTop,
      (let q:=c*Real.exp (-a*(m:ℝ))/(1+(m:ℝ))
       Real.exp ((m:ℝ)*Real.log (131*(m:ℝ)/q^2)-(N m:ℝ)*q/2)) ≤ Real.exp (-(m:ℝ)) := by
    filter_upwards [hN,hBig,eventually_ge_atTop (1:ℕ)] with m hmN hmBig hm
    let M := (m:ℝ)
    have hM : 1≤M := by unfold M; exact_mod_cast hm
    have hM0 : 0<M := by linarith
    let q:=c*Real.exp (-a*M)/(1+M)
    have hq : 0<q := by positivity
    have hlogq : Real.log q=Real.log c-a*M-Real.log (1+M) := by
      unfold q
      rw [Real.log_div (by positivity) (by positivity),Real.log_mul hc.ne' (Real.exp_pos _).ne',Real.log_exp]
      ring
    have hlog : Real.log (131*M/q^2)≤C*M := by
      have h1 : Real.log M≤M := (Real.log_le_sub_one_of_pos hM0).trans (by linarith)
      have h2 : Real.log (1+M)≤M := by
        have h := Real.log_le_sub_one_of_pos (show 0<1+M by positivity)
        linarith
      rw [Real.log_div (by positivity) (by positivity),Real.log_mul (by norm_num) hM0.ne',
          Real.log_pow,hlogq]
      have hA' : A≤A*M := by nlinarith
      unfold A at hA'
      unfold C A
      push_cast
      linarith
    have hNq : (N m:ℝ)*q/2≥c*Real.exp (δ*M)/(2*(1+M)) := by
      have hprod := mul_le_mul_of_nonneg_right hmN (show 0≤q from hq.le)
      have he : Real.exp (M*(a+δ))*q/2=c*Real.exp (δ*M)/(2*(1+M)) := by
        unfold q
        rw [show Real.exp (M*(a+δ))*(c*Real.exp (-a*M)/(1+M))/2=
          c*(Real.exp (M*(a+δ))*Real.exp (-a*M))/(2*(1+M)) by
          field_simp [show 1+M≠0 by positivity] <;> ring,
          ←Real.exp_add]
        congr 2
        ring
      rw [←he]
      exact div_le_div_of_nonneg_right hprod (by norm_num)
    have hgrow : 4*(C+1)*M^3≤c*Real.exp (δ*M) := by
      have hh := (le_div_iff₀ (pow_pos (mul_pos hδ hM0) 3)).mp hmBig
      have hhc := mul_le_mul_of_nonneg_left hh hc.le
      have he : c*((4*(C+1)/(c*δ^3))*(δ*M)^3)=4*(C+1)*M^3 := by
        field_simp [hc.ne',hδ.ne']
        ring
      rwa [he] at hhc
    have hbig : (C+1)*M^2≤c*Real.exp (δ*M)/(2*(1+M)) := by
      apply (le_div_iff₀ (by positivity : 0<2*(1+M))).mpr
      have hnonneg : 0≤(C+1)*M^2 := by positivity
      have hle : 2*(1+M)≤4*M := by linarith
      have hh := mul_le_mul_of_nonneg_left hle hnonneg
      calc
        _≤(C+1)*M^2*(4*M) := hh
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

/-- First-order sharp upper threshold for actual independent normalized
exponential simplex points. This is the limit of the *joint* miss
probability under the normalized exponential target and sample laws.
The coordinate Lebesgue law identification is a separate theorem. -/
theorem normalized_exp_sharp_upper_limit (N : ℕ→ℕ) (ε : ℝ) (hε : 0<ε)
    (hN : ∀ᶠ m : ℕ in atTop,Real.exp ((m:ℝ)*(Real.eulerMascheroniConstant+2*ε))≤(N m:ℝ)) :
    Tendsto (fun m : ℕ=>
      ((normalizedExpMeasure m).prod (unitExpSample m (N m)))
      {w : (Fin m→ℝ)×(Fin (N m)→Fin m→ℝ) |
        w.1∉convexHull ℝ (Set.range (fun n=>simplexNormalize (w.2 n)))}) atTop (𝓝 0) := by
  let c := Real.exp (-1)/(1048576*(9:ℝ)^4)
  have hc : 0<c := by positivity
  have hc1 : c≤1 := by
    unfold c
    apply (div_le_one (by positivity)).mpr
    have h := Real.exp_le_one_iff.mpr (by norm_num : (-1:ℝ)≤0)
    exact h.trans (by norm_num)
  have ha : 0<Real.eulerMascheroniConstant+ε :=
    add_pos ((by norm_num : (0:ℝ)<1/2).trans Real.one_half_lt_eulerMascheroniConstant) hε
  have hN' : ∀ᶠ m : ℕ in atTop,Real.exp ((m:ℝ)*(Real.eulerMascheroniConstant+ε+ε))≤(N m:ℝ) := by
    filter_upwards [hN] with m hm
    simpa only [show Real.eulerMascheroniConstant+ε+ε=
      Real.eulerMascheroniConstant+2*ε by ring] using hm
  have he := exponential_sample_error_tends_zero N (Real.eulerMascheroniConstant+ε) ε c ha hε hc hc1 hN'
  let q : ℕ→ℝ := fun m=>Real.exp (-(m:ℝ)*(Real.eulerMascheroniConstant+ε))*Real.exp (-1)/
      (1048576*(9:ℝ)^4*(1+(m:ℝ)))
  have hq (m : ℕ) : q m=c*Real.exp (-(Real.eulerMascheroniConstant+ε)*(m:ℝ))/(1+(m:ℝ)) := by
    unfold q c
    rw [show -(m:ℝ)*(Real.eulerMascheroniConstant+ε)=-(Real.eulerMascheroniConstant+ε)*(m:ℝ) by ring]
    field_simp [show 1+(m:ℝ)≠0 by positivity]
    ring
  have he' : Tendsto (fun m : ℕ=>Real.exp ((m:ℝ)*Real.log (131*(m:ℝ)/(q m)^2)-(N m:ℝ)*(q m)/2)) atTop (𝓝 0) := by
    simpa only [hq] using he
  have ht : Tendsto (fun m : ℕ=>variance exponentialCost (expMeasure 1)/((m:ℝ)*ε^2)) atTop (𝓝 0) := by
    convert tendsto_const_div_atTop_nhds_zero_nat (variance exponentialCost (expMeasure 1)/ε^2) using 1
    funext m
    ring
  have hsum := (ENNReal.tendsto_ofReal ht).add (ENNReal.tendsto_ofReal he')
  simp only [ENNReal.ofReal_zero,zero_add] at hsum
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds hsum
    (Eventually.of_forall fun _=>zero_le _) ?_
  filter_upwards [hN,eventually_ge_atTop (1:ℕ)] with m hmN hm
  have hNm : 0<N m := by
    exact_mod_cast (Real.exp_pos _).trans_le hmN
  exact normalized_exp_sharp_upper_finite (by omega : 0<m) hNm ε hε

#print axioms FPT.normalized_exp_sharp_upper_limit
end FPT
