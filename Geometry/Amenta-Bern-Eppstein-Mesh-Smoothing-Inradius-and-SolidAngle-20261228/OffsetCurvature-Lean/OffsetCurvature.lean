import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Analysis.Calculus.InverseFunctionTheorem.Deriv
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Convex.Deriv
import Mathlib.Tactic

namespace OffsetCurvature

noncomputable def g (α s : ℝ) : ℝ := Real.sqrt (1+(s-α)^2)
noncomputable def gp (α s : ℝ) : ℝ := (s-α)/g α s
noncomputable def gpp (α s : ℝ) : ℝ := 1/(g α s)^3
noncomputable def secant (α β s : ℝ) : ℝ := (g α s-g α 0+β)/s

theorem g_pos (α s : ℝ) : 0<g α s := Real.sqrt_pos.2 (by positivity)
theorem g_sq (α s : ℝ) : (g α s)^2=1+(s-α)^2 := Real.sq_sqrt (by positivity)
theorem g_abs_lt (α s : ℝ) : |s-α|<g α s := by
  have h := g_sq α s
  have hp := g_pos α s
  have h' := sq_abs (s-α)
  by_contra! hn
  nlinarith [sq_nonneg (g α s-|s-α|)]
theorem gp_lt (α s : ℝ) : gp α s<1 := by
  unfold gp
  exact (div_lt_one (g_pos α s)).2 ((le_abs_self _).trans_lt (g_abs_lt α s))
theorem gp_gt (α s : ℝ) : -1<gp α s := by
  unfold gp
  apply (lt_div_iff₀ (g_pos α s)).2
  linarith [g_abs_lt α s,neg_abs_le (s-α)]

theorem g_deriv (α s : ℝ) : HasDerivAt (g α) (gp α s) s := by
  have h : HasDerivAt (fun x : ℝ=>1+(x-α)^2) (2*(s-α)) s := by
    convert (((hasDerivAt_id s).sub_const α).pow 2).const_add 1 using 1; simp [id]
  have hp : 1+(s-α)^2≠0 := by positivity
  have hd := h.sqrt hp
  convert hd using 1
  unfold gp g
  have hn : Real.sqrt (1+(s-α)^2)≠0 := (g_pos α s).ne'
  field_simp

theorem gp_deriv (α s : ℝ) : HasDerivAt (gp α) (gpp α s) s := by
  have hd := ((hasDerivAt_id s).sub_const α).div (g_deriv α s) (g_pos α s).ne'
  convert hd using 1
  unfold gp gpp
  simp only [id_eq]
  have h := g_sq α s
  have hn := (g_pos α s).ne'
  field_simp
  linarith

theorem gpp_pos (α s : ℝ) : 0<gpp α s := by
  unfold gpp
  exact one_div_pos.mpr (pow_pos (g_pos α s) _)

