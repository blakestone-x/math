import Mathlib.Tactic
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.ExpDeriv

namespace FisherRampFormal

noncomputable def base (a k q s : ℝ) := a*(Real.exp (k*s/q)-1)

noncomputable def profile (A a k q s : ℝ) :=
  A*base a k q s/(1+base a k q s)

theorem base_nonnegative {a k q s : ℝ} (ha : 0≤a) (hk : 0≤k) (hq : 0<q) (hs : 0≤s) :
    0≤base a k q s := by
  unfold base
  apply mul_nonneg ha
  have he : 1≤Real.exp (k*s/q) := by
    rw [←Real.exp_zero]
    exact Real.exp_monotone (div_nonneg (mul_nonneg hk hs) hq.le)
  linarith

theorem fraction_mono {A b c : ℝ} (hA : 0≤A) (hb : 0≤b) (hc : b≤c) :
    A*b/(1+b)≤A*c/(1+c) := by
  have hcp : 0≤c := hb.trans hc
  apply (div_le_div_iff₀ (by linarith : 0<1+b) (by linarith : 0<1+c)).mpr
  nlinarith [mul_nonneg hA (sub_nonneg.mpr hc)]

theorem profile_bounded {A a k q s : ℝ} (hA : 0≤A) (ha : 0≤a)
    (hk : 0≤k) (hq : 0<q) (hs : 0≤s) :
    0≤profile A a k q s ∧ profile A a k q s≤A := by
  have hb := base_nonnegative ha hk hq hs
  unfold profile
  refine ⟨div_nonneg (mul_nonneg hA hb) (by linarith),?_⟩
  apply (div_le_iff₀ (by linarith : 0<1+base a k q s)).mpr
  nlinarith

theorem profile_monotone_depth {A a k q s t : ℝ} (hA : 0≤A) (ha : 0≤a)
    (hk : 0≤k) (hq : 0<q) (hs : 0≤s) (hst : s≤t) :
    profile A a k q s≤profile A a k q t := by
  apply fraction_mono hA (base_nonnegative ha hk hq hs)
  unfold base
  apply mul_le_mul_of_nonneg_left _ ha
  apply sub_le_sub_right
  apply Real.exp_monotone
  exact div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_left hst hk) hq.le

noncomputable def amplitude (B q : ℝ) := q^(-B)

theorem profile_antitone_q {A B k q r s : ℝ} (hA : 0≤A) (hB : 0≤B)
    (hk : 0≤k) (hq : 0<q) (hqr : q≤r) (hs : 0≤s) :
    profile A (amplitude B r) k r s ≤ profile A (amplitude B q) k q s := by
  have hr : 0<r := hq.trans_le hqr
  have har : 0<amplitude B r := Real.rpow_pos_of_pos hr _
  have haq : 0<amplitude B q := Real.rpow_pos_of_pos hq _
  apply fraction_mono hA (base_nonnegative har.le hk hr hs)
  have ha : amplitude B r≤amplitude B q :=
    Real.rpow_le_rpow_of_nonpos hq hqr (neg_nonpos.mpr hB)
  have he : Real.exp (k*s/r)-1 ≤ Real.exp (k*s/q)-1 := by
    apply sub_le_sub_right
    apply Real.exp_monotone
    apply (div_le_div_iff₀ hr hq).mpr
    nlinarith [mul_nonneg (mul_nonneg hk hs) (sub_nonneg.mpr hqr)]
  have h0 : 0≤Real.exp (k*s/r)-1 := by
    have h := Real.exp_monotone (show (0:ℝ)≤k*s/r from div_nonneg (mul_nonneg hk hs) hr.le)
    rw [Real.exp_zero] at h
    linarith
  unfold base
  exact mul_le_mul ha he h0 haq.le

