import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.MeasureTheory.Integral.IntegralEqImproper
import Mathlib.Tactic
namespace GeneralType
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
  q : ℝ → ℝ
  prim : ℝ → ℝ
  prim_cont : Continuous prim
  prim_zero : prim 0=0
  prim_deriv : ∀ h∈Ioo 0 1, HasDerivAt prim (q h) h
  f_cont : ContinuousOn f (Icc 0 s)
  F_cont : ContinuousOn F (Icc 0 s)
  f_pos : ∀ x∈Icc 0 s, 0<f x
  F_mono : MonotoneOn F (Icc 0 s)
  F_zero : F 0=0
  F_end : F s=1
  F_deriv : ∀ x∈Ioo 0 s, HasDerivAt F (f x) x
  f_deriv : ∀ x∈Ioo 0 s, HasDerivAt f (-f x*q |F x-F (s-x)|) x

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
    HasDerivAt C.f (-C.f x*C.q (C.H x)) x := by
  have hn := H_nonneg C (Ioo_subset_Icc_self hx)
  have he : |C.F x-C.F (C.s-x)| = C.H x := by
    rw [abs_of_nonpos (by dsimp [H] at hn; linarith)]
    dsimp [H]
    ring
  simpa [he] using C.f_deriv x (left_open C hx)

theorem f_reflect_deriv (C : TypeODE) (x : ℝ) (hx : x∈Ioo 0 C.mid) :
    HasDerivAt (fun t => C.f (C.s-t)) (C.f (C.s-x)*C.q (C.H x)) x := by
  have hn := H_nonneg C (Ioo_subset_Icc_self hx)
  have hh := C.f_deriv (C.s-x) (reflected_open C hx)
  have he : C.s-(C.s-x)=x := by ring
  rw [he] at hh
  change HasDerivAt C.f (-C.f (C.s-x)*C.q |C.H x|) (C.s-x) at hh
  rw [abs_of_nonneg hn] at hh
  convert hh.comp x (reflect_deriv C x) using 1
  ring

theorem P_deriv_zero (C : TypeODE) (x : ℝ) (hx : x∈Ioo 0 C.mid) :
    HasDerivAt C.P 0 x := by
  have hh := (f_left_deriv C x hx).mul (f_reflect_deriv C x hx)
  convert hh using 1
  ring

theorem D_deriv (C : TypeODE) (x : ℝ) (hx : x∈Ioo 0 C.mid) :
    HasDerivAt C.D (-C.q (C.H x)*C.S x) x := by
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

theorem F_strict (C : TypeODE) : StrictMonoOn C.F (Icc 0 C.s) :=
  strictMonoOn_of_deriv_pos (convex_Icc 0 C.s) C.F_cont (fun x hx => by
    rw [interior_Icc] at hx
    rw [(C.F_deriv x hx).deriv]
    exact C.f_pos x (Ioo_subset_Icc_self hx))

theorem H_open (C : TypeODE) (x : ℝ) (hx : x∈Ioo 0 C.mid) : C.H x∈Ioo 0 1 := by
  have hxc := Ioo_subset_Icc_self hx
  have hlt : x<C.s-x := by
    have hh := hx.2
    unfold mid at hh
    linarith
  have hpos := F_strict C (left_mem C hxc) (reflected_mem C hxc) hlt
  have hf0 := F_strict C (show (0:ℝ)∈Icc 0 C.s from ⟨le_rfl,C.hs.le⟩) (left_mem C hxc) hx.1
  have hf1 := C.F_mono (reflected_mem C hxc) (show C.s∈Icc 0 C.s from ⟨C.hs.le,le_rfl⟩)
    (by linarith [hx.1] : C.s-x≤C.s)
  rw [C.F_zero] at hf0
  rw [C.F_end] at hf1
  unfold H
  exact ⟨by linarith,by linarith⟩

theorem D_invariant (C : TypeODE) (x : ℝ) (hx : x∈Icc 0 C.mid) : C.D x=C.prim (C.H x) := by
  let f := fun x => C.D x-C.prim (C.H x)
  have hc : ContinuousOn f (Icc 0 C.mid) :=
    ((f_cont_left C).sub (f_cont_reflect C)).sub (C.prim_cont.comp_continuousOn (H_cont C))
  have hd (t : ℝ) (ht : t∈Ioo 0 C.mid) : HasDerivAt f 0 t := by
    have hh := (D_deriv C t ht).sub ((C.prim_deriv (C.H t) (H_open C t ht)).comp t (H_deriv C t ht))
    convert hh using 1
    ring
  have hs : Icc x C.mid ⊆ Icc 0 C.mid := fun _ hy => ⟨hx.1.trans hy.1,hy.2⟩
  have he := const_Icc f x C.mid hx.2 (hc.mono hs)
    (fun t ht => hd t ⟨hx.1.trans_lt ht.1,ht.2⟩)
  dsimp [f] at he
  rw [D_mid,H_mid,C.prim_zero] at he
  linarith

noncomputable def radicand (C : TypeODE) (u : ℝ) := (C.prim u)^2+4*C.m^2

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
    C.f x=(Real.sqrt (C.radicand (C.H x))+C.prim (C.H x))/2 ∧
    C.f (C.s-x)=(Real.sqrt (C.radicand (C.H x))-C.prim (C.H x))/2 := by
  rw [←S_formula C x hx,←D_invariant C x hx]
  dsimp [S,D]
  constructor <;> ring

