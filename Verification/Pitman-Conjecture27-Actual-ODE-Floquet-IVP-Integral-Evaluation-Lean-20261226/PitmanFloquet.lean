import Mathlib
open Set MeasureTheory intervalIntegral
open scoped Interval
namespace PitmanFloquet

structure Pair where
  f : ℝ → ℝ
  g : ℝ → ℝ
  df : ℝ → ℝ
  dg : ℝ → ℝ
  W : ℝ
  k : ℝ
  Wpos : 0 < W
  kpos : 0 < k
  fpos : ∀ x, 0 < f x
  gpos : ∀ x, 0 < g x
  hf : ∀ x, HasDerivAt f (df x) x
  hg : ∀ x, HasDerivAt g (dg x) x
  wr : ∀ x, df x*g x-dg x*f x=W
  f1 : f 1=Real.exp k*f 0
  g1 : g 1=Real.exp (-k)*g 0

namespace Pair
theorem fcont (P : Pair) : Continuous P.f := continuous_iff_continuousAt.mpr (fun x=>(P.hf x).continuousAt)
theorem gcont (P : Pair) : Continuous P.g := continuous_iff_continuousAt.mpr (fun x=>(P.hg x).continuousAt)
theorem ratio_fg_deriv (P : Pair) (x : ℝ) :
    HasDerivAt (fun y=>P.f y/P.g y) (P.W/(P.g x)^2) x := by
  convert (P.hf x).div (P.hg x) (P.gpos x).ne' using 1
  rw [mul_comm (P.f x) (P.dg x),P.wr x]
theorem ratio_gf_deriv (P : Pair) (x : ℝ) :
    HasDerivAt (fun y=>P.g y/P.f y) (-P.W/(P.f x)^2) x := by
  convert (P.hg x).div (P.hf x) (P.fpos x).ne' using 1
  have h := P.wr x
  congr 1
  linarith
theorem log_ratio_deriv (P : Pair) (x : ℝ) :
    HasDerivAt (fun y=>Real.log (P.f y/P.g y)) (P.W/(P.f x*P.g x)) x := by
  have h := (P.ratio_fg_deriv x).log (div_pos (P.fpos x) (P.gpos x)).ne'
  convert h using 1
  field_simp [(P.fpos x).ne',(P.gpos x).ne']
  <;> ring
noncomputable def U (P : Pair) : ℝ→ℝ := fun x=>
  1/(1+Real.exp P.k)*(P.f x/P.f 0)+Real.exp P.k/(1+Real.exp P.k)*(P.g x/P.g 0)
noncomputable def B (P : Pair) : ℝ→ℝ := fun x=>
  (2*Real.sinh P.k/P.W)*P.f x*P.g x
theorem Bpos (P : Pair) (x : ℝ) : 0<P.B x := by
  unfold B
  exact mul_pos (mul_pos (div_pos (mul_pos (by norm_num) (Real.sinh_pos_iff.mpr P.kpos)) P.Wpos) (P.fpos x)) (P.gpos x)
theorem Ucont (P : Pair) : Continuous P.U := by
  unfold U
  exact (continuous_const.mul (P.fcont.div_const _)).add (continuous_const.mul (P.gcont.div_const _))
theorem Bcont (P : Pair) : Continuous P.B := by
  unfold B
  exact (continuous_const.mul P.fcont).mul P.gcont