theorem profile_deriv (A a k q s : ℝ) (hq : q≠0) (hb : 1+base a k q s≠0) :
    HasDerivAt (profile A a k q)
      ((A*k/q)*(base a k q s+a)/(1+base a k q s)^2) s := by
  have h := ((hasDerivAt_id s).const_mul k).div_const q
  have he := (h.exp.sub (hasDerivAt_const s (1:ℝ))).const_mul a
  have hd := (hasDerivAt_const s (1:ℝ)).add he
  convert (he.const_mul A).div hd hb using 1
  simp [base,id]
  field_simp
  ring

theorem profile_deriv_bound {A a k q s : ℝ} (hA : 0≤A) (ha : 0≤a)
    (hk : 0≤k) (hq : 0<q) (hs : 0≤s) :
    (A*k/q)*(base a k q s+a)/(1+base a k q s)^2 ≤
      (k/q)*(profile A a k q s+A*a) := by
  have hb := base_nonnegative ha hk hq hs
  have hp : 0<1+base a k q s := by linarith
  have hleft : base a k q s/(1+base a k q s)^2 ≤
      base a k q s/(1+base a k q s) := by
    apply (div_le_div_iff₀ (sq_pos_of_pos hp) hp).mpr
    nlinarith [sq_nonneg (base a k q s),mul_nonneg (sq_nonneg (base a k q s)) hb]
  have hright : a/(1+base a k q s)^2≤a := by
    apply (div_le_iff₀ (sq_pos_of_pos hp)).mpr
    nlinarith [mul_nonneg ha hb,mul_nonneg ha (sq_nonneg (base a k q s))]
  unfold profile
  calc
    _ = (A*k/q)*(base a k q s/(1+base a k q s)^2 + a/(1+base a k q s)^2) := by ring
    _ ≤ (A*k/q)*(base a k q s/(1+base a k q s)+a) :=
      mul_le_mul_of_nonneg_left (add_le_add hleft hright) (div_nonneg (mul_nonneg hA hk) hq.le)
    _ = _ := by ring

noncomputable def width (a k q eps : ℝ) := (q/k)*Real.log (1+1/(eps*a))

theorem width_exact {a k q eps : ℝ} (ha : 0<a) (hk : 0<k) (hq : 0<q) (he : 0<eps) :
    base a k q (width a k q eps)=1/eps := by
  unfold base width
  have hl : 0<1+1/(eps*a) := by positivity
  have h : k*(q/k*Real.log (1+1/(eps*a)))/q=Real.log (1+1/(eps*a)) := by
    field_simp
  rw [h,Real.exp_log hl]
  field_simp
  ring

theorem plateau_height {a k q eps : ℝ} (ha : 0<a) (hk : 0<k) (hq : 0<q)
    (he : 0<eps) :
    profile (1-eps) a k q (width a k q eps) ≥ 1-2*eps := by
  unfold profile
  rw [width_exact ha hk hq he]
  apply (le_div_iff₀ (by positivity : 0<1+1/eps)).mpr
  have hh : (1-2*eps)*(1+1/eps)≤(1-eps)*(1/eps) := by
    apply (le_of_mul_le_mul_right ?_ he)
    field_simp
    nlinarith [sq_nonneg eps]
  exact hh


theorem base_loss {a k q s t L : ℝ} (ha : 0≤a) (hk : 0≤k) (hq : 0<q)
    (_ht : 0≤t) (hts : t≤s) (hL : s-t≤L) :
    base a k q s-base a k q t ≤ (base a k q s+a)*(k*L/q) := by
  let u := k*s/q
  let v := k*t/q
  have hd : 0≤u-v := by
    dsimp [u,v]
    rw [←sub_div,←mul_sub]
    exact div_nonneg (mul_nonneg hk (sub_nonneg.mpr hts)) hq.le
  have hD : u-v≤k*L/q := by
    dsimp [u,v]
    rw [←sub_div,←mul_sub]
    exact div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_left hL hk) hq.le
  have hs : Real.exp v = Real.exp u * Real.exp (-(u-v)) := by
    rw [←Real.exp_add]
    congr 1
    ring
  have h1 : 1-Real.exp (-(u-v))≤u-v := by
    have hh := Real.add_one_le_exp (-(u-v))
    linarith
  have h2 : 0≤a*Real.exp u := mul_nonneg ha (Real.exp_pos _).le
  have h3 := mul_le_mul_of_nonneg_left (h1.trans hD) h2
  change a*(Real.exp u-1)-a*(Real.exp v-1) ≤ (a*(Real.exp u-1)+a)*(k*L/q)
  rw [hs]
  nlinarith

