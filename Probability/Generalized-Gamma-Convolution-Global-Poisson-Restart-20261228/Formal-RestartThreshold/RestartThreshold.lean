import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Calculus.Deriv.Slope
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Tactic
namespace RestartThreshold
open Set Filter
open scoped Topology BigOperators

theorem left_increase (f : ℝ → ℝ) (x y d : ℝ) (hxy : x<y)
    (hd : HasDerivAt f d y) (hn : d<0) :
    ∃ z, x<z ∧ z<y ∧ f y<f z := by
  have ht := (hasDerivAt_iff_tendsto_slope_left_right.mp hd).1
  have hs : ∀ᶠ z in 𝓝[<] y, slope f y z<0 := ht.eventually (Iio_mem_nhds hn)
  have hx : ∀ᶠ z in 𝓝[<] y, x<z := mem_nhdsWithin_of_mem_nhds (Ioi_mem_nhds hxy)
  have hy : ∀ᶠ z in 𝓝[<] y, z<y := self_mem_nhdsWithin
  obtain ⟨z,h1,h2,h3⟩ := (hx.and (hy.and hs)).exists
  refine ⟨z,h1,h2,?_⟩
  rw [slope_def_field] at h3
  rcases div_neg_iff.mp h3 with hh|hh
  · linarith
  · linarith

theorem high_backward (G D : ℝ → ℝ) (c : ℝ)
    (hG : ∀ x>0, HasDerivAt G (D x) x)
    (hneg : ∀ x>0, c≤G x → D x<0)
    {x y : ℝ} (hx : 0<x) (hxy : x<y) (hy : c≤G y) : G y<G x := by
  by_contra! hbad
  have hc : ContinuousOn G (Icc x y) := fun z hz =>
    (hG z (hx.trans_le hz.1)).continuousAt.continuousWithinAt
  obtain ⟨z,hz,hmax⟩ := isCompact_Icc.exists_isMaxOn ⟨x,le_rfl,hxy.le⟩ hc
  have hzy : G y≤G z := hmax ⟨hxy.le,le_rfl⟩
  by_cases hzx : x<z
  · obtain ⟨w,hwx,hwz,hw⟩ := left_increase G x z (D z) hzx
      (hG z (hx.trans hzx)) (hneg z (hx.trans hzx) (hy.trans hzy))
    have hh := hmax (show w ∈ Icc x y from ⟨hwx.le,hwz.le.trans hz.2⟩)
    change G w≤G z at hh
    linarith
  · have he : z=x := le_antisymm (not_lt.mp hzx) hz.1
    subst z
    obtain ⟨w,hwx,hwy,hw⟩ := left_increase G x y (D y) hxy
      (hG y (hx.trans hxy)) (hneg y (hx.trans hxy) hy)
    have hh := hmax (show w ∈ Icc x y from ⟨hwx.le,hwy.le⟩)
    change G w≤G x at hh
    linarith

theorem low_forward (G D : ℝ → ℝ) (c : ℝ)
    (hG : ∀ x>0, HasDerivAt G (D x) x)
    (hneg : ∀ x>0, c≤G x → D x<0)
    {x y : ℝ} (hx : 0<x) (hxy : x<y) (hlo : G x≤c) : G y<c := by
  by_contra! hy
  have hh := high_backward G D c hG hneg hx hxy hy
  linarith

theorem initial_inactive (G D : ℝ → ℝ) (c L : ℝ)
    (hG : ∀ x>0, HasDerivAt G (D x) x)
    (hneg : ∀ x>0, c≤G x → D x<0)
    (hlim : Tendsto G (𝓝[>] (0:ℝ)) (𝓝 L)) (hL : L≤c) :
    ∀ y>0, G y<c := by
  intro y hy
  by_contra! hh
  have hx : 0<y/2 := by linarith
  have hxy : y/2<y := by linarith
  have hhigh := high_backward G D c hG hneg hx hxy hh
  have hxhigh : c≤G (y/2) := by linarith
  have hev : ∀ᶠ x in 𝓝[>] (0:ℝ), G (y/2)≤G x := by
    have h1 : ∀ᶠ x : ℝ in 𝓝[>] (0:ℝ), x<y/2 :=
      mem_nhdsWithin_of_mem_nhds (Iio_mem_nhds hx)
    have h2 : ∀ᶠ x : ℝ in 𝓝[>] (0:ℝ), 0<x := self_mem_nhdsWithin
    filter_upwards [h1,h2] with x h1 h2
    exact (high_backward G D c hG hneg h2 h1 hxhigh).le
  have hl := ge_of_tendsto hlim hev
  linarith

