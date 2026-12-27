import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.MeasureTheory.Integral.IntegralEqImproper
import Mathlib.Tactic
namespace EllipticType
open Set MeasureTheory Filter
open scoped Interval Topology

theorem const_Icc (f : ℝ → ℝ) (a b : ℝ) (hab : a≤b)
    (hc : ContinuousOn f (Icc a b))
    (hd : ∀ x∈Ioo a b, HasDerivAt f 0 x) : f a=f b := by
  rcases eq_or_lt_of_le hab with he|hlt
  · rw [he]
  · have hdif : DifferentiableOn ℝ f (Ioo a b) :=
      fun x hx => (hd x hx).differentiableAt.differentiableWithinAt
    obtain ⟨x,hx,he⟩ := exists_deriv_eq_slope f hlt hc hdif
    rw [(hd x hx).deriv] at he
    have hh := (div_eq_zero_iff.mp he.symm).resolve_right (sub_ne_zero.mpr hlt.ne')
    linarith

structure TypeODE where
  s : ℝ
  hs : 0<s
  f : ℝ → ℝ
  F : ℝ → ℝ
  f_cont : ContinuousOn f (Icc 0 s)
  F_cont : ContinuousOn F (Icc 0 s)
  f_pos : ∀ x∈Icc 0 s, 0<f x
  F_mono : MonotoneOn F (Icc 0 s)
  F_zero : F 0=0
  F_end : F s=1
  F_deriv : ∀ x∈Ioo 0 s, HasDerivAt F (f x) x
  f_deriv : ∀ x∈Ioo 0 s, HasDerivAt f (-f x*|F x-F (s-x)|) x

namespace TypeODE
noncomputable def mid (C : TypeODE) := C.s/2
noncomputable def m (C : TypeODE) := C.f C.mid
noncomputable def H (C : TypeODE) (t : ℝ) := C.F (C.s-t)-C.F t
noncomputable def D (C : TypeODE) (t : ℝ) := C.f t-C.f (C.s-t)
noncomputable def S (C : TypeODE) (t : ℝ) := C.f t+C.f (C.s-t)
noncomputable def P (C : TypeODE) (t : ℝ) := C.f t*C.f (C.s-t)

theorem mid_pos (C : TypeODE) : 0<C.mid := by
  unfold mid
  linarith [C.hs]
theorem mid_lt (C : TypeODE) : C.mid<C.s := by
  unfold mid
  linarith [C.hs]

theorem left_mem (C : TypeODE) {x : ℝ} (hx : x∈Icc 0 C.mid) : x∈Icc 0 C.s :=
  ⟨hx.1,hx.2.trans (mid_lt C).le⟩
theorem reflected_mem (C : TypeODE) {x : ℝ} (hx : x∈Icc 0 C.mid) : C.s-x∈Icc 0 C.s := by
  have h := left_mem C hx
  exact ⟨by linarith [h.2],by linarith [h.1]⟩

theorem left_open (C : TypeODE) {x : ℝ} (hx : x∈Ioo 0 C.mid) : x∈Ioo 0 C.s :=
  ⟨hx.1,hx.2.trans (mid_lt C)⟩
theorem reflected_open (C : TypeODE) {x : ℝ} (hx : x∈Ioo 0 C.mid) : C.s-x∈Ioo 0 C.s := by
  have h := left_open C hx
  exact ⟨by linarith [h.2],by linarith [h.1]⟩

theorem m_pos (C : TypeODE) : 0<C.m :=
  C.f_pos C.mid ⟨(mid_pos C).le,(mid_lt C).le⟩

theorem H_nonneg (C : TypeODE) {x : ℝ} (hx : x∈Icc 0 C.mid) : 0≤C.H x := by
  have hh : x≤C.s-x := by
    have := hx.2
    unfold mid at this
    linarith
  exact sub_nonneg.mpr (C.F_mono (left_mem C hx) (reflected_mem C hx) hh)

theorem H_zero (C : TypeODE) : C.H 0=1 := by simp [H,C.F_zero,C.F_end]
theorem reflect_mid (C : TypeODE) : C.s-C.mid=C.mid := by unfold mid; ring
theorem H_mid (C : TypeODE) : C.H C.mid=0 := by simp [H,reflect_mid]
theorem D_mid (C : TypeODE) : C.D C.mid=0 := by simp [D,reflect_mid]
theorem P_mid (C : TypeODE) : C.P C.mid=C.m^2 := by simp [P,reflect_mid,m,pow_two]

theorem reflect_deriv (C : TypeODE) (x : ℝ) :
    HasDerivAt (fun t : ℝ => C.s-t) (-1) x := by
  simpa using (hasDerivAt_id x).const_sub C.s

theorem H_deriv (C : TypeODE) (x : ℝ) (hx : x∈Ioo 0 C.mid) :
    HasDerivAt C.H (-C.S x) x := by
  have h1 := C.F_deriv (C.s-x) (reflected_open C hx)
  have h2 := C.F_deriv x (left_open C hx)
  have hh := (h1.comp x (reflect_deriv C x)).sub h2
  convert hh using 1
  dsimp [S]
  ring

theorem f_left_deriv (C : TypeODE) (x : ℝ) (hx : x∈Ioo 0 C.mid) :
    HasDerivAt C.f (-C.f x*C.H x) x := by
  have hn := H_nonneg C (Ioo_subset_Icc_self hx)
  have he : |C.F x-C.F (C.s-x)| = C.H x := by
    rw [abs_of_nonpos (by dsimp [H] at hn; linarith)]
    dsimp [H]
    ring
  simpa [he] using C.f_deriv x (left_open C hx)

theorem f_reflect_deriv (C : TypeODE) (x : ℝ) (hx : x∈Ioo 0 C.mid) :
    HasDerivAt (fun t => C.f (C.s-t)) (C.f (C.s-x)*C.H x) x := by
  have hn := H_nonneg C (Ioo_subset_Icc_self hx)
  have hh := C.f_deriv (C.s-x) (reflected_open C hx)
  have he : C.s-(C.s-x)=x := by ring
  rw [he] at hh
  change HasDerivAt C.f (-C.f (C.s-x)*|C.H x|) (C.s-x) at hh
  rw [abs_of_nonneg hn] at hh
  convert hh.comp x (reflect_deriv C x) using 1
  ring

theorem P_deriv_zero (C : TypeODE) (x : ℝ) (hx : x∈Ioo 0 C.mid) :
    HasDerivAt C.P 0 x := by
  have hh := (f_left_deriv C x hx).mul (f_reflect_deriv C x hx)
  convert hh using 1
  ring

theorem D_deriv (C : TypeODE) (x : ℝ) (hx : x∈Ioo 0 C.mid) :
    HasDerivAt C.D (-C.H x*C.S x) x := by
  have hh := (f_left_deriv C x hx).sub (f_reflect_deriv C x hx)
  convert hh using 1
  dsimp [S]
  ring

theorem f_cont_left (C : TypeODE) : ContinuousOn C.f (Icc 0 C.mid) :=
  C.f_cont.mono (fun _ hx => left_mem C hx)
theorem f_cont_reflect (C : TypeODE) : ContinuousOn (fun x => C.f (C.s-x)) (Icc 0 C.mid) :=
  C.f_cont.comp (by fun_prop) (fun _ hx => reflected_mem C hx)
theorem F_cont_left (C : TypeODE) : ContinuousOn C.F (Icc 0 C.mid) :=
  C.F_cont.mono (fun _ hx => left_mem C hx)
theorem F_cont_reflect (C : TypeODE) : ContinuousOn (fun x => C.F (C.s-x)) (Icc 0 C.mid) :=
  C.F_cont.comp (by fun_prop) (fun _ hx => reflected_mem C hx)

theorem H_cont (C : TypeODE) : ContinuousOn C.H (Icc 0 C.mid) :=
  (F_cont_reflect C).sub (F_cont_left C)

theorem P_invariant (C : TypeODE) (x : ℝ) (hx : x∈Icc 0 C.mid) : C.P x=C.m^2 := by
  have hc : ContinuousOn C.P (Icc 0 C.mid) := (f_cont_left C).mul (f_cont_reflect C)
  have hs : Icc x C.mid ⊆ Icc 0 C.mid := fun _ hy => ⟨hx.1.trans hy.1,hy.2⟩
  have he := const_Icc C.P x C.mid hx.2 (hc.mono hs)
    (fun t ht => P_deriv_zero C t ⟨hx.1.trans_lt ht.1,ht.2⟩)
  rw [P_mid] at he
  exact he

theorem D_invariant (C : TypeODE) (x : ℝ) (hx : x∈Icc 0 C.mid) : C.D x=(C.H x)^2/2 := by
  let f := fun x => C.D x-(C.H x)^2/2
  have hc : ContinuousOn f (Icc 0 C.mid) :=
    ((f_cont_left C).sub (f_cont_reflect C)).sub ((H_cont C).pow 2 |>.div_const 2)
  have hd (t : ℝ) (ht : t∈Ioo 0 C.mid) : HasDerivAt f 0 t := by
    have hh := (D_deriv C t ht).sub ((H_deriv C t ht).pow 2 |>.div_const 2)
    convert hh using 1
    ring
  have hs : Icc x C.mid ⊆ Icc 0 C.mid := fun _ hy => ⟨hx.1.trans hy.1,hy.2⟩
  have he := const_Icc f x C.mid hx.2 (hc.mono hs)
    (fun t ht => hd t ⟨hx.1.trans_lt ht.1,ht.2⟩)
  dsimp [f] at he
  rw [D_mid,H_mid] at he
  linarith

noncomputable def radicand (C : TypeODE) (u : ℝ) := u^4/4+4*C.m^2

theorem radicand_pos (C : TypeODE) (u : ℝ) : 0<C.radicand u := by
  unfold radicand
  have hm := m_pos C
  positivity

theorem S_formula (C : TypeODE) (x : ℝ) (hx : x∈Icc 0 C.mid) :
    C.S x=Real.sqrt (C.radicand (C.H x)) := by
  have hp := P_invariant C x hx
  have hd := D_invariant C x hx
  have he : (C.S x)^2=(C.D x)^2+4*C.P x := by dsimp [S,D,P]; ring
  rw [hd,hp] at he
  have heq : (C.S x)^2=C.radicand (C.H x) := by unfold radicand; nlinarith
  have hs : 0≤C.S x := by
    unfold S
    exact add_nonneg (C.f_pos x (left_mem C hx)).le (C.f_pos _ (reflected_mem C hx)).le
  rw [←heq,Real.sqrt_sq hs]

theorem density_formula (C : TypeODE) (x : ℝ) (hx : x∈Icc 0 C.mid) :
    C.f x=(Real.sqrt (C.radicand (C.H x))+(C.H x)^2/2)/2 ∧
    C.f (C.s-x)=(Real.sqrt (C.radicand (C.H x))-(C.H x)^2/2)/2 := by
  rw [←S_formula C x hx,←D_invariant C x hx]
  dsimp [S,D]
  constructor <;> ring

theorem elliptic_deriv (C : TypeODE) (x : ℝ) (hx : x∈Ioo 0 C.mid) :
    HasDerivAt C.H (-Real.sqrt (C.radicand (C.H x))) x := by
  rw [←S_formula C x (Ioo_subset_Icc_self hx)]
  exact H_deriv C x hx

theorem jump_half (C : TypeODE) : C.f 0-C.f C.s=1/2 := by
  have h := D_invariant C 0 ⟨le_rfl,(mid_pos C).le⟩
  simpa [D,H_zero] using h

noncomputable def kernel (C : TypeODE) (u : ℝ) := (Real.sqrt (C.radicand u))⁻¹
noncomputable def travel (C : TypeODE) (u : ℝ) := ∫ h in u..1, C.kernel h

theorem kernel_cont (C : TypeODE) : Continuous C.kernel := by
  have hc : Continuous (fun u : ℝ => C.radicand u) := by unfold radicand; fun_prop
  have hs := hc.sqrt
  exact hs.inv₀ (fun u => (Real.sqrt_pos.2 (radicand_pos C u)).ne')

theorem travel_deriv (C : TypeODE) (u : ℝ) :
    HasDerivAt C.travel (-C.kernel u) u := by
  exact intervalIntegral.integral_hasDerivAt_left ((kernel_cont C).intervalIntegrable _ _)
    (kernel_cont C).aestronglyMeasurable.stronglyMeasurableAtFilter (kernel_cont C).continuousAt

theorem travel_cont (C : TypeODE) : Continuous C.travel :=
  continuous_iff_continuousAt.mpr (fun u => (travel_deriv C u).continuousAt)

theorem separated_identity (C : TypeODE) (x : ℝ) (hx : x∈Icc 0 C.mid) :
    x=∫ h in C.H x..1, C.kernel h := by
  let f := fun x => C.travel (C.H x)-x
  have hc : ContinuousOn f (Icc 0 C.mid) :=
    ((travel_cont C).comp_continuousOn (H_cont C)).sub continuous_id.continuousOn
  have hd (t : ℝ) (ht : t∈Ioo 0 C.mid) : HasDerivAt f 0 t := by
    have hh := ((travel_deriv C (C.H t)).comp t (elliptic_deriv C t ht)).sub (hasDerivAt_id t)
    convert hh using 1
    unfold kernel
    have hn := (Real.sqrt_pos.2 (radicand_pos C (C.H t))).ne'
    field_simp
    norm_num
  have he := const_Icc f 0 x hx.1 (hc.mono (fun _ ht => ⟨ht.1,ht.2.trans hx.2⟩))
    (fun t ht => hd t ⟨ht.1,ht.2.trans_le hx.2⟩)
  dsimp [f] at he
  rw [H_zero] at he
  simp [travel] at he
  linarith

theorem length_identity (C : TypeODE) : C.s/2=∫ h in (0:ℝ)..1, C.kernel h := by
  have hh := separated_identity C C.mid ⟨(mid_pos C).le,le_rfl⟩
  rw [H_mid] at hh
  exact hh

end TypeODE

noncomputable def kernelM (m u : ℝ) := (Real.sqrt (u^4/4+4*m^2))⁻¹
noncomputable def lengthM (m : ℝ) := ∫ u in (0:ℝ)..1, kernelM m u
noncomputable def quarticKernel (u : ℝ) := (Real.sqrt (1+u^4))⁻¹

theorem kernelM_cont (m : ℝ) (hm : 0<m) : Continuous (kernelM m) := by
  have hc : Continuous (fun u : ℝ => u^4/4+4*m^2) := by fun_prop
  exact hc.sqrt.inv₀ (fun u => (Real.sqrt_pos.2 (by positivity : 0<u^4/4+4*m^2)).ne')

theorem kernelM_strict (m1 m2 u : ℝ) (h1 : 0<m1) (hlt : m1<m2) :
    kernelM m2 u<kernelM m1 u := by
  have h2 := h1.trans hlt
  have hd : u^4/4+4*m1^2<u^4/4+4*m2^2 := by nlinarith
  unfold kernelM
  exact (inv_lt_inv₀ (Real.sqrt_pos.2 (by positivity : 0<u^4/4+4*m2^2))
    (Real.sqrt_pos.2 (by positivity : 0<u^4/4+4*m1^2))).mpr (Real.sqrt_lt_sqrt (by positivity) hd)

theorem lengthM_strict (m1 m2 : ℝ) (h1 : 0<m1) (hlt : m1<m2) :
    lengthM m2<lengthM m1 := by
  unfold lengthM
  apply intervalIntegral.integral_lt_integral_of_continuousOn_of_le_of_exists_lt
    (by norm_num) (kernelM_cont m2 (h1.trans hlt)).continuousOn (kernelM_cont m1 h1).continuousOn
    (fun u _ => (kernelM_strict m1 m2 u h1 hlt).le)
  exact ⟨0,by simp,kernelM_strict m1 m2 0 h1 hlt⟩

theorem lengthM_unique (m1 m2 : ℝ) (h1 : 0<m1) (h2 : 0<m2)
    (he : lengthM m1=lengthM m2) : m1=m2 := by
  by_contra hne
  rcases lt_or_gt_of_ne hne with hh|hh
  · have := lengthM_strict m1 m2 h1 hh
    linarith
  · have := lengthM_strict m2 m1 h2 hh
    linarith

theorem kernel_scale (m u : ℝ) (hm : 0<m) :
    kernelM m (2*Real.sqrt m*u) = (2*m)⁻¹ * quarticKernel u := by
  have hs := Real.sq_sqrt hm.le
  have he : (2*Real.sqrt m*u)^4/4+4*m^2=4*m^2*(1+u^4) := by
    calc
      _ = 4*(Real.sqrt m ^ 2)^2*u^4+4*m^2 := by ring
      _ = _ := by rw [hs]; ring
  unfold kernelM quarticKernel
  rw [he,Real.sqrt_mul (by positivity : 0≤4*m^2)]
  have hh : Real.sqrt (4*m^2)=2*m := by
    rw [show 4*m^2=(2*m)^2 by ring,Real.sqrt_sq (by positivity)]
  rw [hh]
  field_simp

theorem scaled_length (m : ℝ) (hm : 0<m) :
    lengthM m = (Real.sqrt m)⁻¹*∫ u in (0:ℝ)..(1/(2*Real.sqrt m)), quarticKernel u := by
  let c := 2*Real.sqrt m
  have hc : 0<c := by dsimp [c]; positivity
  have hh := intervalIntegral.smul_integral_comp_mul_left (a := 0) (b := 1/c) (kernelM m) c
  have h1 : c*(1/c)=1 := by field_simp
  rw [mul_zero,h1] at hh
  change c * (∫ u in (0:ℝ)..1/c, kernelM m (c*u)) = lengthM m at hh
  have he : (fun u => kernelM m (c*u))=(fun u => (2*m)⁻¹*quarticKernel u) := by
    funext u
    exact kernel_scale m u hm
  rw [he,intervalIntegral.integral_const_mul] at hh
  rw [←hh]
  dsimp [c]
  have hs := Real.sq_sqrt hm.le
  have hsn := (Real.sqrt_pos.2 hm).ne'
  field_simp
  rw [hs]

theorem TypeODE.explicit_parameter (C : TypeODE) :
    C.s/2=(Real.sqrt C.m)⁻¹*∫ u in (0:ℝ)..(1/(2*Real.sqrt C.m)), quarticKernel u := by
  have he := TypeODE.length_identity C
  change C.s/2=lengthM C.m at he
  rw [he,scaled_length C.m (TypeODE.m_pos C)]
theorem quartic_cont : Continuous quarticKernel := by
  have hc : Continuous (fun u : ℝ => 1+u^4) := by fun_prop
  exact hc.sqrt.inv₀ (fun u => (Real.sqrt_pos.2 (by positivity : 0<1+u^4)).ne')

theorem quartic_integrable : IntegrableOn quarticKernel (Ioi 0) := by
  have hsmall : IntegrableOn quarticKernel (Ioc 0 1) :=
    (quartic_cont.intervalIntegrable 0 1).1
  have hbase := integrableOn_Ioi_rpow_of_lt (a := (-2:ℝ)) (c := (1:ℝ)) (by norm_num) (by norm_num)
  have htail : IntegrableOn quarticKernel (Ioi 1) := by
    apply hbase.mono' quartic_cont.aestronglyMeasurable
    filter_upwards [ae_restrict_mem measurableSet_Ioi] with x hx
    have hx0 : 0<x := by linarith [show (1:ℝ)<x from hx]
    have hsq : x^2≤Real.sqrt (1+x^4) := by
      have hh := Real.sqrt_le_sqrt (show x^4≤1+x^4 by linarith)
      rw [show x^4=(x^2)^2 by ring,Real.sqrt_sq (sq_nonneg x)] at hh
      simpa only [←pow_mul,show 2*2=4 by decide] using hh
    rw [Real.rpow_neg hx0.le,show (2:ℝ)=(2:ℕ) by norm_num,Real.rpow_natCast]
    rw [Real.norm_eq_abs,abs_of_nonneg (by unfold quarticKernel; positivity)]
    unfold quarticKernel
    exact inv_le_inv₀ (Real.sqrt_pos.2 (by positivity)) (sq_pos_of_pos hx0) |>.mpr hsq
  have he : Ioc (0:ℝ) 1 ∪ Ioi 1=Ioi 0 := by ext x; simp
  rw [←he]
  exact hsmall.union htail

noncomputable def I : ℝ := ∫ u in Ioi (0:ℝ), quarticKernel u

theorem m_tends_zero (C : ℕ → TypeODE) (hs : Tendsto (fun n => (C n).s) Filter.atTop Filter.atTop) :
    Tendsto (fun n => (C n).m) Filter.atTop (𝓝 0) := by
  refine tendsto_order.2 ⟨?_,?_⟩
  · intro a ha
    filter_upwards [] with n
    exact ha.trans (TypeODE.m_pos (C n))
  · intro a ha
    filter_upwards [hs.eventually_gt_atTop (2*lengthM a)] with n hn
    have he := TypeODE.length_identity (C n)
    change (C n).s/2=lengthM (C n).m at he
    by_contra! hbad
    rcases eq_or_lt_of_le hbad with h|h
    · rw [←h] at he
      linarith
    · have hh := lengthM_strict a (C n).m ha h
      linarith

theorem asymptotic_constant (C : ℕ → TypeODE) (hs : Tendsto (fun n => (C n).s) Filter.atTop Filter.atTop) :
    Tendsto (fun n => (C n).s^2*(C n).m) Filter.atTop (𝓝 (4*I^2)) := by
  have hm := m_tends_zero C hs
  have hsq : Tendsto (fun n => Real.sqrt (C n).m) Filter.atTop (𝓝 0) := by
    simpa using (Real.continuous_sqrt.continuousAt (x := 0)).tendsto.comp hm
  have hden : Tendsto (fun n => 2*Real.sqrt (C n).m) Filter.atTop (𝓝 0) := by
    simpa using hsq.const_mul 2
  have hden' : Tendsto (fun n => 2*Real.sqrt (C n).m) Filter.atTop (𝓝[>] (0:ℝ)) := by
    apply tendsto_nhdsWithin_iff.mpr
    refine ⟨hden,?_⟩
    filter_upwards [] with n
    have h := TypeODE.m_pos (C n)
    exact mul_pos (by norm_num) (Real.sqrt_pos.2 h)
  have hx : Tendsto (fun n => 1/(2*Real.sqrt (C n).m)) Filter.atTop Filter.atTop := by
    simpa only [one_div,Function.comp_apply] using tendsto_inv_nhdsGT_zero.comp hden'
  have hi := intervalIntegral_tendsto_integral_Ioi (a := 0) quartic_integrable hx
  have hprod : Tendsto (fun n => (C n).s * Real.sqrt (C n).m) Filter.atTop (𝓝 (2*I)) := by
    have hh := hi.const_mul 2
    change Tendsto (fun n => 2*(∫ u in (0:ℝ)..1/(2*Real.sqrt (C n).m), quarticKernel u))
      Filter.atTop (𝓝 (2*I)) at hh
    apply hh.congr
    intro n
    have he := TypeODE.explicit_parameter (C n)
    have hn := (Real.sqrt_pos.2 (TypeODE.m_pos (C n))).ne'
    field_simp at he
    linarith
  have hsq' := hprod.pow 2
  have he : (fun n => ((C n).s * Real.sqrt (C n).m)^2) = fun n => (C n).s^2*(C n).m := by
    funext n
    rw [mul_pow,Real.sq_sqrt (TypeODE.m_pos (C n)).le]
  rw [he] at hsq'
  simpa only [show (2*I)^2=4*I^2 by ring] using hsq'

theorem corrected_log_integral (s : ℝ) (hs : 0<s) :
    (∫ t in (0:ℝ)..s/2, (2/(2+t)-2/(2+s/2))) =
      2*Real.log (1+s/4)-2*s/(s+4) := by
  let F := fun t : ℝ => 2*Real.log (2+t)-2*t/(2+s/2)
  let f := fun t : ℝ => 2/(2+t)-2/(2+s/2)
  have hmid : 0≤s/2 := by linarith
  have hd : ∀ t∈uIcc 0 (s/2), HasDerivAt F (f t) t := by
    intro t ht
    rw [uIcc_of_le hmid] at ht
    have hz : 0<2+t := by linarith [ht.1]
    have hlog := ((hasDerivAt_id t).const_add 2).log hz.ne'
    have hl := ((hasDerivAt_id t).const_mul 2).div_const (2+s/2)
    have hh := (hlog.const_mul 2).sub hl
    convert hh using 1
    dsimp [f]
    ring
  have hc : ContinuousOn f (uIcc 0 (s/2)) := by
    apply ContinuousOn.sub
    · apply continuousOn_const.div (by fun_prop)
      intro t ht
      rw [uIcc_of_le hmid] at ht
      linarith [ht.1]
    · exact continuousOn_const
  have he := intervalIntegral.integral_eq_sub_of_hasDerivAt hd hc.intervalIntegrable
  change (∫ t in (0:ℝ)..s/2, (2/(2+t)-2/(2+s/2))) = _ at he
  rw [he]
  dsimp [F]
  have hp : 0<1+s/4 := by linarith
  rw [show 2+s/2=2*(1+s/4) by ring, Real.log_mul (by norm_num : (2:ℝ)≠0) hp.ne']
  have hn : s+4≠0 := by linarith
  field_simp
  ring

end EllipticType

#print axioms EllipticType.const_Icc
#print axioms EllipticType.TypeODE
#print axioms EllipticType.TypeODE.mid
#print axioms EllipticType.TypeODE.m
#print axioms EllipticType.TypeODE.H
#print axioms EllipticType.TypeODE.D
#print axioms EllipticType.TypeODE.S
#print axioms EllipticType.TypeODE.P
#print axioms EllipticType.TypeODE.mid_pos
#print axioms EllipticType.TypeODE.mid_lt
#print axioms EllipticType.TypeODE.left_mem
#print axioms EllipticType.TypeODE.reflected_mem
#print axioms EllipticType.TypeODE.left_open
#print axioms EllipticType.TypeODE.reflected_open
#print axioms EllipticType.TypeODE.m_pos
#print axioms EllipticType.TypeODE.H_nonneg
#print axioms EllipticType.TypeODE.H_zero
#print axioms EllipticType.TypeODE.reflect_mid
#print axioms EllipticType.TypeODE.H_mid
#print axioms EllipticType.TypeODE.D_mid
#print axioms EllipticType.TypeODE.P_mid
#print axioms EllipticType.TypeODE.reflect_deriv
#print axioms EllipticType.TypeODE.H_deriv
#print axioms EllipticType.TypeODE.f_left_deriv
#print axioms EllipticType.TypeODE.f_reflect_deriv
#print axioms EllipticType.TypeODE.P_deriv_zero
#print axioms EllipticType.TypeODE.D_deriv
#print axioms EllipticType.TypeODE.f_cont_left
#print axioms EllipticType.TypeODE.f_cont_reflect
#print axioms EllipticType.TypeODE.F_cont_left
#print axioms EllipticType.TypeODE.F_cont_reflect
#print axioms EllipticType.TypeODE.H_cont
#print axioms EllipticType.TypeODE.P_invariant
#print axioms EllipticType.TypeODE.D_invariant
#print axioms EllipticType.TypeODE.radicand
#print axioms EllipticType.TypeODE.radicand_pos
#print axioms EllipticType.TypeODE.S_formula
#print axioms EllipticType.TypeODE.density_formula
#print axioms EllipticType.TypeODE.elliptic_deriv
#print axioms EllipticType.TypeODE.jump_half
#print axioms EllipticType.TypeODE.kernel
#print axioms EllipticType.TypeODE.travel
#print axioms EllipticType.TypeODE.kernel_cont
#print axioms EllipticType.TypeODE.travel_deriv
#print axioms EllipticType.TypeODE.travel_cont
#print axioms EllipticType.TypeODE.separated_identity
#print axioms EllipticType.TypeODE.length_identity
#print axioms EllipticType.kernelM
#print axioms EllipticType.lengthM
#print axioms EllipticType.quarticKernel
#print axioms EllipticType.kernelM_cont
#print axioms EllipticType.kernelM_strict
#print axioms EllipticType.lengthM_strict
#print axioms EllipticType.lengthM_unique
#print axioms EllipticType.kernel_scale
#print axioms EllipticType.scaled_length
#print axioms EllipticType.TypeODE.explicit_parameter
#print axioms EllipticType.quartic_cont
#print axioms EllipticType.quartic_integrable
#print axioms EllipticType.I
#print axioms EllipticType.m_tends_zero
#print axioms EllipticType.asymptotic_constant
#print axioms EllipticType.corrected_log_integral