theorem elliptic_deriv (C : TypeODE) (x : ℝ) (hx : x∈Ioo 0 C.mid) :
    HasDerivAt C.H (-Real.sqrt (C.radicand (C.H x))) x := by
  rw [←S_formula C x (Ioo_subset_Icc_self hx)]
  exact H_deriv C x hx

theorem jump_prim (C : TypeODE) : C.f 0-C.f C.s=C.prim 1 := by
  have h := D_invariant C 0 ⟨le_rfl,(mid_pos C).le⟩
  simpa [D,H_zero] using h

noncomputable def kernel (C : TypeODE) (u : ℝ) := (Real.sqrt (C.radicand u))⁻¹
noncomputable def travel (C : TypeODE) (u : ℝ) := ∫ h in u..1, C.kernel h

theorem kernel_cont (C : TypeODE) : Continuous C.kernel := by
  have hc : Continuous (fun u : ℝ => C.radicand u) := by unfold radicand; exact (C.prim_cont.pow 2).add continuous_const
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

noncomputable def kernel (D : ℝ → ℝ) (m u : ℝ) :=
  (Real.sqrt ((D u)^2+4*m^2))⁻¹
noncomputable def length (D : ℝ → ℝ) (m : ℝ) :=
  ∫ u in (0:ℝ)..1, kernel D m u