theorem positive_from_origin (f D : ℝ → ℝ) (y : ℝ) (hy : 0<y)
    (hd : ∀ x>0, HasDerivAt f (D x) x)
    (hpos : ∀ x, 0<x → x<y → 0<D x)
    (hlim : Tendsto f (𝓝[>] (0:ℝ)) (𝓝 0)) : 0<f y := by
  have hstep (a b : ℝ) (ha : 0<a) (hab : a<b) (hb : b≤y) : f a<f b := by
    have hcont : ContinuousOn f (Icc a b) := fun x hx =>
      (hd x (ha.trans_le hx.1)).continuousAt.continuousWithinAt
    have hanti := strictMonoOn_of_deriv_pos (convex_Icc a b) hcont (fun x hx => by
      rw [interior_Icc] at hx
      rw [(hd x (ha.trans hx.1)).deriv]
      exact hpos x (ha.trans hx.1) (hx.2.trans_le hb))
    exact hanti ⟨le_rfl,hab.le⟩ ⟨hab.le,le_rfl⟩ hab
  have hhalf : 0<y/2 := by linarith
  have hhy : y/2<y := by linarith
  have hev : ∀ᶠ x in 𝓝[>] (0:ℝ), f x≤f (y/2) := by
    have h1 : ∀ᶠ x : ℝ in 𝓝[>] (0:ℝ), x<y/2 :=
      mem_nhdsWithin_of_mem_nhds (Iio_mem_nhds hhalf)
    have h2 : ∀ᶠ x : ℝ in 𝓝[>] (0:ℝ), 0<x := self_mem_nhdsWithin
    filter_upwards [h1,h2] with x h1 h2
    exact (hstep x (y/2) h2 h1 hhy.le).le
  have hh := le_of_tendsto hlim hev
  exact hh.trans_lt (hstep (y/2) y hhalf hhy le_rfl)

theorem negative_from_origin (f D : ℝ → ℝ) (y : ℝ) (hy : 0<y)
    (hd : ∀ x>0, HasDerivAt f (D x) x)
    (hneg : ∀ x, 0<x → x<y → D x<0)
    (hlim : Tendsto f (𝓝[>] (0:ℝ)) (𝓝 0)) : f y<0 := by
  have h := positive_from_origin (fun x => -f x) (fun x => -D x) y hy
    (fun x hx => (hd x hx).neg)
    (fun x hx hxy => neg_pos.mpr (hneg x hx hxy)) (by simpa using hlim.neg)
  linarith

structure Core where
  G : ℝ → ℝ
  dG : ℝ → ℝ
  h : ℝ → ℝ
  M : ℝ → ℝ
  W : ℝ → ℝ
  threshold : ℝ
  G_deriv : ∀ x>0, HasDerivAt G (dG x) x
  G_desc : ∀ x>0, threshold≤G x → dG x<0
  h_deriv : ∀ x>0, HasDerivAt h (W x*(threshold-G x)) x
  W_pos : ∀ x>0, 0<W x
  M_deriv : ∀ x>0, HasDerivAt M (h x/x^2) x
  h_limit : Tendsto h (𝓝[>] (0:ℝ)) (𝓝 0)
  M_infty : Tendsto M atTop atTop

theorem Core.h_negative_if_high (C : Core) (y : ℝ) (hy : 0<y)
    (hhigh : C.threshold≤C.G y) : C.h y<0 := by
  apply negative_from_origin C.h _ y hy C.h_deriv _ C.h_limit
  intro x hx hxy
  have hh := high_backward C.G C.dG C.threshold C.G_deriv C.G_desc hx hxy hhigh
  exact mul_neg_of_pos_of_neg (C.W_pos x hx) (by linarith)

theorem Core.h_strict_after_nonneg (C : Core) (x y : ℝ) (hx : 0<x)
    (hxy : x<y) (hh : 0≤C.h x) : C.h x<C.h y := by
  have hlo : C.G x<C.threshold := by
    by_contra! hhigh
    have hn := C.h_negative_if_high x hx hhigh
    linarith
  have hcont : ContinuousOn C.h (Icc x y) := fun r hr =>
    (C.h_deriv r (hx.trans_le hr.1)).continuousAt.continuousWithinAt
  have hmono := strictMonoOn_of_deriv_pos (convex_Icc x y) hcont (fun r hr => by
    rw [interior_Icc] at hr
    have hr0 := hx.trans hr.1
    rw [(C.h_deriv r hr0).deriv]
    have hl := low_forward C.G C.dG C.threshold C.G_deriv C.G_desc hx hr.1 hlo.le
    exact mul_pos (C.W_pos r hr0) (by linarith))
  exact hmono ⟨le_rfl,hxy.le⟩ ⟨hxy.le,le_rfl⟩ hxy

theorem Core.exists_positive_h (C : Core) (x : ℝ) (hx : 0<x) :
    ∃ y>x, 0<C.h y := by
  by_contra! hn
  have hmono : ∀ y>x, C.M y≤C.M x := by
    intro y hy
    have hc : ContinuousOn C.M (Icc x y) := fun r hr =>
      (C.M_deriv r (hx.trans_le hr.1)).continuousAt.continuousWithinAt
    have ha := antitoneOn_of_deriv_nonpos (convex_Icc x y) hc (fun r hr => by
      rw [interior_Icc] at hr
      exact (C.M_deriv r (hx.trans hr.1)).differentiableAt.differentiableWithinAt) (fun r hr => by
      rw [interior_Icc] at hr
      rw [(C.M_deriv r (hx.trans hr.1)).deriv]
      exact div_nonpos_of_nonpos_of_nonneg (hn r hr.1) (sq_nonneg r))
    exact ha ⟨le_rfl,hy.le⟩ ⟨hy.le,le_rfl⟩ hy.le
  have hev : ∀ᶠ y : ℝ in atTop, C.M x<C.M y := C.M_infty.eventually (eventually_gt_atTop _)
  obtain ⟨y,hy,hm⟩ := ((eventually_gt_atTop x).and hev).exists
  exact (not_lt_of_ge (hmono y hy)) hm

