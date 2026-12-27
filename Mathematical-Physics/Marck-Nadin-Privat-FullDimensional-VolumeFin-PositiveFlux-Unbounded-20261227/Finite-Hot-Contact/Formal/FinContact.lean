import Mathlib.MeasureTheory.Integral.IntervalIntegral.AbsolutelyContinuousFun
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic
noncomputable section
open MeasureTheory Set intervalIntegral
open scoped Interval
set_option linter.unnecessarySeqFocus false
set_option linter.unusedVariables false
namespace FinContact
def ric (β L z : ℝ) : ℝ := β*(Real.sinh (β*(L-z))/Real.cosh (β*(L-z)))
def profile (β L t z : ℝ) : ℝ := t*Real.cosh (β*(L-z))/Real.cosh (β*L)
theorem ric_derivative (β L z : ℝ) :
    HasDerivAt (ric β L) (ric β L z ^2-β^2) z := by
  have hi : HasDerivAt (fun z:ℝ=>β*(L-z)) (-β) z := by
    convert ((hasDerivAt_const z L).sub (hasDerivAt_id z)).const_mul β using 1 <;> ring
  have h := (hi.sinh.div hi.cosh (Real.cosh_pos _).ne').const_mul β
  convert h using 1
  unfold ric
  have hh := Real.cosh_sq_sub_sinh_sq (β*(L-z))
  field_simp [(Real.cosh_pos (β*(L-z))).ne']
  nlinarith [congrArg (fun x:ℝ=>β^2*x) hh]
theorem ric_contDiff (β L : ℝ) : ContDiff ℝ 1 (ric β L) := by
  unfold ric
  apply contDiff_const.mul
  apply ContDiff.div
  · fun_prop
  · fun_prop
  · intro z; exact (Real.cosh_pos _).ne'
theorem ric_tip (β L : ℝ) : ric β L L=0 := by simp [ric]
theorem ric_base (β L : ℝ) : ric β L 0=β*Real.tanh (β*L) := by simp [ric,Real.tanh_eq_sinh_div_cosh]

theorem profile_derivative (β L t z : ℝ) :
    HasDerivAt (profile β L t) (-ric β L z*profile β L t z) z := by
  have hi : HasDerivAt (fun z:ℝ=>β*(L-z)) (-β) z := by
    convert ((hasDerivAt_const z L).sub (hasDerivAt_id z)).const_mul β using 1 <;> ring
  have h := (hi.cosh.const_mul t).div_const (Real.cosh (β*L))
  convert h using 1
  unfold profile ric
  field_simp [(Real.cosh_pos (β*(L-z))).ne',(Real.cosh_pos (β*L)).ne']

theorem profile_contDiff (β L t : ℝ) : ContDiff ℝ 1 (profile β L t) := by
  unfold profile
  apply ContDiff.div
  · fun_prop
  · fun_prop
  · intro z; exact (Real.cosh_pos _).ne'

theorem profile_base (β L t : ℝ) : profile β L t 0=t := by
  unfold profile
  rw [sub_zero,mul_div_cancel_right₀ _ (Real.cosh_pos _).ne']

/-- Riccati factorization of the actual AC one-dimensional energy. The
cooled-column coefficient is exact, with no endpoint constraint at L. -/
theorem cooled_energy_identity (m : ℝ → ℝ) (β L : ℝ) (hL : 0≤L)
    (hm : AbsolutelyContinuousOnInterval m 0 L)
    (hd : IntervalIntegrable (fun z=>deriv m z^2) volume 0 L) :
    (∫ z in 0..L,deriv m z^2)+β^2*(∫ z in 0..L,m z^2) =
      ric β L 0*(m 0)^2+(∫ z in 0..L,(deriv m z+ric β L z*m z)^2) := by
  let f := fun z=>ric β L z*(m z)^2
  have hf : AbsolutelyContinuousOnInterval f 0 L := by
    have hg := (ric_contDiff β L).contDiffOn.absolutelyContinuousOnInterval (a:=0) (b:=L)
    simpa [f,pow_two] using hg.fun_mul (hm.fun_mul hm)
  have hm2 : IntervalIntegrable (fun z=>m z^2) volume 0 L :=
    (hm.continuousOn.pow 2).intervalIntegrable
  have he :
      (∫ z in 0..L,(deriv m z+ric β L z*m z)^2)=
      ∫ z in 0..L,(deriv m z^2+β^2*m z^2)+deriv f z := by
    apply intervalIntegral.integral_congr_ae
    filter_upwards [hm.ae_differentiableAt] with z hz hz'
    have hz'' : z∈uIcc 0 L := uIoc_subset_uIcc hz'
    have hp := (ric_derivative β L z).mul ((hz hz'').hasDerivAt.pow 2)
    have hf' : deriv f z = (ric β L z^2-β^2)*m z^2+ric β L z*(2*m z*deriv m z) := by
      convert hp.deriv using 1 <;> simp [Pi.pow_apply]
    rw [hf']
    ring
  rw [intervalIntegral.integral_add (hd.add (hm2.const_mul (β^2))) hf.intervalIntegrable_deriv,
      intervalIntegral.integral_add hd (hm2.const_mul (β^2)),intervalIntegral.integral_const_mul,
      hf.integral_deriv_eq_sub] at he
  have htip : f L=0 := by simp [f,ric_tip]
  have hbase : f 0=ric β L 0*(m 0)^2 := rfl
  rw [htip,hbase] at he
  linarith

theorem cooled_energy_lower (m : ℝ → ℝ) (β L k : ℝ) (hL : 0≤L) (hk : 0≤k)
    (hm : AbsolutelyContinuousOnInterval m 0 L)
    (hd : IntervalIntegrable (fun z=>deriv m z^2) volume 0 L) :
    k*ric β L 0*(m 0)^2 ≤
      k*(∫ z in 0..L,deriv m z^2)+(k*β^2)*(∫ z in 0..L,m z^2) := by
  have he := cooled_energy_identity m β L hL hm hd
  have hnon : 0≤∫ z in 0..L,(deriv m z+ric β L z*m z)^2 :=
    intervalIntegral.integral_nonneg_of_forall hL (fun z=>sq_nonneg _)
  have hh := mul_le_mul_of_nonneg_left (show ric β L 0*(m 0)^2≤(∫ z in 0..L,deriv m z^2)+β^2*(∫ z in 0..L,m z^2) by linarith) hk
  nlinarith

/-- The cosh profile attains the sharp energy of the AC lower bound. -/
theorem cooled_profile_exact (β L k t : ℝ) (hL : 0≤L) :
    k*(∫ z in 0..L,deriv (profile β L t) z^2)+(k*β^2)*(∫ z in 0..L,profile β L t z^2)
      =k*ric β L 0*t^2 := by
  have hm := (profile_contDiff β L t).contDiffOn.absolutelyContinuousOnInterval (a:=0) (b:=L)
  have hd0 : Continuous (fun z=>deriv (profile β L t) z) := by
    have he : (fun z=>deriv (profile β L t) z)=(fun z=>-ric β L z*profile β L t z) := by
      funext z
      exact (profile_derivative β L t z).deriv
    rw [he]
    exact (ric_contDiff β L).continuous.neg.mul (profile_contDiff β L t).continuous
  have hd : IntervalIntegrable (fun z=>deriv (profile β L t) z^2) volume 0 L :=
    (hd0.pow 2).continuousOn.intervalIntegrable
  have he := cooled_energy_identity (profile β L t) β L hL hm hd
  have hzero : (∫ z in 0..L,(deriv (profile β L t) z+ric β L z*profile β L t z)^2)=0 := by
    have hh : (fun z=>(deriv (profile β L t) z+ric β L z*profile β L t z)^2)=(fun _=>0) := by
      funext z
      rw [(profile_derivative β L t z).deriv]
      ring
    rw [hh,intervalIntegral.integral_zero]
  rw [profile_base,hzero,add_zero] at he
  nlinarith [congrArg (k*·) he]


def series (a b : ℝ) : ℝ := a*b/(a+b)
theorem series_positive {a b : ℝ} (ha : 0<a) (hb : 0<b) : 0<series a b := by
  unfold series; positivity
theorem series_comm (a b : ℝ) : series a b=series b a := by unfold series; rw [mul_comm,add_comm]
theorem series_reciprocal {a b : ℝ} (ha : 0<a) (hb : 0<b) :
    series a b=(1/a+1/b)⁻¹ := by
  unfold series
  field_simp [ha.ne',hb.ne',(add_pos ha hb).ne']
  ring
theorem series_square {a b : ℝ} (ha : 0<a) (hb : 0<b) (s t : ℝ) :
    a*(t-s)^2+b*t^2=series a b*s^2+(a+b)*(t-a*s/(a+b))^2 := by
  unfold series
  field_simp [(add_pos ha hb).ne']
  ring
theorem series_minimum {a b : ℝ} (ha : 0<a) (hb : 0<b) (s : ℝ) :
    (∀ t : ℝ,series a b*s^2≤a*(t-s)^2+b*t^2) ∧
    a*(a*s/(a+b)-s)^2+b*(a*s/(a+b))^2=series a b*s^2 := by
  constructor
  · intro t
    rw [series_square ha hb]
    exact le_add_of_nonneg_right (mul_nonneg (add_pos ha hb).le (sq_nonneg _))
  · rw [series_square ha hb]
    ring
theorem hot_contact_minimum {K g : ℝ} (hK : 0<K) (hg : 0<g) :
    (∀ s : ℝ,series g K≤K*s^2+g*(s-1)^2) ∧
    K*(g/(g+K))^2+g*(g/(g+K)-1)^2=series g K := by
  obtain ⟨h1,h2⟩ := series_minimum hg hK 1
  constructor
  · intro s
    have h:=h1 s
    simp only [one_pow,mul_one] at h
    linarith
  · simp only [mul_one,one_pow] at h2
    linarith

/-- Integral Cauchy–Schwarz against constants. Same exact proof as the
earlier FinColumn module, carried here to form a self-contained package. -/
theorem integral_square_bound (f : ℝ → ℝ) (a b : ℝ) (hab : a<b)
    (hf : IntervalIntegrable f volume a b)
    (hf2 : IntervalIntegrable (fun z=>f z^2) volume a b) :
    (∫ z in a..b,f z)^2 ≤ (b-a)*(∫ z in a..b,f z^2) := by
  let I := ∫ z in a..b,f z
  let c := I/(b-a)
  have hpos : 0<b-a := sub_pos.mpr hab
  have h0 : 0≤∫ z in a..b,(f z-c)^2 :=
    integral_nonneg_of_forall hab.le (fun z=>sq_nonneg _)
  have he : (fun z=>(f z-c)^2)=(fun z=>(f z^2-2*c*f z)+c^2) := by
    funext z; ring
  rw [he,integral_add (hf2.sub (hf.const_mul (2*c))) intervalIntegrable_const,
    integral_sub hf2 (hf.const_mul (2*c)),intervalIntegral.integral_const_mul,intervalIntegral.integral_const] at h0
  simp only [smul_eq_mul] at h0
  change 0≤(∫ z in a..b,f z^2)-2*c*I+(b-a)*c^2 at h0
  have hc : c*(b-a)=I := by
    dsimp [c]; field_simp
  nlinarith [mul_nonneg hpos.le h0,congrArg (fun x:ℝ=>x*c*(b-a)) hc,congrArg (fun x:ℝ=>x*I) hc]

theorem base_interval_lower (m : ℝ → ℝ) (δ k : ℝ) (hδ : 0<δ) (hk : 0<k)
    (hm : AbsolutelyContinuousOnInterval m 0 δ)
    (hd : IntervalIntegrable (fun z=>deriv m z^2) volume 0 δ) :
    (k/δ)*(m δ-m 0)^2≤k*(∫ z in 0..δ,deriv m z^2) := by
  have h := integral_square_bound (deriv m) 0 δ hδ hm.intervalIntegrable_deriv hd
  rw [hm.integral_deriv_eq_sub,sub_zero] at h
  have hh := mul_le_mul_of_nonneg_left h (show 0≤k/δ by positivity)
  have he : (k/δ)*(δ*(∫ z in 0..δ,deriv m z^2))=k*(∫ z in 0..δ,deriv m z^2) := by
    field_simp
  exact he ▸ hh

/-- Exact base plus cooled interval bound with scalar contact
minimized, for arbitrary absolutely continuous temperatures on both
intervals with matching contact value. -/
theorem actual_column_contact_lower (m v : ℝ → ℝ) (δ L β k g : ℝ)
    (hδ : 0<δ) (hL : 0<L) (hβ : 0<β) (hk : 0<k) (hg : 0<g)
    (hm : AbsolutelyContinuousOnInterval m 0 δ)
    (hdm : IntervalIntegrable (fun z=>deriv m z^2) volume 0 δ)
    (hv : AbsolutelyContinuousOnInterval v 0 L)
    (hdv : IntervalIntegrable (fun z=>deriv v z^2) volume 0 L)
    (hmatch : m δ=v 0) :
    series g (series (k/δ) (k*ric β L 0)) ≤
      k*(∫ z in 0..δ,deriv m z^2)+
      k*(∫ z in 0..L,deriv v z^2)+(k*β^2)*(∫ z in 0..L,v z^2)+g*(m 0-1)^2 := by
  have hr : 0<ric β L 0 := by
    unfold ric
    rw [sub_zero]
    exact mul_pos hβ (div_pos (Real.sinh_pos_iff.mpr (mul_pos hβ hL)) (Real.cosh_pos _))
  have ha : 0<k/δ := by positivity
  have hb : 0<k*ric β L 0 := mul_pos hk hr
  have hs : 0<series (k/δ) (k*ric β L 0) := series_positive ha hb
  have h1 := base_interval_lower m δ k hδ hk hm hdm
  have h2 := cooled_energy_lower v β L k hL.le hk.le hv hdv
  have h3 := (series_minimum ha hb (m 0)).1 (m δ)
  have h4 := (hot_contact_minimum hs hg).1 (m 0)
  rw [hmatch] at h3 h1
  nlinarith

/-- Thermal series conductance is increasing in either positive
conductance and has elasticity between zero and one. -/
theorem series_mono_right {g K K' : ℝ} (hg : 0<g) (hK : 0<K) (hK' : 0<K') (hle : K≤K') :
    series g K≤series g K' := by
  unfold series
  apply (div_le_div_iff₀ (add_pos hg hK) (add_pos hg hK')).2
  nlinarith [mul_nonneg (sq_nonneg g) (sub_nonneg.mpr hle)]

theorem series_ratio_bounds {g K K' : ℝ} (hg : 0<g) (hK : 0<K) (hK' : 0<K') :
    min 1 (K'/K)≤series g K'/series g K ∧ series g K'/series g K≤max 1 (K'/K) := by
  have hS := series_positive hg hK
  have he : series g K'/series g K=(K'/K)*(g+K)/(g+K') := by
    unfold series
    field_simp [hg.ne',hK.ne',(add_pos hg hK).ne',(add_pos hg hK').ne']
  rw [he]
  by_cases h : K'≤K
  · have h1 : K'/K≤1 := (div_le_iff₀ hK).2 (by linarith)
    rw [min_eq_right h1,max_eq_left h1]
    constructor
    · apply (le_div_iff₀ (add_pos hg hK')).2
      have hh := mul_nonneg (show 0≤K'/K by positivity) (show 0≤K-K' by linarith)
      linarith
    · apply (div_le_iff₀ (add_pos hg hK')).2
      have hh : K'/K*K=K' := by field_simp
      have hh' := mul_le_mul_of_nonneg_right h1 hg.le
      nlinarith
  · have h' : K≤K' := le_of_not_ge h
    have h1 : 1≤K'/K := (le_div_iff₀ hK).2 (by linarith)
    rw [min_eq_left h1,max_eq_right h1]
    constructor
    · apply (le_div_iff₀ (add_pos hg hK')).2
      have hh : K'/K*K=K' := by field_simp
      have hh' := mul_le_mul_of_nonneg_right h1 hg.le
      nlinarith
    · apply (div_le_iff₀ (add_pos hg hK')).2
      have hh := mul_nonneg (show 0≤K'/K by positivity) (show 0≤K'-K by linarith)
      linarith

theorem uniform_crossover_sandwich {g K Kl Ku A q e a : ℝ}
    (hg : 0<g) (hK : 0<K) (hl : 0<Kl) (hu : 0<Ku)
    (he : 0≤e) (he1 : e≤1/2) (ha : 0≤a) (hA : 0≤A) (hA1 : A≤1) (hAl : 1-a≤A)
    (hKl : 1-e≤Kl/K) (hKu : Ku/K≤1+e)
    (hql : A*series g Kl≤q) (hqu : q≤series g Ku) :
    |q/series g K-1|≤a+e := by
  have hS := series_positive hg hK
  have hrl := (series_ratio_bounds hg hK hl).1
  have hru := (series_ratio_bounds hg hK hu).2
  have h1 : 1-e≤series g Kl/series g K := (le_min (by linarith) hKl).trans hrl
  have h2 : series g Ku/series g K≤1+e := hru.trans (max_le (by linarith) hKu)
  have hmul1 := mul_le_mul_of_nonneg_left h1 hA
  have hmul2 := mul_le_mul_of_nonneg_right hAl (show 0≤1-e by linarith)
  have hqa := div_le_div_of_nonneg_right hql hS.le
  have hqb := div_le_div_of_nonneg_right hqu hS.le
  rw [mul_div_assoc] at hqa
  apply abs_le.mpr
  constructor
  · nlinarith [mul_nonneg ha he]
  · linarith

theorem deficit_exact {g K : ℝ} (hg : 0<g) (hK : 0<K) :
    g-series g K=g^2/(g+K) := by unfold series; field_simp [(add_pos hg hK).ne']; ring

theorem series_lt_contact {g K : ℝ} (hg : 0<g) (hK : 0<K) : series g K<g := by
  have h := deficit_exact hg hK
  have h' : 0<g^2/(g+K) := by positivity
  linarith

/-- Quantitative fixed-g second-order error from an absolute conductance
error. This is stronger than a relative series-conductance approximation. -/
theorem reciprocal_deficit_bound {g K K' C : ℝ} (hg : 0<g) (hK : 0<K)
    (hK' : 0<K') (hC : 0≤C) (hKC : 2*C≤K) (hh : |K'-K|≤C) :
    |g^2/(g+K')-g^2/K|≤2*g^2*(g+C)/K^2 := by
  have hden : 0<g+K' := add_pos hg hK'
  have hdiff : |K-g-K'|≤g+C := by
    have he : K-g-K'=-(K'-K)-g := by ring
    rw [he]
    calc
      _≤|-(K'-K)|+|g| := abs_sub _ _
      _≤_ := by rw [abs_neg,abs_of_pos hg]; linarith
  have he : g^2/(g+K')-g^2/K=g^2*(K-g-K')/(K*(g+K')) := by
    field_simp [hK.ne',hden.ne']
    ring
  rw [he,abs_div,abs_mul,abs_of_nonneg (sq_nonneg g),abs_of_pos (mul_pos hK hden)]
  have hlower : K/2≤g+K' := by linarith [(abs_le.mp hh).1]
  have h1 : g^2*|K-g-K'|≤g^2*(g+C) := mul_le_mul_of_nonneg_left hdiff (sq_nonneg g)
  have h2 : K^2≤2*(K*(g+K')) := by nlinarith [mul_le_mul_of_nonneg_left hlower hK.le]
  apply (div_le_div_iff₀ (mul_pos hK hden) (sq_pos_of_pos hK)).2
  have h3 := mul_le_mul_of_nonneg_right h1 (sq_nonneg K)
  have h4 := mul_le_mul_of_nonneg_left h2 (show 0≤g^2*(g+C) by positivity)
  nlinarith

theorem fixed_contact_deficit_sandwich {g K Kl Ku C A a q : ℝ}
    (hg : 0<g) (hK : 0<K) (hl : 0<Kl) (hu : 0<Ku)
    (hC : 0≤C) (hKC : 2*C≤K)
    (hKl : |Kl-K|≤C) (hKu : |Ku-K|≤C)
    (hA : 0≤A) (hA1 : A≤1) (ha : 1-A≤a)
    (hql : A*series g Kl≤q) (hqu : q≤series g Ku) :
    |g-q-g^2/K|≤2*g^2*(g+C)/K^2+a*g := by
  have hlu := reciprocal_deficit_bound hg hK hu hC hKC hKu
  have hll := reciprocal_deficit_bound hg hK hl hC hKC hKl
  have hdefu := deficit_exact hg hu
  have hdefl := deficit_exact hg hl
  have hs := (series_lt_contact hg hl).le
  have hA' : 0≤1-A := by linarith
  have hS := mul_le_mul_of_nonneg_left hs hA'
  have hA'' := mul_le_mul_of_nonneg_right ha hg.le
  have ha' : 0≤a := le_trans hA' ha
  apply abs_le.mpr
  constructor
  · linarith [(abs_le.mp hlu).1,mul_nonneg ha' hg.le]
  · nlinarith [(abs_le.mp hll).2]


theorem tanh_derivative (x : ℝ) : HasDerivAt Real.tanh (1/(Real.cosh x)^2) x := by
  have h := (Real.hasDerivAt_sinh x).div (Real.hasDerivAt_cosh x) (Real.cosh_pos x).ne'
  convert h using 1
  · funext y; exact Real.tanh_eq_sinh_div_cosh y
  · have hh := Real.cosh_sq_sub_sinh_sq x
    field_simp [(Real.cosh_pos x).ne']
    linarith
theorem tanh_abs_lipschitz (x y : ℝ) : |Real.tanh y-Real.tanh x|≤|y-x| := by
  have h : ‖Real.tanh y-Real.tanh x‖≤(1:ℝ)*‖y-x‖ := by
    apply Convex.norm_image_sub_le_of_norm_deriv_le (s:=univ)
    · intro z hz
      exact (tanh_derivative z).differentiableAt
    · intro z hz
      rw [(tanh_derivative z).deriv,Real.norm_eq_abs,abs_of_nonneg (by positivity)]
      apply (div_le_iff₀ (by positivity : 0<Real.cosh z^2)).2
      nlinarith [Real.one_le_cosh z]
    · exact convex_univ
    · trivial
    · trivial
  simpa [Real.norm_eq_abs] using h

theorem tanh_positive {x : ℝ} (hx : 0<x) : 0<Real.tanh x := by
  rw [Real.tanh_eq_sinh_div_cosh]
  exact div_pos (Real.sinh_pos_iff.mpr hx) (Real.cosh_pos _)
def κ (k β : ℝ) : ℝ := k*β*Real.tanh β
def targetK (k β η : ℝ) : ℝ := κ k β/η
def cooledK (k β η : ℝ) : ℝ :=
  k*β*Real.sqrt (1-η)*Real.tanh (β*Real.sqrt (1-η))/η
def lowerK (k β η : ℝ) : ℝ := series (k/η^2) (cooledK k β η)
def errorC (k β : ℝ) : ℝ := k*β*(β+1)+k*β^2

theorem cooledK_positive {k β η : ℝ} (hk : 0<k) (hβ : 0<β) (hη : 0<η) (hη1 : η<1) :
    0<cooledK k β η := by
  unfold cooledK
  have hs : 0<Real.sqrt (1-η) := Real.sqrt_pos.2 (by linarith)
  have hm : 0<Real.tanh (β*Real.sqrt (1-η)) := tanh_positive (mul_pos hβ hs)
  positivity

theorem sqrt_one_sub_bounds {η : ℝ} (hη : 0≤η) (hη1 : η≤1) :
    0≤Real.sqrt (1-η) ∧ Real.sqrt (1-η)≤1 ∧ 1-Real.sqrt (1-η)≤η := by
  have h0 := Real.sqrt_nonneg (1-η)
  have he := Real.sq_sqrt (show 0≤1-η by linarith)
  have h1 : Real.sqrt (1-η)≤1 := by nlinarith
  refine ⟨h0,h1,?_⟩
  nlinarith [mul_nonneg h0 (sub_nonneg.mpr h1)]

/-- Uniform absolute cooled conductance error for eta=sqrt(r). -/
theorem cooledK_error {k β η : ℝ} (hk : 0<k) (hβ : 0<β) (hη : 0<η) (hη1 : η<1) :
    |cooledK k β η-targetK k β η|≤k*β*(β+1) := by
  let s:=Real.sqrt (1-η)
  obtain ⟨hs0,hs1,hs2⟩ := sqrt_one_sub_bounds hη.le hη1.le
  change 0≤s at hs0
  change s≤1 at hs1
  change 1-s≤η at hs2
  have hβs : β*s≤β := by nlinarith
  have hh := tanh_abs_lipschitz β (β*s)
  rw [abs_of_nonpos (sub_nonpos.mpr hβs)] at hh
  have hh' : |Real.tanh (β*s)-Real.tanh β|≤β*η := by
    linarith [mul_le_mul_of_nonneg_left hs2 hβ.le]
  have he : s*Real.tanh (β*s)-Real.tanh β=
      s*(Real.tanh (β*s)-Real.tanh β)+(s-1)*Real.tanh β := by ring
  have hTan : |Real.tanh β|≤1 := (Real.abs_tanh_lt_one β).le
  have habs : |s*Real.tanh (β*s)-Real.tanh β|≤(β+1)*η := by
    rw [he]
    calc
      _ ≤ |s*(Real.tanh (β*s)-Real.tanh β)|+|(s-1)*Real.tanh β| := abs_add_le _ _
      _ = s*|Real.tanh (β*s)-Real.tanh β|+(1-s)*|Real.tanh β| := by
        rw [abs_mul,abs_mul,abs_of_nonneg hs0,abs_of_nonpos (sub_nonpos.mpr hs1)]
        ring
      _ ≤ s*(β*η)+(1-s)*1 := add_le_add (mul_le_mul_of_nonneg_left hh' hs0) (mul_le_mul_of_nonneg_left hTan (sub_nonneg.mpr hs1))
      _ ≤ _ := by nlinarith [mul_le_mul_of_nonneg_right hs1 (mul_nonneg hβ.le hη.le)]
  have he' : cooledK k β η-targetK k β η=(k*β)*(s*Real.tanh (β*s)-Real.tanh β)/η := by
    unfold cooledK targetK κ
    dsimp [s]
    ring
  rw [he',abs_div,abs_mul,abs_of_pos (mul_pos hk hβ),abs_of_pos hη]
  apply (div_le_iff₀ hη).2
  nlinarith [mul_le_mul_of_nonneg_left habs (show 0≤k*β by positivity)]

theorem cooledK_bound {k β η : ℝ} (hk : 0<k) (hβ : 0<β) (hη : 0<η) (hη1 : η<1) :
    cooledK k β η≤k*β/η := by
  unfold cooledK
  apply (div_le_div_iff_of_pos_right hη).2
  obtain ⟨hs0,hs1,_⟩ := sqrt_one_sub_bounds hη.le hη1.le
  have hs := Real.tanh_lt_one (β*Real.sqrt (1-η))
  have h := mul_le_mul_of_nonneg_left hs.le (show 0≤k*β*Real.sqrt (1-η) by positivity)
  have hh := mul_le_mul_of_nonneg_left hs1 (show 0≤k*β by positivity)
  nlinarith

theorem lowerK_error {k β η : ℝ} (hk : 0<k) (hβ : 0<β) (hη : 0<η) (hη1 : η<1) :
    |lowerK k β η-targetK k β η|≤errorC k β := by
  have hc := cooledK_positive hk hβ hη hη1
  have ha : 0<k/η^2 := by positivity
  have hcut := cooledK_bound hk hβ hη hη1
  have h : cooledK k β η-lowerK k β η=(cooledK k β η)^2/(k/η^2+cooledK k β η) := by
    unfold lowerK
    rw [series_comm]
    simpa [add_comm] using deficit_exact hc ha
  have h0 : 0≤cooledK k β η-lowerK k β η := by rw [h]; positivity
  have hs : cooledK k β η-lowerK k β η≤k*β^2 := by
    rw [h]
    apply (div_le_iff₀ (add_pos ha hc)).2
    have h1 : cooledK k β η ^2≤(k*β/η)^2 := by nlinarith
    have he : (k*β/η)^2=(k*β^2)*(k/η^2) := by ring
    rw [he] at h1
    nlinarith [mul_nonneg (show 0≤k*β^2 by positivity) hc.le]
  have hh := cooledK_error hk hβ hη hη1
  unfold errorC
  calc
    _=|(lowerK k β η-cooledK k β η)+(cooledK k β η-targetK k β η)| := by ring_nf
    _≤|lowerK k β η-cooledK k β η|+|cooledK k β η-targetK k β η| := abs_add_le _ _
    _≤_ := by rw [abs_of_nonpos (by linarith)]; linarith

/-- Source cooled coefficient: for eta=sqrt(r), the parameter is
beta*sqrt(1-eta)/eta, and L=eta. -/
theorem actual_cooled_coefficient {k β η : ℝ} (hη : 0<η) :
    k*ric (β*Real.sqrt (1-η)/η) η 0=cooledK k β η := by
  rw [ric_base]
  unfold cooledK
  have he : β*Real.sqrt (1-η)/η*η=β*Real.sqrt (1-η) := by field_simp
  rw [he]
  ring

theorem κ_positive {k β : ℝ} (hk : 0<k) (hβ : 0<β) : 0<κ k β :=
  mul_pos (mul_pos hk hβ) (tanh_positive hβ)

/-- Actual source crossover sandwich with explicit eta=sqrt(r) bounds.
The spatial PDE is represented only by its two proved comparison
inequalities, which remain an explicit premise here. -/
theorem quantitative_crossover {k β η g C upper A q a : ℝ}
    (hk : 0<k) (hβ : 0<β) (hη : 0<η) (hη1 : η<1) (hg : 0<g)
    (hC : errorC k β≤C) (hupper : 0≤upper) (hCu : upper≤C)
    (hsmall : 2*C≤targetK k β η)
    (ha : 0≤a) (hA : 0≤A) (hA1 : A≤1) (hAa : 1-A≤a*η^2)
    (hql : A*series g (lowerK k β η)≤q)
    (hqu : q≤series g (targetK k β η+upper)) :
    |q/series g (targetK k β η)-1|≤a*η^2+C*η/κ k β ∧
    |g-q-(g^2/κ k β)*η|≤(2*g^2*(g+C)/(κ k β)^2+a*g)*η^2 := by
  have hκ := κ_positive hk hβ
  have hK : 0<targetK k β η := by unfold targetK; positivity
  have hC0 : 0≤C := hupper.trans hCu
  have hKl := (lowerK_error hk hβ hη hη1).trans hC
  have hKu : |targetK k β η+upper-targetK k β η|≤C := by
    have he : targetK k β η+upper-targetK k β η=upper := by ring
    rw [he,abs_of_nonneg hupper]
    exact hCu
  have hl : 0<lowerK k β η := by unfold lowerK; exact series_positive (by positivity) (cooledK_positive hk hβ hη hη1)
  have hu : 0<targetK k β η+upper := by linarith
  have he0 : 0≤C/targetK k β η := by positivity
  have he1 : C/targetK k β η≤1/2 := (div_le_iff₀ hK).2 (by linarith)
  have hratl : 1-C/targetK k β η≤lowerK k β η/targetK k β η := by
    apply (le_div_iff₀ hK).2
    rw [sub_mul,one_mul,div_mul_cancel₀ _ hK.ne']
    linarith [(abs_le.mp hKl).1]
  have hratu : (targetK k β η+upper)/targetK k β η≤1+C/targetK k β η := by
    apply (div_le_iff₀ hK).2
    rw [add_mul,one_mul,div_mul_cancel₀ _ hK.ne']
    linarith
  have hrel := uniform_crossover_sandwich hg hK hl hu he0 he1 (show 0≤a*η^2 by positivity)
    hA hA1 (by linarith) hratl hratu hql hqu
  have hfix := fixed_contact_deficit_sandwich hg hK hl hu hC0 hsmall hKl hKu hA hA1 hAa hql hqu
  have he : C/targetK k β η=C*η/κ k β := by
    unfold targetK
    field_simp [hη.ne',hκ.ne']
  rw [he] at hrel
  have h1 : g^2/targetK k β η=(g^2/κ k β)*η := by
    unfold targetK
    field_simp [hη.ne',hκ.ne']
  have h2 : 2*g^2*(g+C)/(targetK k β η)^2+(a*η^2)*g=
      (2*g^2*(g+C)/(κ k β)^2+a*g)*η^2 := by
    unfold targetK
    field_simp [hη.ne',hκ.ne']
  rw [h1,h2] at hfix
  exact ⟨hrel,hfix⟩


def baseProfile (δ s t z : ℝ) : ℝ := s+(t-s)*z/δ
theorem baseProfile_derivative (δ s t z : ℝ) :
    HasDerivAt (baseProfile δ s t) ((t-s)/δ) z := by
  have h := (((hasDerivAt_id z).const_mul (t-s)).div_const δ).const_add s
  convert h using 1 <;> ring
theorem baseProfile_endpoints (δ s t : ℝ) (hδ : 0<δ) :
    baseProfile δ s t 0=s ∧ baseProfile δ s t δ=t := by
  constructor
  · simp [baseProfile]
  · unfold baseProfile
    field_simp
    ring
theorem baseProfile_ac (δ s t : ℝ) :
    AbsolutelyContinuousOnInterval (baseProfile δ s t) 0 δ := by
  have hc : ContDiff ℝ 1 (baseProfile δ s t) := by unfold baseProfile; fun_prop
  exact hc.contDiffOn.absolutelyContinuousOnInterval
theorem baseProfile_integrable (δ s t : ℝ) :
    IntervalIntegrable (fun z=>deriv (baseProfile δ s t) z^2) volume 0 δ := by
  have he : (fun z=>deriv (baseProfile δ s t) z^2)=(fun _=>((t-s)/δ)^2) := by
    funext z; rw [(baseProfile_derivative δ s t z).deriv]
  rw [he]
  exact intervalIntegrable_const

theorem baseProfile_exact (δ s t k : ℝ) (hδ : 0<δ) :
    k*(∫ z in 0..δ,deriv (baseProfile δ s t) z^2)=(k/δ)*(t-s)^2 := by
  have he : (fun z=>deriv (baseProfile δ s t) z^2)=(fun _=>((t-s)/δ)^2) := by
    funext z; rw [(baseProfile_derivative δ s t z).deriv]
  rw [he,intervalIntegral.integral_const,smul_eq_mul,sub_zero]
  field_simp
theorem cooled_profile_integrable (β L t : ℝ) :
    IntervalIntegrable (fun z=>deriv (profile β L t) z^2) volume 0 L := by
  have he : (fun z=>deriv (profile β L t) z)=(fun z=>-ric β L z*profile β L t z) := by
    funext z
    exact (profile_derivative β L t z).deriv
  have hc : Continuous (fun z=>deriv (profile β L t) z) := by
    rw [he]
    exact (ric_contDiff β L).continuous.neg.mul (profile_contDiff β L t).continuous
  exact (hc.pow 2).continuousOn.intervalIntegrable

/-- The sharp AC contact+base+cooled minimum is attained by the actual
affine base and cosh cooled profiles with scalar optimal traces. -/
theorem actual_column_contact_attained (δ L β k g : ℝ)
    (hδ : 0<δ) (hL : 0<L) (hβ : 0<β) (hk : 0<k) (hg : 0<g) :
    ∃ m v : ℝ→ℝ,
      AbsolutelyContinuousOnInterval m 0 δ ∧
      IntervalIntegrable (fun z=>deriv m z^2) volume 0 δ ∧
      AbsolutelyContinuousOnInterval v 0 L ∧
      IntervalIntegrable (fun z=>deriv v z^2) volume 0 L ∧
      m δ=v 0 ∧
      k*(∫ z in 0..δ,deriv m z^2)+k*(∫ z in 0..L,deriv v z^2)+
        (k*β^2)*(∫ z in 0..L,v z^2)+g*(m 0-1)^2=
        series g (series (k/δ) (k*ric β L 0)) := by
  let a:=k/δ
  let b:=k*ric β L 0
  let K:=series a b
  let s:=g/(g+K)
  let t:=a*s/(a+b)
  have ha : 0<a := by dsimp [a]; positivity
  have hbr : 0<ric β L 0 := by rw [ric_base]; exact mul_pos hβ (tanh_positive (mul_pos hβ hL))
  have hb : 0<b := mul_pos hk hbr
  have hK : 0<K := series_positive ha hb
  refine ⟨baseProfile δ s t,profile β L t,baseProfile_ac δ s t,baseProfile_integrable δ s t,
    (profile_contDiff β L t).contDiffOn.absolutelyContinuousOnInterval,cooled_profile_integrable β L t,?_,?_⟩
  · rw [(baseProfile_endpoints δ s t hδ).2,profile_base]
  · rw [baseProfile_exact δ s t k hδ,(baseProfile_endpoints δ s t hδ).1]
    have hcool:=cooled_profile_exact β L k t hL.le
    have hseries := (series_minimum ha hb s).2
    change a*(t-s)^2+b*t^2=K*s^2 at hseries
    have hhot := (hot_contact_minimum hK hg).2
    change K*s^2+g*(s-1)^2=series g K at hhot
    change a*(t-s)^2+_+_+g*(s-1)^2=series g K
    change _+_=b*t^2 at hcool
    linarith
#print axioms ric_derivative
#print axioms ric_contDiff
#print axioms ric_tip
#print axioms ric_base
#print axioms profile_derivative
#print axioms profile_contDiff
#print axioms profile_base
#print axioms cooled_energy_identity
#print axioms cooled_energy_lower
#print axioms cooled_profile_exact
#print axioms series_positive
#print axioms series_comm
#print axioms series_reciprocal
#print axioms series_square
#print axioms series_minimum
#print axioms hot_contact_minimum
#print axioms integral_square_bound
#print axioms base_interval_lower
#print axioms actual_column_contact_lower
#print axioms series_mono_right
#print axioms series_ratio_bounds
#print axioms uniform_crossover_sandwich
#print axioms deficit_exact
#print axioms series_lt_contact
#print axioms reciprocal_deficit_bound
#print axioms fixed_contact_deficit_sandwich
#print axioms tanh_derivative
#print axioms tanh_abs_lipschitz
#print axioms tanh_positive
#print axioms cooledK_positive
#print axioms sqrt_one_sub_bounds
#print axioms cooledK_error
#print axioms cooledK_bound
#print axioms lowerK_error
#print axioms actual_cooled_coefficient
#print axioms quantitative_crossover
#print axioms baseProfile_derivative
#print axioms baseProfile_endpoints
#print axioms baseProfile_ac
#print axioms baseProfile_integrable
#print axioms baseProfile_exact
#print axioms cooled_profile_integrable
#print axioms actual_column_contact_attained
end FinContact