theorem kernel_cont (D : ℝ → ℝ) (hc : Continuous D) (m : ℝ) (hm : 0<m) :
    Continuous (kernel D m) := by
  have hcont : Continuous (fun u => (D u)^2+4*m^2) := (hc.pow 2).add continuous_const
  exact hcont.sqrt.inv₀ (fun u => (Real.sqrt_pos.2 (by positivity : 0<(D u)^2+4*m^2)).ne')

theorem kernel_strict (D : ℝ → ℝ) (m1 m2 u : ℝ) (hm1 : 0<m1) (hlt : m1<m2) :
    kernel D m2 u<kernel D m1 u := by
  have hm2 := hm1.trans hlt
  have h : (D u)^2+4*m1^2<(D u)^2+4*m2^2 := by nlinarith
  unfold kernel
  exact (inv_lt_inv₀ (Real.sqrt_pos.2 (by positivity : 0<(D u)^2+4*m2^2))
    (Real.sqrt_pos.2 (by positivity : 0<(D u)^2+4*m1^2))).mpr (Real.sqrt_lt_sqrt (by positivity) h)

theorem length_strict (D : ℝ → ℝ) (hc : Continuous D) (m1 m2 : ℝ) (hm1 : 0<m1) (hlt : m1<m2) :
    length D m2<length D m1 := by
  unfold length
  apply intervalIntegral.integral_lt_integral_of_continuousOn_of_le_of_exists_lt
    (by norm_num) (kernel_cont D hc m2 (hm1.trans hlt)).continuousOn
    (kernel_cont D hc m1 hm1).continuousOn
    (fun u _ => (kernel_strict D m1 m2 u hm1 hlt).le)
  exact ⟨0,by simp,kernel_strict D m1 m2 0 hm1 hlt⟩

theorem length_unique (D : ℝ → ℝ) (hc : Continuous D) (m1 m2 : ℝ)
    (hm1 : 0<m1) (hm2 : 0<m2) (he : length D m1=length D m2) : m1=m2 := by
  by_contra hne
  rcases lt_or_gt_of_ne hne with hh|hh
  · have := length_strict D hc m1 m2 hm1 hh
    linarith
  · have := length_strict D hc m2 m1 hm2 hh
    linarith

theorem length_cont (D : ℝ → ℝ) (hc : Continuous D) : ContinuousOn (length D) (Ioi 0) := by
  intro a ha
  have ha0 : 0<a := ha
  let f : ℝ → ℝ → ℝ := fun m u => kernel D (max m (a/2)) u
  have hJ : Continuous (fun p : ℝ × ℝ => (D p.2)^2+4*(max p.1 (a/2))^2) := by fun_prop
  have hK : Continuous f.uncurry := by
    apply hJ.sqrt.inv₀
    intro p
    have hm : 0<max p.1 (a/2) := (show 0<a/2 by linarith).trans_le (le_max_right _ _)
    exact (Real.sqrt_pos.2 (by positivity : 0<(D p.2)^2+4*(max p.1 (a/2))^2)).ne'
  have hcont := continuous_parametric_integral_of_continuous (μ := volume) hK
    (isCompact_Icc (a := (0:ℝ)) (b := 1))
  have he : (fun m => ∫ u in Icc (0:ℝ) 1, f m u) =ᶠ[𝓝 a] length D := by
    filter_upwards [Ioi_mem_nhds (show a/2<a by linarith)] with m hm
    have hm' : a/2≤m := le_of_lt hm
    change (∫ u in Icc (0:ℝ) 1, kernel D (max m (a/2)) u)=length D m
    rw [max_eq_left hm',length,intervalIntegral.integral_of_le (by norm_num),integral_Icc_eq_integral_Ioc]
  exact (hcont.continuousAt.congr he).continuousWithinAt

theorem length_upper (D : ℝ → ℝ) (hc : Continuous D) (m : ℝ) (hm : 0<m) :
    length D m≤1/(2*m) := by
  have hbound (u : ℝ) : kernel D m u≤1/(2*m) := by
    have hs : 2*m≤Real.sqrt ((D u)^2+4*m^2) := by
      have h := Real.sqrt_le_sqrt (show (2*m)^2≤(D u)^2+4*m^2 by nlinarith [sq_nonneg (D u)])
      rwa [Real.sqrt_sq (by positivity)] at h
    unfold kernel
    rw [one_div]
    exact (inv_le_inv₀ (Real.sqrt_pos.2 (by positivity : 0<(D u)^2+4*m^2)) (by positivity)).mpr hs
  unfold length
  calc
    _ ≤ ∫ _ in (0:ℝ)..1, 1/(2*m) := intervalIntegral.integral_mono_on (by norm_num)
      ((kernel_cont D hc m hm).intervalIntegrable _ _) (intervalIntegrable_const)
      (fun x _ => hbound x)
    _ = _ := by simp

theorem length_lower_log (D : ℝ → ℝ) (hc : Continuous D)
    (hD : ∀ u∈Icc 0 1, 0≤D u ∧ D u≤u)
    (m δ : ℝ) (hm : 0<m) (hδ : 0<δ) (hδ1 : δ≤1) (hmδ : 2*m≤δ) :
    -Real.log δ/2 ≤ length D m := by
  have hl (u : ℝ) (hu : u∈Icc δ 1) :
      1/(2*u)≤kernel D m u := by
    have hu0 := hδ.trans_le hu.1
    have hDu := hD u ⟨hu0.le,hu.2⟩
    have hs : Real.sqrt ((D u)^2+4*m^2)≤2*u := by
      have hh : (D u)^2+4*m^2≤(2*u)^2 := by
        have h1 : (D u)^2≤u^2 := by nlinarith [mul_nonneg (sub_nonneg.mpr hDu.2) (add_nonneg hu0.le hDu.1)]
        have h2 : 4*m^2≤u^2 := by nlinarith [mul_nonneg (show 0≤u-2*m by linarith [hu.1]) (show 0≤u+2*m by positivity)]
        nlinarith [sq_nonneg u]
      have hh' := Real.sqrt_le_sqrt hh
      rwa [Real.sqrt_sq (by positivity : 0≤2*u)] at hh'
    unfold kernel
    rw [one_div]
    exact (inv_le_inv₀ (by positivity : 0<2*u)
      (Real.sqrt_pos.2 (by positivity : 0<(D u)^2+4*m^2))).mpr hs
  have hlog : (∫ u in δ..1, 1/(2*u)) = -Real.log δ/2 := by
    have hd : ∀ u∈uIcc δ 1, HasDerivAt (fun u => Real.log u/2) (1/(2*u)) u := by
      intro u hu
      rw [uIcc_of_le hδ1] at hu
      have hu0 := hδ.trans_le hu.1
      convert (Real.hasDerivAt_log hu0.ne').div_const 2 using 1
      ring
    have hcont : ContinuousOn (fun u : ℝ => 1/(2*u)) (uIcc δ 1) := by
      apply continuousOn_const.div (by fun_prop)
      intro u hu
      rw [uIcc_of_le hδ1] at hu
      have := hδ.trans_le hu.1
      positivity
    rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hd hcont.intervalIntegrable]
    simp
    ring
  have hle := intervalIntegral.integral_mono_on hδ1
    (show IntervalIntegrable (fun u : ℝ => 1/(2*u)) volume δ 1 from
      (continuousOn_const.div (by fun_prop : ContinuousOn (fun u : ℝ => 2*u) (uIcc δ 1))
        (fun u hu => by rw [uIcc_of_le hδ1] at hu; have := hδ.trans_le hu.1; positivity)).intervalIntegrable)
    ((kernel_cont D hc m hm).intervalIntegrable δ 1) hl
  have hnon : 0≤∫ u in (0:ℝ)..δ, kernel D m u := intervalIntegral.integral_nonneg hδ.le
    (fun u _ => by unfold kernel; positivity)
  unfold length
  have hadd := intervalIntegral.integral_add_adjacent_intervals (μ := volume)
    ((kernel_cont D hc m hm).intervalIntegrable 0 δ)
    ((kernel_cont D hc m hm).intervalIntegrable δ 1)
  rw [hlog] at hle
  linarith

theorem inverse_exists_unique (D : ℝ → ℝ) (hc : Continuous D)
    (hD : ∀ u∈Icc 0 1, 0≤D u ∧ D u≤u)
    (s : ℝ) (hs : 0<s) : ∃! m : ℝ, 0<m ∧ length D m=s/2 := by
  let δ := Real.exp (-s-1)
  let a := δ/2
  let b := a+1/s+1
  have hδ : 0<δ := Real.exp_pos _
  have hδ1 : δ≤1 := by dsimp [δ]; exact Real.exp_le_one_iff.mpr (by linarith)
  have ha : 0<a := by dsimp [a]; positivity
  have hb : a<b := by dsimp [b]; linarith [one_div_pos.mpr hs]
  have hb0 := ha.trans hb
  have hlo := length_lower_log D hc hD a δ ha hδ hδ1 (by dsimp [a]; linarith)
  have hlog : Real.log δ=-s-1 := Real.log_exp _
  rw [hlog] at hlo
  have hhi := length_upper D hc b hb0
  have hbs : 1/s<b := by dsimp [b]; linarith
  have hup : 1/(2*b)<s/2 := by
    apply (div_lt_iff₀ (show 0<2*b by positivity)).mpr
    have hh := (div_lt_iff₀ hs).mp hbs
    nlinarith
  have hcont : ContinuousOn (length D) (Icc a b) :=
    (length_cont D hc).mono (fun _ ht => ha.trans_le ht.1)
  have hmem : s/2∈Icc (length D b) (length D a) := ⟨by linarith,by linarith⟩
  obtain ⟨m,hm,he⟩ := intermediate_value_Icc' hb.le hcont hmem
  have hm0 := ha.trans_le hm.1
  refine ⟨m,⟨hm0,he⟩,?_⟩
  intro y hy
  exact length_unique D hc y m hy.1 hm0 (hy.2.trans he.symm)

theorem TypeODE.general_parameter (C : TypeODE) :
    C.s/2=length C.prim C.m := C.length_identity

noncomputable def pgfPrim (G : ℝ → ℝ) (h : ℝ) := G (1-h)-1+h
noncomputable def pgfQ (Gprime : ℝ → ℝ) (h : ℝ) := 1-Gprime (1-h)

theorem pgfPrim_cont (G : ℝ → ℝ) (hc : Continuous G) : Continuous (pgfPrim G) := by
  unfold pgfPrim
  fun_prop

theorem pgfPrim_deriv (G Gprime : ℝ → ℝ)
    (hd : ∀ z∈Ioo 0 1, HasDerivAt G (Gprime z) z)
    (h : ℝ) (hh : h∈Ioo 0 1) : HasDerivAt (pgfPrim G) (pgfQ Gprime h) h := by
  have hz : 1-h∈Ioo (0:ℝ) 1 := ⟨by linarith [hh.2],by linarith [hh.1]⟩
  have hlin : HasDerivAt (fun x : ℝ => 1-x) (-1) h := (hasDerivAt_id h).const_sub 1
  have he := (((hd (1-h) hz).comp h hlin).sub_const 1).add (hasDerivAt_id h)
  convert he using 1
  dsimp [pgfQ]
  ring

theorem pgfPrim_bounds (G Gprime : ℝ → ℝ) (hc : Continuous G) (h1 : G 1=1)
    (hd : ∀ z∈Ioo 0 1, HasDerivAt G (Gprime z) z)
    (hb : ∀ z∈Ioo 0 1, 0≤Gprime z ∧ Gprime z≤1) :
    ∀ h∈Icc 0 1, 0≤pgfPrim G h ∧ pgfPrim G h≤h := by
  have hm : MonotoneOn G (Icc 0 1) := monotoneOn_of_deriv_nonneg (convex_Icc 0 1)
    hc.continuousOn (fun x hx => by rw [interior_Icc] at hx; exact (hd x hx).differentiableAt.differentiableWithinAt)
    (fun x hx => by rw [interior_Icc] at hx; rw [(hd x hx).deriv]; exact (hb x hx).1)
  have hp : MonotoneOn (pgfPrim G) (Icc 0 1) := monotoneOn_of_deriv_nonneg (convex_Icc 0 1)
    (pgfPrim_cont G hc).continuousOn (fun x hx => by
      rw [interior_Icc] at hx
      exact (pgfPrim_deriv G Gprime hd x hx).differentiableAt.differentiableWithinAt)
    (fun x hx => by
      rw [interior_Icc] at hx
      rw [(pgfPrim_deriv G Gprime hd x hx).deriv]
      have hz : 1-x∈Ioo (0:ℝ) 1 := ⟨by linarith [hx.2],by linarith [hx.1]⟩
      exact sub_nonneg.mpr (hb _ hz).2)
  intro h hh
  have hlow := hp (show (0:ℝ)∈Icc 0 1 from by simp) hh hh.1
  have hu : 1-h∈Icc (0:ℝ) 1 := ⟨by linarith [hh.2],by linarith [hh.1]⟩
  have hhigh := hm hu (show (1:ℝ)∈Icc 0 1 from by simp) hu.2
  rw [h1] at hhigh
  have hz : pgfPrim G 0=0 := by simp [pgfPrim,h1]
  rw [hz] at hlow
  unfold pgfPrim at *
  exact ⟨hlow,by linarith⟩

noncomputable def ofPGF (s : ℝ) (hs : 0<s) (f F G Gprime : ℝ → ℝ)
    (hcG : Continuous G) (hG1 : G 1=1)
    (hGd : ∀ z∈Ioo 0 1, HasDerivAt G (Gprime z) z)
    (hfcont : ContinuousOn f (Icc 0 s)) (hFcont : ContinuousOn F (Icc 0 s))
    (hfpos : ∀ x∈Icc 0 s, 0<f x) (hFmono : MonotoneOn F (Icc 0 s))
    (hF0 : F 0=0) (hFs : F s=1)
    (hFd : ∀ x∈Ioo 0 s, HasDerivAt F (f x) x)
    (hfd : ∀ x∈Ioo 0 s, HasDerivAt f (-f x*pgfQ Gprime |F x-F (s-x)|) x) : TypeODE where
  s := s
  hs := hs
  f := f
  F := F
  q := pgfQ Gprime
  prim := pgfPrim G
  prim_cont := pgfPrim_cont G hcG
  prim_zero := by simp [pgfPrim,hG1]
  prim_deriv h hh := pgfPrim_deriv G Gprime hGd h hh
  f_cont := hfcont
  F_cont := hFcont
  f_pos := hfpos
  F_mono := hFmono
  F_zero := hF0
  F_end := hFs
  F_deriv := hFd
  f_deriv := hfd

theorem pgf_inverse (G Gprime : ℝ → ℝ) (hc : Continuous G) (h1 : G 1=1)
    (hd : ∀ z∈Ioo 0 1, HasDerivAt G (Gprime z) z)
    (hb : ∀ z∈Ioo 0 1, 0≤Gprime z ∧ Gprime z≤1)
    (s : ℝ) (hs : 0<s) : ∃! m : ℝ, 0<m ∧ length (pgfPrim G) m=s/2 :=
  inverse_exists_unique _ (pgfPrim_cont G hc) (pgfPrim_bounds G Gprime hc h1 hd hb) s hs

noncomputable def quarticKernel (u : ℝ) := (Real.sqrt (1+u^4))⁻¹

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


noncomputable def rescaledKernel (D : ℝ→ℝ) (c δ u : ℝ) :=
  (Real.sqrt (1+(D (δ*u)/(c*δ^2))^2))⁻¹
noncomputable def truncatedKernel (D : ℝ→ℝ) (c δ u : ℝ) :=
  if u≤1/δ then rescaledKernel D c δ u else 0

theorem rescaled_cont (D : ℝ→ℝ) (hcD : Continuous D) (c δ : ℝ) :
    Continuous (rescaledKernel D c δ) := by
  have h : Continuous (fun u => 1+(D (δ*u)/(c*δ^2))^2) := by fun_prop
  exact h.sqrt.inv₀ (fun u => (Real.sqrt_pos.2 (by positivity : 0<1+(D (δ*u)/(c*δ^2))^2)).ne')

theorem rescaled_eq (D : ℝ→ℝ) (c δ u : ℝ) (hc : 0<c) (hδ : 0<δ) :
    kernel D (c*δ^2/2) (δ*u) = (c*δ^2)⁻¹*rescaledKernel D c δ u := by
  have hcd : 0<c*δ^2 := by positivity
  have he : (D (δ*u))^2+4*(c*δ^2/2)^2 =
      (c*δ^2)^2*(1+(D (δ*u)/(c*δ^2))^2) := by field_simp; ring
  unfold kernel rescaledKernel
  rw [he,Real.sqrt_mul (sq_nonneg _),Real.sqrt_sq hcd.le]
  field_simp

theorem length_rescale (D : ℝ→ℝ) (c δ : ℝ) (hc : 0<c) (hδ : 0<δ) :
    c*δ*length D (c*δ^2/2) = ∫ u in (0:ℝ)..1/δ, rescaledKernel D c δ u := by
  have hh := intervalIntegral.smul_integral_comp_mul_left (a := 0) (b := 1/δ)
    (kernel D (c*δ^2/2)) δ
  rw [mul_zero,show δ*(1/δ)=1 by field_simp] at hh
  change δ*(∫ u in (0:ℝ)..1/δ, kernel D (c*δ^2/2) (δ*u)) = length D (c*δ^2/2) at hh
  have he : (fun u => kernel D (c*δ^2/2) (δ*u)) =
      fun u => (c*δ^2)⁻¹*rescaledKernel D c δ u := by funext u; exact rescaled_eq D c δ u hc hδ
  rw [he,intervalIntegral.integral_const_mul] at hh
  rw [←hh]
  field_simp

theorem truncated_integral (D : ℝ→ℝ) (c δ : ℝ) (hδ : 0<δ) :
    (∫ u in Ioi (0:ℝ), truncatedKernel D c δ u) =
      ∫ u in (0:ℝ)..1/δ, rescaledKernel D c δ u := by
  rw [intervalIntegral.integral_of_le (by positivity : 0≤1/δ)]
  have he : truncatedKernel D c δ = (Iic (1/δ)).indicator (rescaledKernel D c δ) := by
    funext u
    by_cases hu : u≤1/δ
    · rw [truncatedKernel,if_pos hu,Set.indicator_of_mem (show u∈Iic (1/δ) from hu)]
    · rw [truncatedKernel,if_neg hu,Set.indicator_of_notMem (show u∉Iic (1/δ) from hu)]
  rw [he,integral_indicator measurableSet_Iic]
  rw [Measure.restrict_restrict measurableSet_Iic]
  have he' : Iic (1/δ) ∩ Ioi (0:ℝ)=Ioc 0 (1/δ) := by ext u; simp only [mem_inter_iff,mem_Iic,mem_Ioi,mem_Ioc]; tauto
  rw [he']

theorem truncated_measurable (D : ℝ→ℝ) (hcD : Continuous D) (c δ : ℝ) :
    Measurable (truncatedKernel D c δ) :=
  Measurable.ite (measurableSet_le measurable_id measurable_const)
    (rescaled_cont D hcD c δ).measurable measurable_const

theorem truncated_bound (D : ℝ→ℝ) (c a δ u : ℝ)
    (hc : 0<c) (ha : 0<a) (hac : a≤c) (hδ : 0<δ) (hu : 0<u)
    (hD : ∀ x∈Icc 0 1, a*x^2≤D x) :
    ‖truncatedKernel D c δ u‖ ≤ c/a*quarticKernel u := by
  have hnon : 0≤c/a*quarticKernel u := by unfold quarticKernel; positivity
  by_cases hx : u≤1/δ
  · have hx1 : δ*u≤1 := by
      have hh := (le_div_iff₀ hδ).mp hx
      nlinarith
    have hlow := hD (δ*u) ⟨by positivity,hx1⟩
    have hratio : (a/c)*u^2≤D (δ*u)/(c*δ^2) := by
      apply (le_div_iff₀ (by positivity : 0<c*δ^2)).mpr
      have he : a/c*u^2*(c*δ^2)=a*(δ*u)^2 := by field_simp
      rwa [he]
    have hrat0 : 0≤(a/c)*u^2 := by positivity
    have hrat1 : 0≤D (δ*u)/(c*δ^2) := hrat0.trans hratio
    have hsq := mul_le_mul hratio hratio hrat0 hrat1
    have hs : (a/c)^2*(1+u^4) ≤ 1+(D (δ*u)/(c*δ^2))^2 := by
      have hac' : a/c≤1 := (div_le_one hc).mpr hac
      have hpos : 0≤a/c := by positivity
      have hsq' := mul_le_mul hac' hac' hpos (by norm_num : (0:ℝ)≤1)
      nlinarith
    have hs' := Real.sqrt_le_sqrt hs
    rw [Real.sqrt_mul (sq_nonneg _),Real.sqrt_sq (by positivity : 0≤a/c)] at hs'
    have hpos : 0<(a/c)*Real.sqrt (1+u^4) := by positivity
    have hpos' : 0<Real.sqrt (1+(D (δ*u)/(c*δ^2))^2) := by positivity
    have hinv := (inv_le_inv₀ hpos' hpos).mpr hs'
    rw [truncatedKernel,if_pos hx,Real.norm_eq_abs,abs_of_nonneg (by unfold rescaledKernel; positivity)]
    unfold rescaledKernel quarticKernel
    have he : ((a/c)*Real.sqrt (1+u^4))⁻¹=c/a*(Real.sqrt (1+u^4))⁻¹ := by
      field_simp
    rwa [he] at hinv
  · rw [truncatedKernel,if_neg hx,norm_zero]
    exact hnon

theorem truncated_pointwise (D : ℝ→ℝ) (c : ℝ) (hc : 0<c)
    (hD : Tendsto (fun h => D h/h^2) (𝓝[>] (0:ℝ)) (𝓝 c))
    (δ : ℕ→ℝ) (hδ : ∀ n, 0<δ n) (hlim : Tendsto δ atTop (𝓝 0))
    (u : ℝ) (hu : 0<u) :
    Tendsto (fun n => truncatedKernel D c (δ n) u) atTop (𝓝 (quarticKernel u)) := by
  have hsmall : Tendsto (fun n => δ n*u) atTop (𝓝[>] (0:ℝ)) := by
    apply tendsto_nhdsWithin_iff.mpr
    refine ⟨by simpa using hlim.mul_const u,?_⟩
    filter_upwards [] with n
    exact mul_pos (hδ n) hu
  have hratio : Tendsto (fun n => D (δ n*u)/(c*(δ n)^2)) atTop (𝓝 (u^2)) := by
    have h := (hD.comp hsmall).mul_const (u^2/c)
    have he : c*(u^2/c)=u^2 := by field_simp
    rw [he] at h
    apply h.congr
    intro n
    have hn := (hδ n).ne'
    dsimp [Function.comp_def]
    field_simp
  have hcont : Continuous (fun x : ℝ => (Real.sqrt (1+x^2))⁻¹) := by
    have h : Continuous (fun x : ℝ => 1+x^2) := by fun_prop
    exact h.sqrt.inv₀ (fun x => (Real.sqrt_pos.2 (by positivity : 0<1+x^2)).ne')
  have hK := hcont.continuousAt.tendsto.comp hratio
  have hlim' : Tendsto δ atTop (𝓝[>] (0:ℝ)) :=
    tendsto_nhdsWithin_iff.mpr ⟨hlim,Eventually.of_forall hδ⟩
  have hInv : Tendsto (fun n => 1/δ n) atTop atTop := by
    simpa only [one_div,Function.comp_apply] using tendsto_inv_nhdsGT_zero.comp hlim'
  have he : (fun n => rescaledKernel D c (δ n) u)=ᶠ[atTop] fun n => truncatedKernel D c (δ n) u := by
    filter_upwards [hInv.eventually_ge_atTop u] with n hn
    rw [truncatedKernel,if_pos hn]
  have hK' : Tendsto (fun n => rescaledKernel D c (δ n) u) atTop (𝓝 (quarticKernel u)) := by
    simpa only [Function.comp_apply,rescaledKernel,quarticKernel,←pow_mul,show 2*2=4 by decide] using hK
  exact hK'.congr' he

theorem rescaled_limit (D : ℝ→ℝ) (hcD : Continuous D) (c a : ℝ)
    (hc : 0<c) (ha : 0<a) (hac : a≤c)
    (hD : ∀ x∈Icc 0 1, a*x^2≤D x)
    (hDlim : Tendsto (fun h => D h/h^2) (𝓝[>] (0:ℝ)) (𝓝 c))
    (δ : ℕ→ℝ) (hδ : ∀ n, 0<δ n) (hlim : Tendsto δ atTop (𝓝 0)) :
    Tendsto (fun n => c*δ n*length D (c*(δ n)^2/2)) atTop (𝓝 I) := by
  have h := tendsto_integral_of_dominated_convergence (μ := volume.restrict (Ioi (0:ℝ)))
    (F := fun n => truncatedKernel D c (δ n)) (f := quarticKernel) (fun u => c/a*quarticKernel u)
    (fun n => (truncated_measurable D hcD c (δ n)).aestronglyMeasurable)
    (quartic_integrable.const_mul (c/a))
    (fun n => by
      filter_upwards [ae_restrict_mem measurableSet_Ioi] with u hu
      exact truncated_bound D c a (δ n) u hc ha hac (hδ n) hu hD)
    (by
      filter_upwards [ae_restrict_mem measurableSet_Ioi] with u hu
      exact truncated_pointwise D c hc hDlim δ hδ hlim u hu)
  change Tendsto (fun n => ∫ u in Ioi (0:ℝ), truncatedKernel D c (δ n) u) atTop (𝓝 I) at h
  apply h.congr
  intro n
  rw [truncated_integral D c (δ n) (hδ n),length_rescale D c (δ n) hc (hδ n)]

theorem uniform_quadratic_lower (D : ℝ→ℝ) (hcD : Continuous D) (c : ℝ) (hc : 0<c)
    (hzero : D 0=0) (hpositive : ∀ x∈Ioc 0 1, 0<D x)
    (hDlim : Tendsto (fun h => D h/h^2) (𝓝[>] (0:ℝ)) (𝓝 c)) :
    ∃ a, 0<a ∧ a≤c ∧ ∀ x∈Icc 0 1, a*x^2≤D x := by
  have hev : {h : ℝ | c/2<D h/h^2} ∈ 𝓝[>] (0:ℝ) :=
    hDlim.eventually (Ioi_mem_nhds (show c/2<c by linarith))
  obtain ⟨η,hη,hsub⟩ := mem_nhdsGT_iff_exists_Ioo_subset.mp hev
  change 0<η at hη
  let δ := min (1/2) (η/2)
  have hδ : 0<δ := lt_min (by norm_num) (by positivity)
  have hδ1 : δ≤1 := (min_le_left _ _).trans (by norm_num)
  have hδη : δ<η := (min_le_right _ _).trans_lt (by linarith)
  have hcont : ContinuousOn (fun x : ℝ => D x/x^2) (Icc δ 1) :=
    hcD.continuousOn.div (by fun_prop) (fun x hx => pow_ne_zero _ (hδ.trans_le hx.1).ne')
  obtain ⟨z,hz,hzmin⟩ := isCompact_Icc.exists_isMinOn ⟨δ,le_rfl,hδ1⟩ hcont
  have hpos : 0<D z/z^2 := div_pos (hpositive z ⟨hδ.trans_le hz.1,hz.2⟩)
    (sq_pos_of_pos (hδ.trans_le hz.1))
  let a := min (c/2) (D z/z^2)
  have ha : 0<a := lt_min (by positivity) hpos
  have hac : a≤c := (min_le_left _ _).trans (by linarith)
  refine ⟨a,ha,hac,?_⟩
  intro x hx
  by_cases hx0 : x=0
  · simp [hx0,hzero]
  · have hxpos : 0<x := lt_of_le_of_ne hx.1 (Ne.symm hx0)
    have hl : a≤D x/x^2 := by
      by_cases hxd : x<δ
      · have hh := hsub (show x∈Ioo (0:ℝ) η from ⟨hxpos,hxd.trans hδη⟩)
        exact (min_le_left _ _).trans (le_of_lt hh)
      · have hh : D z/z^2≤D x/x^2 := hzmin (show x∈Icc δ 1 from ⟨not_lt.mp hxd,hx.2⟩)
        exact (min_le_right _ _).trans hh
    exact (le_div_iff₀ (sq_pos_of_pos hxpos)).mp hl

theorem finite_variance_asymptotic (D : ℝ→ℝ) (hcD : Continuous D) (c : ℝ) (hc : 0<c)
    (hzero : D 0=0) (hpositive : ∀ x∈Ioc 0 1, 0<D x)
    (hDlim : Tendsto (fun h => D h/h^2) (𝓝[>] (0:ℝ)) (𝓝 c))
    (s m : ℕ→ℝ) (hs : Tendsto s atTop atTop)
    (hm : ∀ n, 0<m n) (heq : ∀ n, length D (m n)=s n/2) :
    Tendsto (fun n => (s n)^2*m n) atTop (𝓝 (2*I^2/c)) := by
  obtain ⟨a,ha,hac,hD⟩ := uniform_quadratic_lower D hcD c hc hzero hpositive hDlim
  have hm0 : Tendsto m atTop (𝓝 0) := by
    refine tendsto_order.2 ⟨?_,?_⟩
    · intro u hu
      filter_upwards [] with n
      exact hu.trans (hm n)
    · intro u hu
      filter_upwards [hs.eventually_gt_atTop (2*length D u)] with n hn
      by_contra! hb
      rcases eq_or_lt_of_le hb with hh|hh
      · have he := heq n
        rw [←hh] at he
        linarith
      · have hh' := length_strict D hcD u (m n) hu hh
        linarith [heq n]
  let δ := fun n => Real.sqrt (2*m n/c)
  have hδ (n : ℕ) : 0<δ n := Real.sqrt_pos.2 (by have hh:=hm n; positivity)
  have hδlim : Tendsto δ atTop (𝓝 0) := by
    have hh := (hm0.const_mul 2).div_const c
    have ht := Real.continuous_sqrt.continuousAt.tendsto.comp hh
    simpa [δ,Function.comp_def] using ht
  have hδeq (n : ℕ) : (δ n)^2=2*m n/c := Real.sq_sqrt (by have hh:=hm n; positivity)
  have he (n : ℕ) : c*(δ n)^2/2=m n := by rw [hδeq]; field_simp
  have ht := rescaled_limit D hcD c a hc ha hac hD hDlim δ hδ hδlim
  have ht' : Tendsto (fun n => c*δ n*s n/2) atTop (𝓝 I) := by
    apply ht.congr
    intro n
    rw [he,heq]
    ring
  have ht'' := (ht'.pow 2).const_mul (2/c)
  have hh : (fun n => 2/c*(c*δ n*s n/2)^2) = fun n => (s n)^2*m n := by
    funext n
    calc
      _ = c/2*(δ n)^2*(s n)^2 := by field_simp
      _ = _ := by rw [hδeq]; field_simp
  rw [hh] at ht''
  simpa only [mul_div_assoc,mul_comm,mul_left_comm] using ht''

end GeneralType

#print axioms GeneralType.const_Icc
#print axioms GeneralType.TypeODE
#print axioms GeneralType.TypeODE.mid
#print axioms GeneralType.TypeODE.m
#print axioms GeneralType.TypeODE.H
#print axioms GeneralType.TypeODE.D
#print axioms GeneralType.TypeODE.S
#print axioms GeneralType.TypeODE.P
#print axioms GeneralType.TypeODE.mid_pos
#print axioms GeneralType.TypeODE.mid_lt
#print axioms GeneralType.TypeODE.left_mem
#print axioms GeneralType.TypeODE.reflected_mem
#print axioms GeneralType.TypeODE.left_open
#print axioms GeneralType.TypeODE.reflected_open
#print axioms GeneralType.TypeODE.m_pos
#print axioms GeneralType.TypeODE.H_nonneg
#print axioms GeneralType.TypeODE.H_zero
#print axioms GeneralType.TypeODE.reflect_mid
#print axioms GeneralType.TypeODE.H_mid
#print axioms GeneralType.TypeODE.D_mid
#print axioms GeneralType.TypeODE.P_mid
#print axioms GeneralType.TypeODE.reflect_deriv
#print axioms GeneralType.TypeODE.H_deriv
#print axioms GeneralType.TypeODE.f_left_deriv
#print axioms GeneralType.TypeODE.f_reflect_deriv
#print axioms GeneralType.TypeODE.P_deriv_zero
#print axioms GeneralType.TypeODE.D_deriv
#print axioms GeneralType.TypeODE.f_cont_left
#print axioms GeneralType.TypeODE.f_cont_reflect
#print axioms GeneralType.TypeODE.F_cont_left
#print axioms GeneralType.TypeODE.F_cont_reflect
#print axioms GeneralType.TypeODE.H_cont
#print axioms GeneralType.TypeODE.P_invariant
#print axioms GeneralType.TypeODE.F_strict
#print axioms GeneralType.TypeODE.H_open
#print axioms GeneralType.TypeODE.D_invariant
#print axioms GeneralType.TypeODE.radicand
#print axioms GeneralType.TypeODE.radicand_pos
#print axioms GeneralType.TypeODE.S_formula
#print axioms GeneralType.TypeODE.density_formula
#print axioms GeneralType.TypeODE.elliptic_deriv
#print axioms GeneralType.TypeODE.jump_prim
#print axioms GeneralType.TypeODE.kernel
#print axioms GeneralType.TypeODE.travel
#print axioms GeneralType.TypeODE.kernel_cont
#print axioms GeneralType.TypeODE.travel_deriv
#print axioms GeneralType.TypeODE.travel_cont
#print axioms GeneralType.TypeODE.separated_identity
#print axioms GeneralType.TypeODE.length_identity
#print axioms GeneralType.kernel
#print axioms GeneralType.length
#print axioms GeneralType.kernel_cont
#print axioms GeneralType.kernel_strict
#print axioms GeneralType.length_strict
#print axioms GeneralType.length_unique
#print axioms GeneralType.length_cont
#print axioms GeneralType.length_upper
#print axioms GeneralType.length_lower_log
#print axioms GeneralType.inverse_exists_unique
#print axioms GeneralType.TypeODE.general_parameter
#print axioms GeneralType.pgfPrim
#print axioms GeneralType.pgfQ
#print axioms GeneralType.pgfPrim_cont
#print axioms GeneralType.pgfPrim_deriv
#print axioms GeneralType.pgfPrim_bounds
#print axioms GeneralType.ofPGF
#print axioms GeneralType.pgf_inverse
#print axioms GeneralType.quarticKernel
#print axioms GeneralType.quartic_cont
#print axioms GeneralType.quartic_integrable
#print axioms GeneralType.I
#print axioms GeneralType.rescaledKernel
#print axioms GeneralType.truncatedKernel
#print axioms GeneralType.rescaled_cont
#print axioms GeneralType.rescaled_eq
#print axioms GeneralType.length_rescale
#print axioms GeneralType.truncated_integral
#print axioms GeneralType.truncated_measurable
#print axioms GeneralType.truncated_bound
#print axioms GeneralType.truncated_pointwise
#print axioms GeneralType.rescaled_limit
#print axioms GeneralType.uniform_quadratic_lower
#print axioms GeneralType.finite_variance_asymptotic