theorem Core.active_unique (C : Core) (x : ℝ) (hx : 0<x)
    (hhigh : C.threshold≤C.G x) :
    ∃ r>0, C.h r=0 ∧ (∀ y, 0<y → y<r → C.h y<0) ∧
      (∀ y, r<y → 0<C.h y) := by
  have hn := C.h_negative_if_high x hx hhigh
  obtain ⟨y,hxy,hp⟩ := C.exists_positive_h x hx
  have hc : ContinuousOn C.h (Icc x y) := fun r hr =>
    (C.h_deriv r (hx.trans_le hr.1)).continuousAt.continuousWithinAt
  have hm : (0:ℝ) ∈ Icc (C.h x) (C.h y) := ⟨hn.le,hp.le⟩
  obtain ⟨r,hr,he⟩ := intermediate_value_Icc hxy.le hc hm
  have hr0 := hx.trans_le hr.1
  refine ⟨r,hr0,he,?_,?_⟩
  · intro z hz hzr
    by_contra! hbad
    have hl := C.h_strict_after_nonneg z r hz hzr hbad
    linarith
  · intro z hrz
    have hl := C.h_strict_after_nonneg r z hr0 hrz (by rw [he])
    linarith

theorem Core.inactive (C : Core) (hlow : ∀ x>0, C.G x<C.threshold) :
    ∀ x>0, 0<C.h x := by
  intro x hx
  apply positive_from_origin C.h _ x hx C.h_deriv _ C.h_limit
  intro r hr _
  exact mul_pos (C.W_pos r hr) (sub_pos.mpr (hlow r hr))

theorem Core.active_minimum (C : Core) (x : ℝ) (hx : 0<x)
    (hhigh : C.threshold≤C.G x) :
    ∃ r>0, ∀ y>0, y≠r → C.M r<C.M y := by
  obtain ⟨r,hr,he,hleft,hright⟩ := C.active_unique x hx hhigh
  refine ⟨r,hr,?_⟩
  intro y hy hne
  rcases lt_or_gt_of_ne hne with hlt|hgt
  · have hc : ContinuousOn C.M (Icc y r) := fun z hz =>
      (C.M_deriv z (hy.trans_le hz.1)).continuousAt.continuousWithinAt
    have ha := strictAntiOn_of_deriv_neg (convex_Icc y r) hc (fun z hz => by
      rw [interior_Icc] at hz
      have hz0 := hy.trans hz.1
      rw [(C.M_deriv z hz0).deriv]
      exact div_neg_of_neg_of_pos (hleft z hz0 hz.2) (sq_pos_of_pos hz0))
    exact ha ⟨le_rfl,hlt.le⟩ ⟨hlt.le,le_rfl⟩ hlt
  · have hc : ContinuousOn C.M (Icc r y) := fun z hz =>
      (C.M_deriv z (hr.trans_le hz.1)).continuousAt.continuousWithinAt
    have hm := strictMonoOn_of_deriv_pos (convex_Icc r y) hc (fun z hz => by
      rw [interior_Icc] at hz
      have hz0 := hr.trans hz.1
      rw [(C.M_deriv z hz0).deriv]
      exact div_pos (hright z hz.1) (sq_pos_of_pos hz0))
    exact hm ⟨le_rfl,hgt.le⟩ ⟨hgt.le,le_rfl⟩ hgt

noncomputable def F (A1 A2 : ℝ → ℝ) (r : ℝ) : ℝ := A2 r/A1 r-A1 r
noncomputable def Fdot (A1 A2 A3 : ℝ → ℝ) (r : ℝ) : ℝ :=
  A2 r+(A2 r)^2/(A1 r)^2-2*A3 r/A1 r
noncomputable def G (c : ℝ) (A1 A2 : ℝ → ℝ) (r : ℝ) := (1+c*r)*F A1 A2 r
noncomputable def Gdot (c : ℝ) (A1 A2 A3 : ℝ → ℝ) (r : ℝ) :=
  c*F A1 A2 r+(1+c*r)*Fdot A1 A2 A3 r