theorem p_params (α s : ℝ) :
    let p:=g α s-(s-α)
    0<p ∧ g α s=(p+1/p)/2 ∧ s-α=(1/p-p)/2 := by
  dsimp
  let H := g α s
  let u := s-α
  let p := H-u
  have hp : 0<p := by dsimp [p,H,u]; linarith [g_abs_lt α s,le_abs_self (s-α)]
  have hH : H^2=1+u^2 := g_sq α s
  have hm : p*(H+u)=1 := by dsimp [p]; nlinarith
  have hi : 1/p=H+u := (div_eq_iff hp.ne').mpr (by nlinarith)
  change 0<p ∧ H=(p+1/p)/2 ∧ u=(1/p-p)/2
  rw [hi]
  exact ⟨hp,by dsimp [p]; ring,by dsimp [p]; ring⟩

/-- Direct rational parametrization of the ordinary secant. This avoids reliance on a
global inverse at the generalized (β>0) branch. -/
theorem secant_base_curvature (α s : ℝ) (hs : 0<s) :
    let w:=secant α 0 s
    w<gp α s ∧ w<1 ∧
      s*gpp α s≥2*(1-gp α s)*((gp α s-w)/(1-w)) := by
  let p := g α s-(s-α)
  let q := g α 0+α
  obtain ⟨hp,hHp,hu⟩ := p_params α s
  obtain ⟨hq,hHq,hv⟩ := p_params α 0
  change 0<p at hp
  change g α s=(p+1/p)/2 at hHp
  change s-α=(1/p-p)/2 at hu
  simp only [zero_sub,sub_neg_eq_add] at hq hHq hv
  change 0<q at hq
  change g α 0=(q+1/q)/2 at hHq
  change -α=(1/q-q)/2 at hv
  have hs' : s=(q-p)*(1+1/(p*q))/2 := by
    have hsum : s=(1/p-p)/2-(1/q-q)/2 := by linarith [hu,hv]
    conv_lhs => rw [hsum]
    field_simp [hp.ne',hq.ne']
    ring
  have hpq : 0<p*q := mul_pos hp hq
  have hqgt : p<q := by
    have ht : 0<1+1/(p*q) := by positivity
    by_contra! hnot
    have hh := mul_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr hnot) ht.le
    linarith
  have hn : q-p≠0 := sub_ne_zero.mpr hqgt.ne'
  have hden : 0<1+p*q := by positivity
  let w := secant α 0 s
  have hw : w=(1-p*q)/(1+p*q) := by
    dsimp [w,secant]
    rw [add_zero,hHp,hHq,hs']
    field_simp
    ring
  have hg' : gp α s=(1-p^2)/(1+p^2) := by
    rw [gp,hHp,hu]
    field_simp
    ring
  have hg'' : gpp α s=8*p^3/(1+p^2)^3 := by
    rw [gpp,hHp]
    field_simp
    ring
  have hws : w<gp α s := by
    rw [hw,hg']
    apply (div_lt_div_iff₀ hden (by positivity)).2
    nlinarith [mul_pos hp (sub_pos.mpr hqgt)]
  have hw1 : w<1 := hws.trans (gp_lt α s)
  have hratio : (gp α s-w)/(1-w)=(q-p)/(q*(1+p^2)) := by
    rw [hg',hw]
    field_simp
    ring
  change w<gp α s ∧ w<1 ∧ s*gpp α s≥2*(1-gp α s)*((gp α s-w)/(1-w))
  refine ⟨hws,hw1,?_⟩
  rw [hratio,hg'',hg']
  conv_lhs => rw [hs']
  have hd : 0<q*(1+p^2)^3 := by positivity
  have hid : ((q-p)*(1+1/(p*q))/2)*(8*p^3/(1+p^2)^3)-
    2*(1-(1-p^2)/(1+p^2))*((q-p)/(q*(1+p^2))) =
      4*p^3*(q-p)^2/(q*(1+p^2)^3) := by
    field_simp
    ring
  exact sub_nonneg.mp (by rw [hid]; positivity)

end OffsetCurvature

namespace OffsetCurvature

theorem secant_mono_beta (α β s : ℝ) (hβ : 0≤β) (hs : 0<s) :
    secant α 0 s≤secant α β s := by
  unfold secant
  exact div_le_div_of_nonneg_right (by linarith) hs.le

theorem ratio_shift_mono {p w0 w : ℝ} (hp : p<1) (hww : w0≤w) (hw : w<1) :
    (p-w)/(1-w)≤(p-w0)/(1-w0) := by
  apply (div_le_div_iff₀ (by linarith) (by linarith)).2
  nlinarith [mul_nonneg (sub_nonneg.mpr hww) (sub_nonneg.mpr hp.le)]

theorem generalized_secant_curvature (α β s : ℝ) (hβ : 0≤β) (hs : 0<s)
    (hw : secant α β s<gp α s) :
    s*gpp α s≥2*(1-gp α s)*((gp α s-secant α β s)/(1-secant α β s)) := by
  have ⟨_,_,h⟩ := secant_base_curvature α s hs
  have hp := gp_lt α s
  have hratio := ratio_shift_mono hp (secant_mono_beta α β s hβ hs) (hw.trans hp)
  exact (mul_le_mul_of_nonneg_left hratio (by linarith)).trans h

theorem secant_derivative (α β s : ℝ) (hs : 0<s) :
    HasDerivAt (secant α β) ((gp α s-secant α β s)/s) s := by
  have hd := (((g_deriv α s).sub_const (g α 0)).add_const β).div (hasDerivAt_id s) hs.ne'
  convert hd using 1
  unfold secant
  simp only [id_eq]
  field_simp

noncomputable def boundaryValue (α C t : ℝ) : ℝ := (C-g α t)/t

theorem boundaryValue_derivative (α C t : ℝ) (ht : 0<t) :
    HasDerivAt (boundaryValue α C) ((-gp α t-boundaryValue α C t)/t) t := by
  have hd := ((g_deriv α t).const_sub C).div (hasDerivAt_id t) ht.ne'
  convert hd using 1
  unfold boundaryValue
  simp only [id_eq]
  field_simp

/-- Exact logarithmic inverse slope expression in the source's local inverse branch. -/
noncomputable def invLogSlope (α β s : ℝ) : ℝ :=
  2/(gp α s-secant α β s)-s*gpp α s/(gp α s-secant α β s)^2

theorem inverse_log_slope_bound (α β s : ℝ) (hβ : 0≤β) (hs : 0<s)
    (hw : secant α β s<gp α s) :
    invLogSlope α β s≤2/(1-secant α β s) := by
  let w:=secant α β s
  let z:=gp α s-w
  have hp:=gp_lt α s
  have hz : 0<z := by dsimp [z,w]; linarith
  have hw1 : w<1 := hw.trans hp
  have h := generalized_secant_curvature α β s hβ hs hw
  change 2*(1-gp α s)*(z/(1-w))≤s*gpp α s at h
  have h' : 2*(1-gp α s)*z≤(s*gpp α s)*(1-w) := by
    have hh := mul_le_mul_of_nonneg_right h (show 0≤1-w by linarith)
    rw [show 2*(1-gp α s)*(z/(1-w))*(1-w)=2*(1-gp α s)*z by
      field_simp [show 1-w≠0 by linarith]] at hh
    exact hh
  change 2/z-s*gpp α s/z^2≤2/(1-w)
  have he : 2/z-s*gpp α s/z^2=(2*z-s*gpp α s)/z^2  := by field_simp
  rw [he]
  apply (div_le_div_iff₀ (sq_pos_of_pos hz) (by linarith)).2
  have hh : z=gp α s-w := rfl
  nlinarith [h']

/-- The bracket which is multiplied by a negative inverse slope in the source's
second derivative is strictly positive under the genuine tangency inequalities. -/
theorem active_boundary_bracket (α β s t : ℝ) (hβ : 0≤β) (hs : 0<s) (ht : 0<t)
    (hws : secant α β s<gp α s) (hwt : secant α β s< -gp α t) :
    0<t*gpp α t+2*(-gp α t-secant α β s)-
      invLogSlope α β s*(-gp α t-secant α β s)^2 := by
  let w:=secant α β s
  let z:= -gp α t-w
  have hw : w<1 := hws.trans (gp_lt α s)
  have hz : 0<z := by dsimp [z,w]; linarith
  have hz1 : z<1-w := by dsimp [z]; linarith [gp_gt α t]
  have h := inverse_log_slope_bound α β s hβ hs hws
  have hmul := mul_le_mul_of_nonneg_right h (sq_nonneg z)
  have hlt : 2/(1-w)*z^2<2*z := by
    rw [div_mul_eq_mul_div]
    apply (div_lt_iff₀ (show 0<1-w by linarith)).2
    nlinarith [mul_pos hz (sub_pos.mpr hz1)]
  change 0<t*gpp α t+2*z-invLogSlope α β s*z^2
  linarith [mul_pos ht (gpp_pos α t)]

end OffsetCurvature

namespace OffsetCurvature

noncomputable def len (u : ℝ) : ℝ := Real.sqrt (1+u^2)
noncomputable def apexY (u v r : ℝ) : ℝ := (2-r*(len u+len v))/(u+v)
noncomputable def apexX (u v r : ℝ) : ℝ := 1-r*len v-v*apexY u v r

theorem apex_left (u v r : ℝ) (huv : 0<u+v) :
    apexX u v r+1-u*apexY u v r=r*len u := by
  unfold apexX apexY
  field_simp
  ring

theorem apex_right (u v r : ℝ) :
    1-apexX u v r-v*apexY u v r=r*len v := by unfold apexX; ring

/-- The exact moving-side disk-center wedge is the apex minus the pointed upward cone. -/
theorem wedge_iff (u v r X Y : ℝ) (huv : 0<u+v) :
    (r*len u≤X+1-u*Y ∧ r*len v≤1-X-v*Y) ↔
      (Y≤apexY u v r ∧ -v*(apexY u v r-Y)≤apexX u v r-X ∧
       apexX u v r-X≤u*(apexY u v r-Y)) := by
  have hl := apex_left u v r huv
  have hr := apex_right u v r
  constructor
  · rintro ⟨h1,h2⟩
    have hh : 0≤(u+v)*(apexY u v r-Y) := by nlinarith [hl,hr,h1,h2]
    refine ⟨sub_nonneg.mp (nonneg_of_mul_nonneg_right hh huv),?_,?_⟩
    · linarith
    · linarith
  · rintro ⟨_,h1,h2⟩
    exact ⟨by linarith,by linarith⟩

/-- Fixed inward normal X+αY is strictly dual-positive when v<α and u+v>0. -/
theorem strict_dual_positive (u v α a b : ℝ) (hα : v<α)
    (hb : 0≤b) (ha : -v*b≤a) (ha₂ : a≤u*b) (hne : a≠0 ∨ b≠0) :
    0<a+α*b := by
  have hb' : 0<b := by
    by_contra! h
    have hb0 : b=0 := by linarith
    rw [hb0,mul_zero] at ha ha₂
    have ha0 : a=0 := by linarith
    exact hne.elim (fun hn=>hn ha0) (fun hn=>hn hb0)
  nlinarith [mul_pos (sub_pos.mpr hα) hb']

theorem active_apex_center (u v r α c X Y : ℝ) (huv : 0<u+v) (hα : v<α)
    (hfixed : c≤X+α*Y) (hapex : apexX u v r+α*apexY u v r=c)
    (hmove : r*len u≤X+1-u*Y ∧ r*len v≤1-X-v*Y) :
    X=apexX u v r ∧ Y=apexY u v r := by
  obtain ⟨hY,h1,h2⟩ := (wedge_iff u v r X Y huv).mp hmove
  by_contra! hn
  have hne : apexX u v r-X≠0 ∨ apexY u v r-Y≠0 := by
    by_cases h : apexX u v r-X=0
    · exact Or.inr (by intro he; exact hn (by linarith) (by linarith))
    · exact Or.inl h
  have h := strict_dual_positive u v α (apexX u v r-X) (apexY u v r-Y) hα
    (sub_nonneg.mpr hY) h1 h2 hne
  linarith

/-- Exact active fixed-normal inequality after projective coordinate change
s=u+α, t=α−v, β=(-1-c0)/r. -/
theorem fixed_constraint_iff (u v r α c0 : ℝ) (huv : 0<u+v) (hr : 0<r) (hα : v<α) :
    (c0+r*len α≤apexX u v r+α*apexY u v r) ↔
      g α (α-v)+(α-v)*secant α ((-1-c0)/r) (u+α)≤(1-c0)/r-len α := by
  have hs : 0<u+α := by linarith
  have ht : 0<α-v := by linarith
  have hg1 : g α (u+α)=len u := by unfold g len; congr 2; ring
  have hg2 : g α (α-v)=len v := by unfold g len; congr 1; ring
  have hg0 : g α 0=len α := by unfold g len; congr 1; ring
  rw [hg2,secant,hg1,hg0]
  unfold apexX apexY
  have hid : (u+v)*(1-r*len v-v*((2-r*(len u+len v))/(u+v))+
      α*((2-r*(len u+len v))/(u+v))-(c0+r*len α)) =
      r*(u+α)*(((1-c0)/r-len α)-
        (len v+(α-v)*((len u-len α+(-1-c0)/r)/(u+α)))) := by
    field_simp
    ring
  constructor
  · intro h
    have hh : 0≤(u+v)*(1-r*len v-v*((2-r*(len u+len v))/(u+v))+
      α*((2-r*(len u+len v))/(u+v))-(c0+r*len α)) :=
      mul_nonneg huv.le (sub_nonneg.mpr h)
    rw [hid] at hh
    exact sub_nonneg.mp (nonneg_of_mul_nonneg_right hh (mul_pos hr hs))
  · intro h
    have hh : 0≤r*(u+α)*(((1-c0)/r-len α)-
        (len v+(α-v)*((len u-len α+(-1-c0)/r)/(u+α)))) :=
      mul_nonneg (mul_nonneg hr.le hs.le) (sub_nonneg.mpr h)
    rw [←hid] at hh
    exact sub_nonneg.mp (nonneg_of_mul_nonneg_right hh huv)

end OffsetCurvature

namespace OffsetCurvature
open Filter
open scoped Topology

theorem active_apex_formula (u v r α c0 : ℝ) (huv : 0<u+v) (hr : 0<r) (hα : v<α)
    (he : apexX u v r+α*apexY u v r=c0+r*len α) :
    apexY u v r= -r*secant α ((-1-c0)/r) (u+α) := by
  have hs : 0<u+α := by linarith
  have hg1 : g α (u+α)=len u := by unfold g len; congr 2; ring
  have hg0 : g α 0=len α := by unfold g len; congr 1; ring
  have hl := apex_left u v r huv
  rw [secant,hg1,hg0]
  field_simp
  nlinarith

theorem active_foot_slopes (u v r α c0 : ℝ) (huv : 0<u+v) (hr : 0<r) (hα : v<α)
    (he : apexX u v r+α*apexY u v r=c0+r*len α)
    (hfoot1 : 0<apexY u v r+r*u/len u) (hfoot2 : 0<apexY u v r+r*v/len v) :
    secant α ((-1-c0)/r) (u+α)<gp α (u+α) ∧
    secant α ((-1-c0)/r) (u+α)< -gp α (α-v) := by
  have hY := active_apex_formula u v r α c0 huv hr hα he
  have hg1 : g α (u+α)=len u := by unfold g len; congr 2; ring
  have hg2 : g α (α-v)=len v := by unfold g len; congr 1; ring
  rw [hY,mul_div_assoc] at hfoot1 hfoot2
  unfold gp
  rw [hg1,hg2]
  have he1 : u+α-α=u := by ring
  have he2 : α-v-α= -v := by ring
  rw [he1,he2,neg_div,neg_neg]
  constructor
  · by_contra! hh
    have ht := mul_le_mul_of_nonneg_left hh hr.le
    linarith
  · by_contra! hh
    have ht := mul_le_mul_of_nonneg_left hh hr.le
    linarith

noncomputable def extSecant (α s : ℝ) : ℝ := (s-2*α)/(g α s+g α 0)

theorem extSecant_eq (α s : ℝ) (hs : s≠0) : extSecant α s=secant α 0 s := by
  unfold extSecant secant
  rw [add_zero]
  have hp : g α s+g α 0≠0 := (add_pos (g_pos α s) (g_pos α 0)).ne'
  field_simp [hp,hs]
  have h1 := g_sq α s
  have h2 := g_sq α 0
  nlinarith

theorem extSecant_zero (α : ℝ) : extSecant α 0= -α/len α := by
  unfold extSecant
  have he : g α 0=len α := by unfold g len; congr 1; ring
  rw [he]
  have hp : len α≠0 := by unfold len; positivity
  field_simp
  ring

theorem g_continuous (α : ℝ) : Continuous (g α) := by
  exact continuous_iff_continuousAt.mpr (fun s=>(g_deriv α s).continuousAt)

theorem extSecant_continuous (α : ℝ) : Continuous (extSecant α) :=
  (continuous_id.sub continuous_const).div ((g_continuous α).add continuous_const)
    (fun s=>(add_pos (g_pos α s) (g_pos α 0)).ne')

theorem parallel_apex_formula (u r α c0 : ℝ) (hu : 0<u+α) (hr : 0<r)
    (hparallel : 1-c0=2*r*len α) :
    apexY u α r= -r*secant α ((-1-c0)/r) (u+α) := by
  unfold apexY secant
  have hg1 : g α (u+α)=len u := by unfold g len; congr 2; ring
  have hg0 : g α 0=len α := by unfold g len; congr 1; ring
  rw [hg1,hg0]
  field_simp
  linarith

theorem parallel_strict_slack (u r α c0 Y : ℝ) (hu : 0<u+α) (hr : 0<r)
    (hparallel : 1-c0=2*r*len α) (hY : Y≤apexY u α r)
    (hfoot : 0<Y+r*α/len α) :
    extSecant α 0+secant α ((-1-c0)/r) (u+α)<0 := by
  rw [extSecant_zero]
  have happ := parallel_apex_formula u r α c0 hu hr hparallel
  rw [happ] at hY
  by_contra! h
  rw [neg_div] at h
  have h' : α/len α≤secant α ((-1-c0)/r) (u+α) := by linarith only [h]
  have hh := mul_le_mul_of_nonneg_left h' hr.le
  rw [mul_div_assoc] at hfoot
  linarith

/-- The strict inequality at the switching point produces a two-variable open neighborhood
of slackness for the continuously extended generalized secant predicate. -/
theorem parallel_local_slack (α β s : ℝ) (hs : 0<s)
    (h : extSecant α 0+secant α β s<0) :
    ∀ᶠ p : ℝ×ℝ in 𝓝 (s,0), extSecant α p.2+secant α β p.1<0 := by
  have h1 : ContinuousAt (fun p : ℝ×ℝ=>extSecant α p.2) (s,0) :=
    (extSecant_continuous α).continuousAt.comp continuous_snd.continuousAt
  have hs' : ContinuousAt (secant α β) s := (secant_derivative α β s hs).continuousAt
  have h2 : ContinuousAt (fun p : ℝ×ℝ=>secant α β p.1) (s,0) :=
    by simpa only [Function.comp_def] using hs'.comp (continuous_fst.continuousAt (x:=(s,(0:ℝ))))
  exact (h1.add h2).eventually (gt_mem_nhds h)

end OffsetCurvature

namespace OffsetCurvature

theorem secant_second (α β s : ℝ) (hs : 0<s) :
    HasDerivAt (fun x=>(gp α x-secant α β x)/x)
      (gpp α s/s-2*(gp α s-secant α β s)/s^2) s := by
  have h := ((gp_deriv α s).sub (secant_derivative α β s hs)).div (hasDerivAt_id s) hs.ne'
  convert h using 1
  simp only [id_eq,Pi.sub_apply]
  field_simp
  ring

theorem boundaryValue_second (α C t : ℝ) (ht : 0<t) :
    HasDerivAt (fun x=>(-gp α x-boundaryValue α C x)/x)
      (-gpp α t/t-2*(-gp α t-boundaryValue α C t)/t^2) t := by
  have h := ((gp_deriv α t).neg.sub (boundaryValue_derivative α C t ht)).div (hasDerivAt_id t) ht.ne'
  convert h using 1
  simp only [id_eq,Pi.sub_apply,Pi.neg_apply]
  field_simp
  ring

/-- Exact negative curvature value of the implicit active boundary, derived by
differentiating its first-derivative expression. This theorem applies to a differentiable
local active branch at t, with its genuine implicit slope (not an assumed curvature sign). -/
theorem active_boundary_second {α β C s t : ℝ} {S : ℝ→ℝ}
    (hβ : 0≤β) (hs : 0<s) (ht : 0<t)
    (hS : S t=s) (heq : secant α β s=boundaryValue α C t)
    (hws : secant α β s<gp α s) (hwt : secant α β s< -gp α t)
    (hder : HasDerivAt S (((-gp α t-boundaryValue α C t)/t)/((gp α s-secant α β s)/s)) t) :
    ∃ q : ℝ,q<0 ∧ HasDerivAt
      (fun x=> ((-gp α x-boundaryValue α C x)/x)/((gp α (S x)-secant α β (S x))/(S x))) q t := by
  let w:=secant α β s
  let zs:=gp α s-w
  let zt:= -gp α t-w
  have hzs : 0<zs := by dsimp [zs,w]; linarith
  have hzt : 0<zt := by dsimp [zt,w]; linarith
  have hz : 0<zs/s := div_pos hzs hs
  have h1 := boundaryValue_second α C t ht
  have h' : HasDerivAt (fun x=>(gp α x-secant α β x)/x)
      (gpp α s/s-2*(gp α s-secant α β s)/s^2) (S t) := by
    rw [hS]; exact secant_second α β s hs
  have h2 := h'.comp t hder
  have h3 : HasDerivAt (fun x=> (gp α (S x)-secant α β (S x))/(S x))
      ((gpp α s/s-2*(gp α s-secant α β s)/s^2)*
        (((-gp α t-boundaryValue α C t)/t)/((gp α s-secant α β s)/s))) t := h2
  have h4 := h1.div h3 (by rw [hS]; exact hz.ne')
  let Q := -(s/zs)/t^2*(t*gpp α t+2*zt-invLogSlope α β s*zt^2)
  refine ⟨Q,?_,?_⟩
  · have hb := active_boundary_bracket α β s t hβ hs ht hws hwt
    have hp : 0<s/zs/t^2 := div_pos (div_pos hs hzs) (sq_pos_of_pos ht)
    change 0<t*gpp α t+2*zt-invLogSlope α β s*zt^2 at hb
    dsimp [Q]
    rw [neg_div]
    exact mul_neg_of_neg_of_pos (neg_lt_zero.mpr hp) hb
  · convert h4 using 1
    rw [hS,←heq]
    dsimp only [Q,invLogSlope]
    change -(s/zs)/t^2*(t*gpp α t+2*zt-(2/zs-s*gpp α s/zs^2)*zt^2) = ((-gpp α t/t-2*zt/t^2)*(zs/s)-
      (zt/t)*((gpp α s/s-2*zs/s^2)*(zt/t/(zs/s))))/(zs/s)^2
    have hn : zs≠0 := hzs.ne'
    field_simp [hs.ne',ht.ne',hn]
    ring

end OffsetCurvature

namespace OffsetCurvature
open Filter
open scoped Topology

theorem secant_strict_derivative (α β s : ℝ) (hs : 0<s) :
    HasStrictDerivAt (secant α β) ((gp α s-secant α β s)/s) s := by
  apply hasStrictDerivAt_of_hasDerivAt_of_continuousAt (f':=fun x=>(gp α x-secant α β x)/x)
  · filter_upwards [Ioi_mem_nhds hs] with y hy
    exact secant_derivative α β y hy
  · exact (secant_second α β s hs).continuousAt

/-- An actual local implicit branch exists by the inverse function theorem, with exact
first derivative and strictly decreasing implicit-slope derivative at its active point. -/
theorem local_active_branch (α β C s t : ℝ) (hβ : 0≤β) (hs : 0<s) (ht : 0<t)
    (heq : secant α β s=boundaryValue α C t)
    (hws : secant α β s<gp α s) (hwt : secant α β s< -gp α t) :
    ∃ S : ℝ→ℝ, S t=s ∧
      (∀ᶠ y in 𝓝 t, secant α β (S y)=boundaryValue α C y) ∧
      HasDerivAt S (((-gp α t-boundaryValue α C t)/t)/((gp α s-secant α β s)/s)) t ∧
      (∀ᶠ p : ℝ×ℝ in 𝓝 (s,t), secant α β p.1≤boundaryValue α C p.2 ↔ p.1≤S p.2) ∧
      (∃ q : ℝ,q<0 ∧ HasDerivAt (deriv S) q t) ∧
      ∃ ε : ℝ,0<ε ∧ StrictConcaveOn ℝ (Set.Ioo (t-ε) (t+ε)) S := by
  let f := secant α β
  let fp := (gp α s-f s)/s
  have hf : HasStrictDerivAt f fp s := secant_strict_derivative α β s hs
  have hp : 0<fp := div_pos (sub_pos.mpr hws) hs
  let I := hf.localInverse f fp s hp.ne'
  let w := boundaryValue α C
  let S := I∘w
  have hleft : ∀ᶠ x in 𝓝 s,I (f x)=x := hf.eventually_left_inverse hp.ne'
  have hr : ∀ᶠ y in 𝓝 (f s),f (I y)=y := hf.eventually_right_inverse hp.ne'
  have hbase : S t=s := by
    change I (w t)=s
    rw [←show f s=w t from heq]
    exact hleft.self_of_nhds
  have hw' := boundaryValue_derivative α C t ht
  have hi : HasDerivAt I fp⁻¹ (w t) := by
    rw [←show f s=w t from heq]
    exact (hf.to_localInverse hp.ne').hasDerivAt
  have hS : HasDerivAt S (((-gp α t-w t)/t)/fp) t := by
    convert hi.comp t hw' using 1
    ring
  have hsEq : ∀ᶠ y in 𝓝 t,f (S y)=w y := by
    rw [show f s=w t from heq] at hr
    exact hw'.continuousAt.eventually hr
  let E := (hf.hasStrictFDerivAt_equiv hp.ne').toOpenPartialHomeomorph f
  have htarget : f s∈E.target := (hf.hasStrictFDerivAt_equiv hp.ne').image_mem_toOpenPartialHomeomorph_target
  have hmem : ∀ᶠ y in 𝓝 t,w y∈E.target := hw'.continuousAt.eventually
    (E.open_target.mem_nhds (by change w t∈E.target; rw [←show f s=w t from heq]; exact htarget))
  have hpos : ∀ᶠ y in 𝓝 t,0<S y := hS.continuousAt.eventually (Ioi_mem_nhds (by rw [hbase]; exact hs))
  have hdcont : ContinuousAt (fun x=>(gp α (S x)-secant α β (S x))/(S x)) t := by
    have hd := (secant_second α β s hs).continuousAt
    rw [←hbase] at hd
    exact hd.comp hS.continuousAt
  have hderpos : ∀ᶠ y in 𝓝 t,0<(gp α (S y)-secant α β (S y))/(S y) :=
    hdcont.eventually (Ioi_mem_nhds (by change 0<(gp α (S t)-secant α β (S t))/(S t); rw [hbase]; exact hp))
  have hev : ∀ᶠ y in 𝓝 t,0<y := Ioi_mem_nhds ht
  have hders : ∀ᶠ y in 𝓝 t, HasDerivAt S
      (((-gp α y-w y)/y)/((gp α (S y)-secant α β (S y))/(S y))) y := by
    filter_upwards [hmem,hpos,hderpos,hev] with y hy hypos hyp hy0
    have hy' : HasStrictDerivAt f ((gp α (S y)-secant α β (S y))/(S y)) (S y) :=
      secant_strict_derivative α β (S y) hypos
    have hi' : HasStrictDerivAt I (((gp α (S y)-secant α β (S y))/(S y))⁻¹) (w y) :=
      HasStrictDerivAt.of_local_left_inverse (E.symm.continuousAt hy) hy' hyp.ne'
        (E.eventually_right_inverse hy)
    convert hi'.hasDerivAt.comp y (boundaryValue_derivative α C y hy0) using 1
    ring
  obtain ⟨q,hq,hqd⟩ := active_boundary_second hβ hs ht hbase heq hws hwt hS
  have hqD : HasDerivAt (deriv S) q t := by
    apply hqd.congr_of_eventuallyEq
    filter_upwards [hders] with y hy
    exact hy.deriv
  have hfc : ContinuousAt (fun y=>secant α β (S y)) t := by
    have hi := (secant_derivative α β s hs).continuousAt
    rw [←hbase] at hi
    exact hi.comp hS.continuousAt
  have hpc : ContinuousAt (fun y=>gp α (S y)) t := by
    have hi := (gp_deriv α s).continuousAt
    rw [←hbase] at hi
    exact hi.comp hS.continuousAt
  have hwsEv : ∀ᶠ y in 𝓝 t,secant α β (S y)<gp α (S y) := by
    apply hfc.eventually_lt hpc
    change secant α β (S t)<gp α (S t)
    rw [hbase]
    exact hws
  have hwtEv : ∀ᶠ y in 𝓝 t,secant α β (S y)< -gp α y := by
    apply hfc.eventually_lt ((gp_deriv α t).continuousAt.neg)
    change secant α β (S t)< -gp α t
    rw [hbase]
    exact hwt
  have hdersLoc := eventually_eventually_nhds.mpr hders
  have hsecond : ∀ᶠ y in 𝓝 t, ∃ v : ℝ,v<0 ∧ HasDerivAt (deriv S) v y := by
    filter_upwards [hpos,hev,hsEq,hwsEv,hwtEv,hders,hdersLoc] with y hypos hy0 hyEq hyws hywt hyd hydloc
    obtain ⟨v,hv,hvd⟩ := active_boundary_second hβ hypos hy0 (rfl : S y=S y) hyEq hyws hywt hyd
    refine ⟨v,hv,hvd.congr_of_eventuallyEq ?_⟩
    filter_upwards [hydloc] with x hx
    exact hx.deriv
  have hboth : ∀ᶠ y in 𝓝 t, DifferentiableAt ℝ S y ∧ ∃ v : ℝ,v<0 ∧ HasDerivAt (deriv S) v y := by
    filter_upwards [hders,hsecond] with y hy hy'
    exact ⟨hy.differentiableAt,hy'⟩
  obtain ⟨ε,hε,hεB⟩ := Metric.mem_nhds_iff.mp hboth
  have hloc : ∀ y∈Set.Ioo (t-ε) (t+ε), DifferentiableAt ℝ S y ∧ ∃ v : ℝ,v<0 ∧ HasDerivAt (deriv S) v y := by
    intro y hy
    apply hεB
    rw [Metric.mem_ball,Real.dist_eq]
    exact abs_lt.mpr ⟨by linarith [hy.1],by linarith [hy.2]⟩
  refine ⟨S,hbase,hsEq,hS,?_,⟨q,hq,hqD⟩,ε,hε,?_⟩
  · have hfev : ∀ᶠ x in 𝓝 s, 0<x ∧ 0<deriv f x := by
      have hfcont := (secant_second α β s hs).continuousAt
      filter_upwards [Ioi_mem_nhds hs,hfcont.eventually (Ioi_mem_nhds hp)] with x hx hx'
      exact ⟨hx,by rw [(secant_derivative α β x hx).deriv]; exact hx'⟩
    obtain ⟨δ,hδ,hδB⟩ := Metric.mem_nhds_iff.mp hfev
    let U := Set.Ioo (s-δ) (s+δ)
    have hsU : s∈U := ⟨by linarith,by linarith⟩
    have hU : IsOpen U := isOpen_Ioo
    have hUprop : ∀ x∈U,0<x ∧ 0<deriv f x := by
      intro x hx
      apply hδB
      rw [Metric.mem_ball,Real.dist_eq]
      exact abs_lt.mpr ⟨by linarith [hx.1],by linarith [hx.2]⟩
    have hmono : StrictMonoOn f U := strictMonoOn_of_deriv_pos (convex_Ioo _ _)
      (fun x hx=>(secant_derivative α β x (hUprop x hx).1).continuousAt.continuousWithinAt)
      (fun x hx=>(hUprop x (interior_subset hx)).2)
    have he1 : ∀ᶠ p : ℝ×ℝ in 𝓝 (s,t),p.1∈U := continuous_fst.continuousAt.eventually (hU.mem_nhds hsU)
    have he2 : ∀ᶠ p : ℝ×ℝ in 𝓝 (s,t), S p.2∈U := by
      have hcont : ContinuousAt (fun p : ℝ×ℝ=>S p.2) (s,t)  := by simpa only [Function.comp_def] using hS.continuousAt.comp (continuous_snd.continuousAt (x:=(s,t)))
      apply hcont.eventually
      change U∈𝓝 (S t)
      rw [hbase]
      exact hU.mem_nhds hsU
    have he3 : ∀ᶠ p : ℝ×ℝ in 𝓝 (s,t),f (S p.2)=w p.2  := by
      have htend : Tendsto (Prod.snd : ℝ×ℝ→ℝ) (𝓝 (s,t)) (𝓝 t) := continuous_snd.continuousAt
      exact htend.eventually hsEq
    filter_upwards [he1,he2,he3] with p hp1 hp2 hp3
    change f p.1≤w p.2 ↔ p.1≤S p.2
    rw [←hp3]
    exact hmono.le_iff_le hp1 hp2
  · apply strictConcaveOn_of_deriv2_neg (convex_Ioo _ _) (fun y hy=>(hloc y hy).1.continuousAt.continuousWithinAt)
    intro y hy
    have hy' := interior_subset hy
    obtain ⟨v,hv,hvd⟩ := (hloc y hy').2
    simpa [hvd.deriv] using hv


end OffsetCurvature

#print axioms OffsetCurvature.g_pos
#print axioms OffsetCurvature.g_sq
#print axioms OffsetCurvature.g_abs_lt
#print axioms OffsetCurvature.gp_lt
#print axioms OffsetCurvature.gp_gt
#print axioms OffsetCurvature.g_deriv
#print axioms OffsetCurvature.gp_deriv
#print axioms OffsetCurvature.gpp_pos
#print axioms OffsetCurvature.p_params
#print axioms OffsetCurvature.secant_base_curvature
#print axioms OffsetCurvature.secant_mono_beta
#print axioms OffsetCurvature.ratio_shift_mono
#print axioms OffsetCurvature.generalized_secant_curvature
#print axioms OffsetCurvature.secant_derivative
#print axioms OffsetCurvature.boundaryValue_derivative
#print axioms OffsetCurvature.inverse_log_slope_bound
#print axioms OffsetCurvature.active_boundary_bracket
#print axioms OffsetCurvature.apex_left
#print axioms OffsetCurvature.apex_right
#print axioms OffsetCurvature.wedge_iff
#print axioms OffsetCurvature.strict_dual_positive
#print axioms OffsetCurvature.active_apex_center
#print axioms OffsetCurvature.fixed_constraint_iff
#print axioms OffsetCurvature.active_apex_formula
#print axioms OffsetCurvature.active_foot_slopes
#print axioms OffsetCurvature.extSecant_eq
#print axioms OffsetCurvature.extSecant_zero
#print axioms OffsetCurvature.g_continuous
#print axioms OffsetCurvature.extSecant_continuous
#print axioms OffsetCurvature.parallel_apex_formula
#print axioms OffsetCurvature.parallel_strict_slack
#print axioms OffsetCurvature.parallel_local_slack
#print axioms OffsetCurvature.secant_second
#print axioms OffsetCurvature.boundaryValue_second
#print axioms OffsetCurvature.active_boundary_second
#print axioms OffsetCurvature.secant_strict_derivative
#print axioms OffsetCurvature.local_active_branch