theorem local_profile_loss {A a k q s t L : ℝ}
    (hA : 0≤A) (ha : 0≤a) (hk : 0≤k) (hq : 0<q)
    (ht : 0≤t) (hts : t≤s) (hL : s-t≤L) :
    profile A a k q t ≥ profile A a k q s -
      (k*L/q)*(profile A a k q s+A*a) := by
  let b := base a k q s
  let c := base a k q t
  let D := k*L/q
  have hb : 0≤b := base_nonnegative ha hk hq (ht.trans hts)
  have hc : 0≤c := base_nonnegative ha hk hq ht
  have hbc : c≤b := by
    dsimp [b,c,base]
    apply mul_le_mul_of_nonneg_left _ ha
    apply sub_le_sub_right
    exact Real.exp_monotone (div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_left hts hk) hq.le)
  have hD : 0≤D := by
    dsimp [D]
    exact div_nonneg (mul_nonneg hk (by linarith)) hq.le
  have hbcD : b-c≤(b+a)*D := base_loss ha hk hq ht hts hL
  have hb1 : 0<1+b := by linarith
  have hc1 : 0<1+c := by linarith
  change A*c/(1+c) ≥ A*b/(1+b)-D*(A*b/(1+b)+A*a)
  have hdiff : A*b/(1+b)-A*c/(1+c)=A*(b-c)/((1+b)*(1+c)) := by
    field_simp
    ring
  have hle1 : A*(b-c)/((1+b)*(1+c)) ≤ A*(b-c)/(1+b) := by
    apply div_le_div_of_nonneg_left (mul_nonneg hA (sub_nonneg.mpr hbc)) hb1
    nlinarith [mul_nonneg hb hc]
  have hle2 : A*(b-c)/(1+b)≤A*((b+a)*D)/(1+b) :=
    div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_left hbcD hA) hb1.le
  have hfrac : (b+a)/(1+b)≤b/(1+b)+a := by
    apply (div_le_iff₀ hb1).mpr
    have he : (b/(1+b)+a)*(1+b)=b+a+a*b := by
      field_simp
      ring
    rw [he]
    nlinarith [mul_nonneg ha hb]
  have hle3 : A*((b+a)*D)/(1+b)≤D*(A*b/(1+b)+A*a) := by
    calc
      _ = (A*D)*((b+a)/(1+b)) := by ring
      _ ≤ (A*D)*(b/(1+b)+a) := mul_le_mul_of_nonneg_left hfrac (mul_nonneg hA hD)
      _ = _ := by ring
  linarith [hle1.trans (hle2.trans hle3)]

theorem local_loss_clamped {A a k q s L : ℝ}
    (hA : 0≤A) (ha : 0≤a) (hk : 0≤k) (hq : 0<q) (hs : 0≤s) (hL : 0≤L) :
    profile A a k q (max 0 (s-L)) ≥ profile A a k q s -
      (k*L/q)*(profile A a k q s+A*a) := by
  apply local_profile_loss hA ha hk hq
  · exact le_max_left _ _
  · exact max_le hs (by linarith)
  · have hh : s-L≤max 0 (s-L) := le_max_right _ _
    linarith

#print axioms base_loss
#print axioms local_profile_loss
#print axioms local_loss_clamped
#print axioms base_nonnegative
#print axioms fraction_mono
#print axioms profile_bounded
#print axioms profile_monotone_depth
#print axioms profile_antitone_q
#print axioms profile_deriv
#print axioms profile_deriv_bound
#print axioms width_exact
#print axioms plateau_height
end FisherRampFormal