theorem F_deriv (A1 A2 A3 : ℝ → ℝ) (r : ℝ) (ha : 0<A1 r)
    (h1 : HasDerivAt A1 (-A2 r) r) (h2 : HasDerivAt A2 (-2*A3 r) r) :
    HasDerivAt (F A1 A2) (Fdot A1 A2 A3 r) r := by
  have hh := (h2.div h1 ha.ne').sub h1
  convert hh using 1
  dsimp [Fdot]
  field_simp
  ring

theorem G_deriv (c : ℝ) (A1 A2 A3 : ℝ → ℝ) (r : ℝ) (ha : 0<A1 r)
    (h1 : HasDerivAt A1 (-A2 r) r) (h2 : HasDerivAt A2 (-2*A3 r) r) :
    HasDerivAt (G c A1 A2) (Gdot c A1 A2 A3 r) r := by
  have hlin : HasDerivAt (fun x : ℝ => 1+c*x) c r := by
    convert (hasDerivAt_id r).const_mul c |>.const_add 1 using 1
    ring
  exact hlin.mul (F_deriv A1 A2 A3 r ha h1 h2)

theorem Fdot_bound (A1 A2 A3 : ℝ → ℝ) (r : ℝ) (ha : 0<A1 r)
    (hCS : (A2 r)^2≤A1 r*A3 r) :
    Fdot A1 A2 A3 r ≤ -(A2 r/A1 r)*F A1 A2 r := by
  have hdiv : (A2 r)^2/(A1 r)^2≤A3 r/A1 r := by
    apply (div_le_div_iff₀ (sq_pos_of_pos ha) ha).mpr
    nlinarith [mul_le_mul_of_nonneg_right hCS ha.le]
  dsimp [Fdot,F]
  have he : -(A2 r/A1 r)*(A2 r/A1 r-A1 r) =
      A2 r-(A2 r)^2/(A1 r)^2 := by field_simp; ring
  rw [he,mul_div_assoc]
  linarith

theorem Gdot_neg (c : ℝ) (hc : 0<c) (A1 A2 A3 : ℝ → ℝ) (r : ℝ)
    (hr : 0<r) (ha : 0<A1 r) (hCS : (A2 r)^2≤A1 r*A3 r)
    (hG : 2*c≤G c A1 A2 r) : Gdot c A1 A2 A3 r<0 := by
  have hlin : 0<1+c*r := by positivity
  have hf : 0<F A1 A2 r := by
    by_contra! hh
    have hp := mul_nonpos_of_nonneg_of_nonpos hlin.le hh
    dsimp [G] at hG
    linarith
  have hb := Fdot_bound A1 A2 A3 r ha hCS
  have hh := mul_le_mul_of_nonneg_left hb hlin.le
  have he : (1+c*r)*(A2 r/A1 r) = G c A1 A2 r+(1+c*r)*A1 r := by
    dsimp [G,F]
    ring
  have heq : c*F A1 A2 r+(1+c*r)*(-(A2 r/A1 r)*F A1 A2 r) =
      (c-(1+c*r)*(A2 r/A1 r))*F A1 A2 r := by ring
  have hd : c-(1+c*r)*(A2 r/A1 r)<0 := by
    rw [he]
    linarith [mul_pos hlin ha]
  calc
    Gdot c A1 A2 A3 r ≤ c*F A1 A2 r+(1+c*r)*(-(A2 r/A1 r)*F A1 A2 r) := by
      dsimp [Gdot]
      linarith
    _ = _ := heq
    _ < 0 := mul_neg_of_neg_of_pos hd hf

theorem thorin_crossing (c : ℝ) (hc : 0<c) (A1 A2 A3 : ℝ → ℝ)
    (ha : ∀ r>0, 0<A1 r)
    (hCS : ∀ r>0, (A2 r)^2≤A1 r*A3 r)
    (h1 : ∀ r>0, HasDerivAt A1 (-A2 r) r)
    (h2 : ∀ r>0, HasDerivAt A2 (-2*A3 r) r)
    {x y : ℝ} (hx : 0<x) (hxy : x<y) (hy : 2*c≤G c A1 A2 y) :
    G c A1 A2 y<G c A1 A2 x :=
  high_backward _ _ (2*c) (fun r hr => G_deriv c A1 A2 A3 r (ha r hr) (h1 r hr) (h2 r hr))
    (fun r hr hG => Gdot_neg c hc A1 A2 A3 r hr (ha r hr) (hCS r hr) hG) hx hxy hy

section FiniteAtoms
variable {ι : Type*} [Fintype ι]

noncomputable def atomSum (w s : ι → ℝ) (j : ℕ) (r : ℝ) :=
  ∑ i, w i/(r+s i)^j
noncomputable def A1 (b : ℝ) (w s : ι → ℝ) (r : ℝ) := b+atomSum w s 1 r
noncomputable def A2 (w s : ι → ℝ) : ℝ → ℝ := atomSum w s 2
noncomputable def A3 (w s : ι → ℝ) : ℝ → ℝ := atomSum w s 3

theorem atom_cauchy (b : ℝ) (hb : 0≤b) (w s : ι → ℝ)
    (hw : ∀ i, 0≤w i) (hs : ∀ i, 0<s i) (r : ℝ) (hr : 0≤r) :
    (A2 w s r)^2 ≤ A1 b w s r*A3 w s r := by
  have hpos (i : ι) : 0<r+s i := by linarith [hs i]
  have hCS := Finset.sum_sq_le_sum_mul_sum_of_sq_eq_mul (Finset.univ : Finset ι)
    (f := fun i => w i/(r+s i)) (g := fun i => w i/(r+s i)^3)
    (r := fun i => w i/(r+s i)^2)
    (fun i _ => div_nonneg (hw i) (hpos i).le)
    (fun i _ => div_nonneg (hw i) (pow_nonneg (hpos i).le _))
    (fun i _ => by field_simp)
  have h3 : 0≤atomSum w s 3 r := Finset.sum_nonneg (fun i _ => div_nonneg (hw i) (pow_nonneg (hpos i).le _))
  have hh := mul_nonneg hb h3
  dsimp [A1,A2,A3,atomSum] at *
  simp only [pow_one]
  linarith

theorem A1_positive [Nonempty ι] (b : ℝ) (hb : 0≤b) (w s : ι → ℝ)
    (hw : ∀ i, 0<w i) (hs : ∀ i, 0<s i) (r : ℝ) (hr : 0≤r) : 0<A1 b w s r := by
  have hp : 0<atomSum w s 1 r := by
    unfold atomSum
    apply Finset.sum_pos
    · intro i _
      have h : 0<r+s i := by linarith [hs i]
      exact div_pos (hw i) (by positivity)
    · exact Finset.univ_nonempty
  unfold A1
  linarith

theorem atom_term_deriv (w s r : ℝ) (h : 0<r+s) (j : ℕ) :
    HasDerivAt (fun x : ℝ => w/(x+s)^j)
      (-(j:ℝ)*w/(r+s)^(j+1)) r := by
  have hlin : HasDerivAt (fun x : ℝ => x+s) 1 r := (hasDerivAt_id r).add_const s
  have hd := (hasDerivAt_const r w).div (hlin.pow j) (pow_ne_zero _ h.ne')
  convert hd using 1
  change -(j:ℝ)*w/(r+s)^(j+1) =
    (0*(r+s)^j-w*((j:ℝ)*(r+s)^(j-1)*1))/((r+s)^j)^2
  cases j with
  | zero => simp
  | succ j =>
    simp only [Nat.cast_succ,Nat.succ_sub_one,pow_succ,zero_mul,zero_sub,mul_one]
    field_simp

theorem atomSum_deriv (w s : ι → ℝ) (hs : ∀ i, 0<s i) (r : ℝ) (hr : 0≤r) (j : ℕ) :
    HasDerivAt (atomSum w s j) (-(j:ℝ)*atomSum w s (j+1) r) r := by
  have hh := HasDerivAt.fun_sum (u := (Finset.univ : Finset ι))
    (fun i _ => atom_term_deriv (w i) (s i) r (by linarith [hs i]) j)
  convert hh using 1
  unfold atomSum
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro i _
  ring

theorem A1_deriv (b : ℝ) (w s : ι → ℝ) (hs : ∀ i, 0<s i) (r : ℝ) (hr : 0≤r) :
    HasDerivAt (A1 b w s) (-A2 w s r) r := by
  have hh := (atomSum_deriv w s hs r hr 1).const_add b
  convert hh using 1
  norm_num [A2]

theorem A2_deriv (w s : ι → ℝ) (hs : ∀ i, 0<s i) (r : ℝ) (hr : 0≤r) :
    HasDerivAt (A2 w s) (-2*A3 w s r) r := by
  simpa [A2,A3] using atomSum_deriv w s hs r hr 2

noncomputable def exponent (b : ℝ) (w s : ι → ℝ) (r : ℝ) :=
    b*r+∑ i, w i*Real.log (1+r/s i)
noncomputable def g (b : ℝ) (w s : ι → ℝ) (r : ℝ) := Real.exp (exponent b w s r)
noncomputable def gprime (b : ℝ) (w s : ι → ℝ) (r : ℝ) := g b w s r * A1 b w s r
noncomputable def h (b c : ℝ) (w s : ι → ℝ) (r : ℝ) :=
    r*(1+c*r)*gprime b w s r-g b w s r+1
noncomputable def M (b c : ℝ) (w s : ι → ℝ) (r : ℝ) :=
    (1+c*r)*(g b w s r-1)/r

theorem exponent_deriv (b : ℝ) (w s : ι → ℝ) (hs : ∀ i, 0<s i) (r : ℝ) (hr : 0≤r) :
    HasDerivAt (exponent b w s) (A1 b w s r) r := by
  have hi (i : ι) : HasDerivAt (fun x : ℝ => w i*Real.log (1+x/s i))
      (w i/(r+s i)) r := by
    have hp : 0<1+r/s i := by have hs' := hs i; positivity
    have hh := ((hasDerivAt_id r).div_const (s i)).const_add 1
    have hd := (hh.log hp.ne').const_mul (w i)
    convert hd using 1
    change w i/(r+s i)=w i*(1/s i/(1+r/s i))
    have hp' : r+s i ≠ 0 := by linarith [hs i]
    field_simp [ne_of_gt (hs i),hp',hp.ne']
    rw [add_comm r (s i)]
    field_simp [show s i+r≠0 by linarith [hs i]]
  have hd := HasDerivAt.fun_sum (u := (Finset.univ : Finset ι)) (fun i _ => hi i)
  have hl := (hasDerivAt_id r).const_mul b
  simpa [exponent,A1,atomSum] using hl.add hd

theorem g_deriv (b : ℝ) (w s : ι → ℝ) (hs : ∀ i, 0<s i) (r : ℝ) (hr : 0≤r) :
    HasDerivAt (g b w s) (gprime b w s r) r := by
  simpa [g,gprime,mul_comm] using (exponent_deriv b w s hs r hr).exp

theorem gprime_deriv (b : ℝ) (w s : ι → ℝ) (hs : ∀ i, 0<s i) (r : ℝ) (hr : 0≤r) :
    HasDerivAt (gprime b w s) (g b w s r*((A1 b w s r)^2-A2 w s r)) r := by
  have hd := (g_deriv b w s hs r hr).mul (A1_deriv b w s hs r hr)
  convert hd using 1
  dsimp [gprime]
  ring

theorem h_actual_deriv (b c : ℝ) (w s : ι → ℝ) (hs : ∀ i, 0<s i)
    (r : ℝ) (hr : 0≤r) (ha : 0<A1 b w s r) :
    HasDerivAt (h b c w s)
      (r*gprime b w s r*(2*c-G c (A1 b w s) (A2 w s) r)) r := by
  have hlin : HasDerivAt (fun x : ℝ => 1+c*x) c r := by
    convert ((hasDerivAt_id r).const_mul c).const_add 1 using 1
    ring
  have hh := (((hasDerivAt_id r).mul hlin).mul (gprime_deriv b w s hs r hr)).sub
    (g_deriv b w s hs r hr) |>.add_const 1
  convert hh using 1
  dsimp [gprime,G,F]
  field_simp
  ring

theorem M_actual_deriv (b c : ℝ) (w s : ι → ℝ) (hs : ∀ i, 0<s i)
    (r : ℝ) (hr : 0<r) : HasDerivAt (M b c w s) (h b c w s r/r^2) r := by
  have hlin : HasDerivAt (fun x : ℝ => 1+c*x) c r := by
    convert ((hasDerivAt_id r).const_mul c).const_add 1 using 1
    ring
  have hh := (hlin.mul ((g_deriv b w s hs r hr.le).sub_const 1)).div (hasDerivAt_id r) hr.ne'
  convert hh using 1
  dsimp [h]
  field_simp
  ring

theorem g_zero (b : ℝ) (w s : ι → ℝ) : g b w s 0=1 := by
  simp [g,exponent]

theorem h_zero (b c : ℝ) (w s : ι → ℝ) : h b c w s 0=0 := by simp [h,g_zero]

theorem h_limit_actual [Nonempty ι] (b c : ℝ) (hb : 0≤b) (w s : ι → ℝ)
    (hw : ∀ i, 0<w i) (hs : ∀ i, 0<s i) :
    Tendsto (h b c w s) (𝓝[>] (0:ℝ)) (𝓝 0) := by
  have hd := h_actual_deriv b c w s hs 0 le_rfl (A1_positive b hb w s hw hs 0 le_rfl)
  have hh := hd.continuousAt.tendsto.mono_left (nhdsWithin_le_nhds : 𝓝[>] (0:ℝ) ≤ 𝓝 0)
  simpa [h_zero] using hh

theorem exponent_tendsto [Nonempty ι] (b : ℝ) (hb : 0≤b) (w s : ι → ℝ)
    (hw : ∀ i, 0<w i) (hs : ∀ i, 0<s i) :
    Tendsto (exponent b w s) atTop atTop := by
  let i : ι := Classical.choice inferInstance
  have hlin : Tendsto (fun r : ℝ => 1+r/s i) atTop atTop := by
    simpa [add_comm] using (tendsto_id.atTop_div_const (hs i)).atTop_add
      (tendsto_const_nhds (x := (1:ℝ)))
  have hlog := Real.tendsto_log_atTop.comp hlin
  have hmul := hlog.const_mul_atTop (hw i)
  apply tendsto_atTop_mono' atTop _ hmul
  filter_upwards [eventually_ge_atTop (0:ℝ)] with r hr
  have hn (j : ι) : 0≤w j*Real.log (1+r/s j) := by
    have hh : 0≤r/s j := div_nonneg hr (hs j).le
    exact mul_nonneg (hw j).le (Real.log_nonneg (by linarith))
  have hsum := Finset.single_le_sum (fun j _ => hn j) (Finset.mem_univ i)
  change w i*Real.log (1+r/s i)≤exponent b w s r
  unfold exponent
  linarith [mul_nonneg hb hr]

theorem M_tendsto [Nonempty ι] (b c : ℝ) (hb : 0≤b) (hc : 0<c) (w s : ι → ℝ)
    (hw : ∀ i, 0<w i) (hs : ∀ i, 0<s i) :
    Tendsto (M b c w s) atTop atTop := by
  have hg : Tendsto (g b w s) atTop atTop := Real.tendsto_exp_atTop.comp
    (exponent_tendsto b hb w s hw hs)
  have hh := (hg.atTop_add (tendsto_const_nhds (x := -(1:ℝ)))).const_mul_atTop hc
  apply tendsto_atTop_mono' atTop _ hh
  filter_upwards [eventually_gt_atTop (0:ℝ),hg.eventually_ge_atTop 1] with r hr hg1
  change c*(g b w s r + -1) ≤ M b c w s r
  unfold M
  apply (le_div_iff₀ hr).mpr
  nlinarith

noncomputable def atomCore [Nonempty ι] (b c : ℝ) (hb : 0≤b) (hc : 0<c)
    (w s : ι → ℝ) (hw : ∀ i, 0<w i) (hs : ∀ i, 0<s i) : Core where
  G := G c (A1 b w s) (A2 w s)
  dG := Gdot c (A1 b w s) (A2 w s) (A3 w s)
  h := h b c w s
  M := M b c w s
  W r := r*gprime b w s r
  threshold := 2*c
  G_deriv r hr := G_deriv c (A1 b w s) (A2 w s) (A3 w s) r
    (A1_positive b hb w s hw hs r hr.le) (A1_deriv b w s hs r hr.le) (A2_deriv w s hs r hr.le)
  G_desc r hr hG := Gdot_neg c hc (A1 b w s) (A2 w s) (A3 w s) r hr
    (A1_positive b hb w s hw hs r hr.le) (atom_cauchy b hb w s (fun i => (hw i).le) hs r hr.le) hG
  h_deriv r hr := h_actual_deriv b c w s hs r hr.le (A1_positive b hb w s hw hs r hr.le)
  W_pos r hr := by
    have ha := A1_positive b hb w s hw hs r hr.le
    dsimp [gprime,g]
    positivity
  M_deriv r hr := M_actual_deriv b c w s hs r hr
  h_limit := h_limit_actual b c hb w s hw hs
  M_infty := M_tendsto b c hb hc w s hw hs

theorem M_origin_limit (b c : ℝ) (w s : ι → ℝ) (hs : ∀ i, 0<s i) :
    Tendsto (M b c w s) (𝓝[>] (0:ℝ)) (𝓝 (A1 b w s 0)) := by
  have hd := g_deriv b w s hs 0 le_rfl
  have hh := (hasDerivAt_iff_tendsto_slope_left_right.mp hd).2
  have hlin : Tendsto (fun r : ℝ => 1+c*r) (𝓝[>] (0:ℝ)) (𝓝 1) := by
    have ht : ContinuousAt (fun r : ℝ => 1+c*r) 0 := by fun_prop
    simpa using ht.tendsto.mono_left (nhdsWithin_le_nhds : 𝓝[>] (0:ℝ) ≤ 𝓝 0)
  have hprod := hlin.mul hh
  have hEq : (fun r => (1+c*r)*slope (g b w s) 0 r) =ᶠ[𝓝[>] (0:ℝ)] M b c w s := by
    filter_upwards [self_mem_nhdsWithin (s := Ioi (0:ℝ))] with r hr
    rw [slope_def_field,g_zero]
    simp [M,mul_div_assoc]
  have ht := hprod.congr' hEq
  simpa [gprime,g_zero] using ht

theorem atom_G_origin [Nonempty ι] (b c : ℝ) (hb : 0≤b) (w s : ι → ℝ)
    (hw : ∀ i, 0<w i) (hs : ∀ i, 0<s i) :
    Tendsto (G c (A1 b w s) (A2 w s)) (𝓝[>] (0:ℝ))
      (𝓝 (G c (A1 b w s) (A2 w s) 0)) := by
  have hd := G_deriv c (A1 b w s) (A2 w s) (A3 w s) 0
    (A1_positive b hb w s hw hs 0 le_rfl) (A1_deriv b w s hs 0 le_rfl) (A2_deriv w s hs 0 le_rfl)
  exact hd.continuousAt.tendsto.mono_left nhdsWithin_le_nhds

theorem threshold_equiv [Nonempty ι] (b c : ℝ) (hb : 0≤b) (w s : ι → ℝ)
    (hw : ∀ i, 0<w i) (hs : ∀ i, 0<s i) :
    G c (A1 b w s) (A2 w s) 0 ≤ 2*c ↔
      A2 w s 0 ≤ (A1 b w s 0)^2+2*c*A1 b w s 0 := by
  have ha := A1_positive b hb w s hw hs 0 le_rfl
  simp [G,F]
  rw [div_le_iff₀ ha]
  constructor <;> intro hh <;> linarith

theorem finite_inactive [Nonempty ι] (b c : ℝ) (hb : 0≤b) (hc : 0<c) (w s : ι → ℝ)
    (hw : ∀ i, 0<w i) (hs : ∀ i, 0<s i)
    (hcrit : A2 w s 0 ≤ (A1 b w s 0)^2+2*c*A1 b w s 0) :
    StrictMonoOn (M b c w s) (Ioi 0) ∧ ∀ r>0, A1 b w s 0<M b c w s r := by
  let C := atomCore b c hb hc w s hw hs
  have hl : C.G 0≤C.threshold := (threshold_equiv b c hb w s hw hs).mpr hcrit
  have hlow := initial_inactive C.G C.dG C.threshold (C.G 0)
    C.G_deriv C.G_desc (atom_G_origin b c hb w s hw hs) hl
  have hp := C.inactive hlow
  have hpos : ∀ r>0, 0<deriv (M b c w s) r := by
    intro r hr
    rw [(M_actual_deriv b c w s hs r hr).deriv]
    exact div_pos (hp r hr) (sq_pos_of_pos hr)
  constructor
  · apply strictMonoOn_of_deriv_pos (convex_Ioi 0)
    · intro r hr
      exact (M_actual_deriv b c w s hs r hr).continuousAt.continuousWithinAt
    · intro r hr
      exact hpos r (interior_subset hr)
  · intro r hr
    have hlim := (M_origin_limit b c w s hs).sub (tendsto_const_nhds (x := A1 b w s 0))
    have hlim' : Tendsto (fun x => M b c w s x-A1 b w s 0) (𝓝[>] (0:ℝ)) (𝓝 0) := by simpa using hlim
    have hh := positive_from_origin (fun x => M b c w s x-A1 b w s 0) (fun x => h b c w s x/x^2)
      r hr (fun x hx => (M_actual_deriv b c w s hs x hx).sub_const _) (fun x hx _ =>
        div_pos (hp x hx) (sq_pos_of_pos hx)) hlim'
    linarith

theorem finite_active [Nonempty ι] (b c : ℝ) (hb : 0≤b) (hc : 0<c) (w s : ι → ℝ)
    (hw : ∀ i, 0<w i) (hs : ∀ i, 0<s i)
    (hcrit : (A1 b w s 0)^2+2*c*A1 b w s 0 < A2 w s 0) :
    ∃ r>0, M b c w s r<A1 b w s 0 ∧
      ∀ y>0, y≠r → M b c w s r<M b c w s y := by
  let C := atomCore b c hb hc w s hw hs
  have h0 : C.threshold<C.G 0 := by
    by_contra! hbad
    have hl := (threshold_equiv b c hb w s hw hs).mp hbad
    linarith
  have hev : ∀ᶠ x in 𝓝[>] (0:ℝ), C.threshold<C.G x :=
    (atom_G_origin b c hb w s hw hs).eventually (Ioi_mem_nhds h0)
  have hpos : ∀ᶠ x : ℝ in 𝓝[>] (0:ℝ), 0<x := self_mem_nhdsWithin
  obtain ⟨x,hx,hxhigh⟩ := (hpos.and hev).exists
  change 0<x at hx
  obtain ⟨r,hr,hmin⟩ := C.active_minimum x hx hxhigh.le
  have hlim := (M_origin_limit b c w s hs).sub (tendsto_const_nhds (x := A1 b w s 0))
  have hlim' : Tendsto (fun x => M b c w s x-A1 b w s 0) (𝓝[>] (0:ℝ)) (𝓝 0) := by simpa using hlim
  have hn := negative_from_origin (fun y => M b c w s y-A1 b w s 0) (fun y => h b c w s y/y^2)
    x hx (fun y hy => (M_actual_deriv b c w s hs y hy).sub_const _)
    (fun y hy hyx => by
      have hh := high_backward C.G C.dG C.threshold C.G_deriv C.G_desc hy hyx hxhigh.le
      have hhy : C.threshold≤C.G y := by linarith
      exact div_neg_of_neg_of_pos (C.h_negative_if_high y hy hhy) (sq_pos_of_pos hy)) hlim'
  have hxm : M b c w s x<A1 b w s 0 := by linarith
  have hrm : M b c w s r<A1 b w s 0 := by
    by_cases he : x=r
    · simpa [he] using hxm
    · exact (hmin x hx he).trans hxm
  exact ⟨r,hr,hrm,hmin⟩

theorem overhead_root_decreases [Nonempty ι] (b c1 c2 : ℝ) (hb : 0≤b) (hc1 : 0<c1)
    (hc : c1<c2) (w s : ι → ℝ) (hw : ∀ i, 0<w i) (hs : ∀ i, 0<s i)
    (r1 r2 : ℝ) (hr1 : 0<r1) (hr2 : 0<r2)
    (h1 : h b c1 w s r1=0) (h2 : h b c2 w s r2=0) : r2<r1 := by
  let C := atomCore b c1 hb hc1 w s hw hs
  have hW : 0<gprime b w s r2 := by
    have ha := A1_positive b hb w s hw hs r2 hr2.le
    dsimp [gprime,g]
    positivity
  have he : h b c2 w s r2=h b c1 w s r2+(c2-c1)*r2^2*gprime b w s r2 := by
    dsimp [h]
    ring
  have hp : 0<(c2-c1)*r2^2*gprime b w s r2 :=
    mul_pos (mul_pos (sub_pos.mpr hc) (sq_pos_of_pos hr2)) hW
  have hn : h b c1 w s r2<0 := by linarith
  by_contra! hbad
  rcases eq_or_lt_of_le hbad with hh|hh
  · rw [←hh,h1] at hn
    linarith
  · have hh' := C.h_strict_after_nonneg r1 r2 hr1 hh (by change 0≤h b c1 w s r1; rw [h1])
    change h b c1 w s r1 < h b c1 w s r2 at hh'
    linarith

end FiniteAtoms
end RestartThreshold

#print axioms RestartThreshold.left_increase
#print axioms RestartThreshold.high_backward
#print axioms RestartThreshold.low_forward
#print axioms RestartThreshold.initial_inactive
#print axioms RestartThreshold.positive_from_origin
#print axioms RestartThreshold.negative_from_origin
#print axioms RestartThreshold.Core
#print axioms RestartThreshold.Core.h_negative_if_high
#print axioms RestartThreshold.Core.h_strict_after_nonneg
#print axioms RestartThreshold.Core.exists_positive_h
#print axioms RestartThreshold.Core.active_unique
#print axioms RestartThreshold.Core.inactive
#print axioms RestartThreshold.Core.active_minimum
#print axioms RestartThreshold.F
#print axioms RestartThreshold.Fdot
#print axioms RestartThreshold.G
#print axioms RestartThreshold.Gdot
#print axioms RestartThreshold.F_deriv
#print axioms RestartThreshold.G_deriv
#print axioms RestartThreshold.Fdot_bound
#print axioms RestartThreshold.Gdot_neg
#print axioms RestartThreshold.thorin_crossing
#print axioms RestartThreshold.atomSum
#print axioms RestartThreshold.A1
#print axioms RestartThreshold.A2
#print axioms RestartThreshold.A3
#print axioms RestartThreshold.atom_cauchy
#print axioms RestartThreshold.A1_positive
#print axioms RestartThreshold.atom_term_deriv
#print axioms RestartThreshold.atomSum_deriv
#print axioms RestartThreshold.A1_deriv
#print axioms RestartThreshold.A2_deriv
#print axioms RestartThreshold.exponent
#print axioms RestartThreshold.g
#print axioms RestartThreshold.gprime
#print axioms RestartThreshold.h
#print axioms RestartThreshold.M
#print axioms RestartThreshold.exponent_deriv
#print axioms RestartThreshold.g_deriv
#print axioms RestartThreshold.gprime_deriv
#print axioms RestartThreshold.h_actual_deriv
#print axioms RestartThreshold.M_actual_deriv
#print axioms RestartThreshold.g_zero
#print axioms RestartThreshold.h_zero
#print axioms RestartThreshold.h_limit_actual
#print axioms RestartThreshold.exponent_tendsto
#print axioms RestartThreshold.M_tendsto
#print axioms RestartThreshold.atomCore
#print axioms RestartThreshold.M_origin_limit
#print axioms RestartThreshold.atom_G_origin
#print axioms RestartThreshold.threshold_equiv
#print axioms RestartThreshold.finite_inactive
#print axioms RestartThreshold.finite_active
#print axioms RestartThreshold.overhead_root_decreases