theorem U_endpoint (P : Pair) : P.U 0=1 ∧ P.U 1=1 := by
  have hE : 0<Real.exp P.k := Real.exp_pos _
  constructor
  · unfold U
    rw [div_self (P.fpos 0).ne',div_self (P.gpos 0).ne']
    field_simp
    <;> ring
  · unfold U
    rw [P.f1,P.g1,Real.exp_neg]
    field_simp [(P.fpos 0).ne',(P.gpos 0).ne',hE.ne',show (1+Real.exp P.k)≠0 by positivity]
    <;> ring

theorem integral_g_inv_sq (P : Pair) :
    (∫ x in (0:ℝ)..1, 1/(P.g x)^2)=P.f 0/(P.W*P.g 0)*(Real.exp (2*P.k)-1) := by
  have hc : Continuous (fun x=>P.W/(P.g x)^2) := continuous_const.div (P.gcont.pow 2) (fun x=>pow_ne_zero _ (P.gpos x).ne')
  have h := intervalIntegral.integral_eq_sub_of_hasDerivAt
    (a:=(0:ℝ)) (b:=1) (fun x _=>P.ratio_fg_deriv x) (hc.intervalIntegrable 0 1)
  have he : (fun x=>P.W/(P.g x)^2)=(fun x=>P.W*(1/(P.g x)^2)) := by funext x; ring
  rw [he,intervalIntegral.integral_const_mul,P.f1,P.g1,Real.exp_neg] at h
  rw [show 2*P.k=P.k+P.k by ring,Real.exp_add]
  have hi := (eq_div_iff P.Wpos.ne').2 (by linarith : (∫ x in (0:ℝ)..1,1/(P.g x)^2)*P.W=Real.exp P.k*P.f 0/( (Real.exp P.k)⁻¹*P.g 0)-P.f 0/P.g 0)
  rw [hi]
  field_simp [(P.gpos 0).ne',P.Wpos.ne',(Real.exp_pos P.k).ne']
  <;> ring
theorem integral_f_inv_sq (P : Pair) :
    (∫ x in (0:ℝ)..1, 1/(P.f x)^2)=P.g 0/(P.W*P.f 0)*(1-Real.exp (-2*P.k)) := by
  have hc : Continuous (fun x=> -P.W/(P.f x)^2) := continuous_const.div (P.fcont.pow 2) (fun x=>pow_ne_zero _ (P.fpos x).ne')
  have h := intervalIntegral.integral_eq_sub_of_hasDerivAt
    (a:=(0:ℝ)) (b:=1) (fun x _=>P.ratio_gf_deriv x) (hc.intervalIntegrable 0 1)
  have he : (fun x=> -P.W/(P.f x)^2)=(fun x=> -P.W*(1/(P.f x)^2)) := by funext x; ring
  rw [he,intervalIntegral.integral_const_mul,P.f1,P.g1,Real.exp_neg] at h
  rw [show -2*P.k= -(P.k+P.k) by ring,Real.exp_neg,Real.exp_add]
  have hi := (eq_div_iff P.Wpos.ne').2 (by linarith : (∫ x in (0:ℝ)..1,1/(P.f x)^2)*P.W=P.g 0/P.f 0- (Real.exp P.k)⁻¹*P.g 0/(Real.exp P.k*P.f 0))
  rw [hi]
  field_simp [(P.fpos 0).ne',P.Wpos.ne',(Real.exp_pos P.k).ne']
  <;> ring

theorem integral_product_inv (P : Pair) :
    (∫ x in (0:ℝ)..1, 1/(P.f x*P.g x))=2*P.k/P.W := by
  have hc : Continuous (fun x=>P.W/(P.f x*P.g x)) := continuous_const.div (P.fcont.mul P.gcont)
    (fun x=>mul_ne_zero (P.fpos x).ne' (P.gpos x).ne')
  have h := intervalIntegral.integral_eq_sub_of_hasDerivAt
    (a:=(0:ℝ)) (b:=1) (fun x _=>P.log_ratio_deriv x) (hc.intervalIntegrable 0 1)
  have he : (fun x=>P.W/(P.f x*P.g x))=(fun x=>P.W*(1/(P.f x*P.g x))) := by funext x; ring
  rw [he,intervalIntegral.integral_const_mul,P.f1,P.g1] at h
  rw [Real.log_div (mul_ne_zero (Real.exp_pos _).ne' (P.fpos 0).ne') (mul_ne_zero (Real.exp_pos _).ne' (P.gpos 0).ne'),
    Real.log_mul (Real.exp_pos _).ne' (P.fpos 0).ne',Real.log_mul (Real.exp_pos _).ne' (P.gpos 0).ne',
    Real.log_exp,Real.log_exp,Real.log_div (P.fpos 0).ne' (P.gpos 0).ne'] at h
  apply (eq_div_iff P.Wpos.ne').2
  nlinarith

noncomputable def F (P : Pair) : ℝ := P.B 0*(∫ x in (0:ℝ)..1, (P.U x)^2/(P.B x)^2)
noncomputable def G (P : Pair) : ℝ := ∫ x in (0:ℝ)..1, 1/P.B x

theorem G_eval (P : Pair) : P.G=P.k/Real.sinh P.k := by
  have hs := (Real.sinh_pos_iff.mpr P.kpos).ne'
  have he : (fun x=>1/P.B x)=(fun x=>(P.W/(2*Real.sinh P.k))*(1/(P.f x*P.g x))) := by
    funext x
    unfold B
    field_simp [hs,P.Wpos.ne',(P.fpos x).ne',(P.gpos x).ne']
  unfold G
  rw [he,intervalIntegral.integral_const_mul,P.integral_product_inv]
  field_simp [hs,P.Wpos.ne']

theorem F_eval (P : Pair) : P.F=(1+P.k/Real.sinh P.k)/(1+Real.cosh P.k) := by
  let a : ℝ := 1/(1+Real.exp P.k)/P.f 0
  let d : ℝ := Real.exp P.k/(1+Real.exp P.k)/P.g 0
  let c : ℝ := 2*Real.sinh P.k/P.W
  have he : 0<Real.exp P.k := Real.exp_pos _
  have ha : (1+Real.exp P.k)≠0 := by positivity
  have hs : 0<Real.sinh P.k := Real.sinh_pos_iff.mpr P.kpos
  have hc : 0<c := div_pos (by positivity) P.Wpos
  let v : ℝ→ℝ := fun x=>a^2*(1/(P.g x)^2)
  let w : ℝ→ℝ := fun x=>d^2*(1/(P.f x)^2)
  let t : ℝ→ℝ := fun x=>2*a*d*(1/(P.f x*P.g x))
  have hv : Continuous v := continuous_const.mul (continuous_const.div (P.gcont.pow 2) (fun x=>pow_ne_zero _ (P.gpos x).ne'))
  have hw : Continuous w := continuous_const.mul (continuous_const.div (P.fcont.pow 2) (fun x=>pow_ne_zero _ (P.fpos x).ne'))
  have ht : Continuous t := continuous_const.mul (continuous_const.div (P.fcont.mul P.gcont) (fun x=>mul_ne_zero (P.fpos x).ne' (P.gpos x).ne'))
  have hexpand : (fun x=>(P.U x)^2/(P.B x)^2)=(fun x=>(1/c^2)*(v x+w x+t x)) := by
    funext x
    have hU : P.U x=a*P.f x+d*P.g x := by unfold U a d; ring
    have hB : P.B x=c*P.f x*P.g x := rfl
    rw [hU,hB]
    unfold v w t
    field_simp [hc.ne',(P.fpos x).ne',(P.gpos x).ne']
    <;> ring
  unfold F
  have hsum := intervalIntegral.integral_add (μ:=volume) ((hv.add hw).intervalIntegrable 0 1) (ht.intervalIntegrable 0 1)
  have hsum2 := intervalIntegral.integral_add (μ:=volume) (hv.intervalIntegrable 0 1) (hw.intervalIntegrable 0 1)
  simp only [Pi.add_apply] at hsum
  rw [hexpand,intervalIntegral.integral_const_mul,hsum,hsum2]
  unfold v w t
  rw [intervalIntegral.integral_const_mul,intervalIntegral.integral_const_mul,intervalIntegral.integral_const_mul,
    P.integral_g_inv_sq,P.integral_f_inv_sq,P.integral_product_inv]
  have hB0 : P.B 0=c*P.f 0*P.g 0 := rfl
  rw [hB0]
  unfold a d c
  rw [show 2*P.k=P.k+P.k by ring,Real.exp_add,show -2*P.k= -(P.k+P.k) by ring,Real.exp_neg,Real.exp_add,
    Real.sinh_eq,Real.cosh_eq,Real.exp_neg]
  have hEsub : Real.exp P.k-(Real.exp P.k)⁻¹≠0 := by
    have h := hs.ne'
    rw [Real.sinh_eq,Real.exp_neg] at h
    exact fun h0=>h (by rw [h0,zero_div])
  have hEsum : 1+(Real.exp P.k+(Real.exp P.k)⁻¹)/2≠0 := by positivity
  have hE1 : 1<Real.exp P.k := Real.one_lt_exp_iff.mpr P.kpos
  have hE2 : -1+Real.exp P.k^2≠0 := by nlinarith
  field_simp [he.ne',ha,hEsub,hEsum,(P.fpos 0).ne',(P.gpos 0).ne',P.Wpos.ne',hE2]
  <;> ring_nf
  <;> field_simp [hE2]
  <;> ring

noncomputable def beta (P : Pair) : ℝ := 1/Real.cosh P.k
theorem beta_sqrt (P : Pair) : Real.sqrt (1-P.beta^2)=Real.tanh P.k := by
  have hc := Real.cosh_pos P.k
  have hs := Real.sinh_pos_iff.mpr P.kpos
  rw [beta,Real.tanh_eq_sinh_div_cosh]
  have he : 1-(1/Real.cosh P.k)^2=(Real.sinh P.k/Real.cosh P.k)^2 := by
    field_simp [hc.ne']
    nlinarith [Real.cosh_sq_sub_sinh_sq P.k]
  rw [he,Real.sqrt_sq (div_nonneg hs.le hc.le)]
theorem G_beta_eval (P : Pair) :
    P.G=P.beta/Real.sqrt (1-P.beta^2)*Real.artanh (Real.sqrt (1-P.beta^2)) := by
  rw [P.G_eval,P.beta_sqrt,Real.artanh_tanh,Real.tanh_eq_sinh_div_cosh,beta]
  field_simp [(Real.cosh_pos P.k).ne',(Real.sinh_pos_iff.mpr P.kpos).ne']
theorem F_beta_eval (P : Pair) :
    P.F=P.beta/(1+P.beta)*(1+P.beta/Real.sqrt (1-P.beta^2)*Real.artanh (Real.sqrt (1-P.beta^2))) := by
  rw [←P.G_beta_eval,P.G_eval,P.F_eval,beta]
  have hc := Real.cosh_pos P.k
  field_simp [hc.ne',show 1+Real.cosh P.k≠0 by positivity]
  <;> ring
#print axioms beta_sqrt
#print axioms G_beta_eval
#print axioms F_beta_eval
#print axioms ratio_fg_deriv
#print axioms ratio_gf_deriv
#print axioms log_ratio_deriv
#print axioms U_endpoint
#print axioms integral_g_inv_sq
#print axioms integral_f_inv_sq
#print axioms integral_product_inv
#print axioms F_eval
#print axioms G_eval
end Pair
end PitmanFloquet
