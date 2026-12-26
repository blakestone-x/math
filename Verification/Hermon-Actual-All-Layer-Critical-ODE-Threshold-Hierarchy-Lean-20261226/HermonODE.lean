import Mathlib
open scoped BigOperators Topology
open MeasureTheory Filter Finset Set
namespace Hermon

noncomputable def P (j : ℕ) (x : ℝ) : ℝ :=
  Real.exp (-x)*∑ i ∈ range (j+1), x^i/(i.factorial:ℝ)

theorem P_continuous (j : ℕ) : Continuous (P j) := by unfold P; fun_prop

theorem P_pos (j : ℕ) {x : ℝ} (hx : 0 ≤ x) : 0<P j x := by
  unfold P
  apply mul_pos (Real.exp_pos _)
  have h := single_le_sum (s:=range (j+1)) (f:=fun i => x^i/(i.factorial:ℝ))
    (fun i _ => div_nonneg (pow_nonneg hx _) (by positivity)) (mem_range.mpr (by omega : 0<j+1))
  norm_num at h
  linarith

theorem P_le_succ (j : ℕ) {x : ℝ} (hx : 0 ≤ x) : P j x≤ P (j+1) x := by
  unfold P
  rw [sum_range_succ (fun i : ℕ => x^i/(i.factorial:ℝ)) (j+1)]
  have h : 0 ≤ x^(j+1)/((j+1).factorial:ℝ) := div_nonneg (pow_nonneg hx _) (by positivity)
  exact mul_le_mul_of_nonneg_left (by linarith) (Real.exp_pos _).le

theorem P_strict_succ (j : ℕ) {x : ℝ} (hx : 0 < x) : P j x < P (j+1) x := by
  unfold P
  rw [sum_range_succ (fun i : ℕ => x^i/(i.factorial:ℝ)) (j+1)]
  have h : 0 < x^(j+1)/((j+1).factorial:ℝ) := div_pos (pow_pos hx _) (by positivity)
  exact mul_lt_mul_of_pos_left (by linarith) (Real.exp_pos _)

theorem P_lt_one (j : ℕ) {x : ℝ} (hx : 0 < x) : P j x < 1 := by
  unfold P
  have h := Real.sum_le_exp_of_nonneg hx.le (j+2)
  rw [sum_range_succ] at h
  have hpos : 0 < x^(j+1)/((j+1).factorial:ℝ) := div_pos (pow_pos hx _) (by positivity)
  have hsum : (∑ i ∈ range (j+1), x^i/(i.factorial:ℝ))<Real.exp x := by linarith
  have hm := mul_lt_mul_of_pos_left hsum (Real.exp_pos (-x))
  rwa [←Real.exp_add,neg_add_cancel,Real.exp_zero] at hm

theorem P_le_one (j : ℕ) {x : ℝ} (hx : 0 ≤ x) : P j x≤1 := by
  unfold P
  have h := Real.sum_le_exp_of_nonneg hx (j+1)
  have hm := mul_le_mul_of_nonneg_left h (Real.exp_pos (-x)).le
  rwa [←Real.exp_add,neg_add_cancel,Real.exp_zero] at hm

abbrev Weight := Bool → ℝ → ℝ
noncomputable def K (m : ℕ) (c : ℝ) (f : Weight) (a : Bool) (x : ℝ) : ℝ :=
  if a then P m x*(∫ y in (0:ℝ)..x,f false y)+P (m+1) x*(∫ y in x..c,f true y)
  else P (m+1) x*(∫ y in (0:ℝ)..x,f false y)+P (m+2) x*(∫ y in x..c,f true y)

def LocalInt (c : ℝ) (f : Weight) : Prop :=
  ∀ a : Bool, ∀ s ∈ Set.Icc (0:ℝ) c, ∀ t ∈ Set.Icc (0:ℝ) c, IntervalIntegrable (f a) volume s t

def Below (c : ℝ) (f g : Weight) : Prop := ∀ a x, x ∈ Set.Icc (0:ℝ) c → f a x≤ g a x

def PositiveBound (c : ℝ) (f : Weight) : Prop :=
  ∃ l h : ℝ, 0 < l ∧ ∀ a x, x ∈ Set.Icc (0:ℝ) c → l≤ f a x ∧ f a x≤h

def scale (s : ℝ) (f : Weight) : Weight := fun a x => s*f a x

theorem scale_localInt {c : ℝ} {f : Weight} (hf : LocalInt c f) (s : ℝ) :
    LocalInt c (scale s f) := by
  intro a x hx y hy
  exact (hf a x hx y hy).const_mul s

theorem K_monotone {c : ℝ} {f g : Weight} (hf : LocalInt c f) (hg : LocalInt c g)
    (h : Below c f g) (m : ℕ) : Below c (K m c f) (K m c g) := by
  intro a x hx
  have h0 : (0:ℝ)∈Set.Icc 0 c := ⟨le_rfl,le_trans hx.1 hx.2⟩
  have hc : c∈Set.Icc 0 c := ⟨le_trans hx.1 hx.2,le_rfl⟩
  have hlo := intervalIntegral.integral_mono_on hx.1 (hf false 0 h0 x hx)
    (hg false 0 h0 x hx) (fun y hy => h false y ⟨hy.1,le_trans hy.2 hx.2⟩)
  have hhi := intervalIntegral.integral_mono_on hx.2 (hf true x hx c hc)
    (hg true x hx c hc) (fun y hy => h true y ⟨le_trans hx.1 hy.1,hy.2⟩)
  cases a
  · exact add_le_add (mul_le_mul_of_nonneg_left hlo (P_pos (m+1) hx.1).le)
      (mul_le_mul_of_nonneg_left hhi (P_pos (m+2) hx.1).le)
  · exact add_le_add (mul_le_mul_of_nonneg_left hlo (P_pos m hx.1).le)
      (mul_le_mul_of_nonneg_left hhi (P_pos (m+1) hx.1).le)

theorem K_scale (m : ℕ) (c s : ℝ) (f : Weight) (a : Bool) (x : ℝ) :
    K m c (scale s f) a x=s*K m c f a x := by
  unfold K scale
  rw [intervalIntegral.integral_const_mul,intervalIntegral.integral_const_mul]
  cases a <;> simp <;> ring

theorem kernel_no_sub_and_super {c : ℝ} (hc : 0 ≤ c) (m : ℕ)
    (f g : Weight) (hf : LocalInt c f) (hg : LocalInt c g)
    (hfp : PositiveBound c f) (hgp : PositiveBound c g)
    (α β : ℝ) (hα : 0 ≤ α) (hβ : 0 < β) (hgap : α < β)
    (hsub : Below c (K m c f) (scale α f)) (hsuper : Below c (scale β g) (K m c g)) : False := by
  obtain ⟨lf,hf',hlf,hfb⟩ := hfp
  obtain ⟨lg,hg',hlg,hgb⟩ := hgp
  have hzero : (0:ℝ)∈Set.Icc 0 c := ⟨le_rfl,hc⟩
  have hgpos : 0 < hg' := lt_of_lt_of_le hlg (le_trans (hgb false 0 hzero).1 (hgb false 0 hzero).2)
  let A := hg'/lf
  have hA : 0 < A := div_pos hgpos hlf
  have hbase : Below c g (scale A f) := by
    intro a x hx
    have hh := (hfb a x hx).1
    have h := mul_le_mul_of_nonneg_left hh hA.le
    have hcalc : A*lf=hg' := by unfold A;field_simp
    rw [hcalc] at h
    exact le_trans (hgb a x hx).2 h
  let r := α/β
  have hr0 : 0 ≤ r := div_nonneg hα hβ.le
  have hr1 : r < 1 := (div_lt_iff₀ hβ).mpr (by linarith)
  have hind (t : ℕ) : Below c g (scale (A*r^t) f) := by
    induction t with
    | zero => simpa [scale] using hbase
    | succ t ih =>
      have hh := K_monotone hg (scale_localInt hf (A*r^t)) ih m
      intro a x hx
      have h1 := hh a x hx
      rw [K_scale] at h1
      have h2 := mul_le_mul_of_nonneg_left (hsub a x hx) (mul_nonneg hA.le (pow_nonneg hr0 t))
      have h3 := hsuper a x hx
      have h4 : β*g a x≤(A*r^t)*(α*f a x) := le_trans h3 (le_trans h1 h2)
      change g a x≤(A*r^(t+1))*f a x
      apply le_of_mul_le_mul_left _ hβ
      have he : β*((A*r^(t+1))*f a x)=(A*r^t)*(α*f a x) := by
        rw [pow_succ]
        unfold r
        field_simp
      rw [he]
      exact h4
  have hfpos : 0 < f false 0 := lt_of_lt_of_le hlf (hfb false 0 hzero).1
  obtain ⟨N,hN⟩ := exists_pow_lt_of_lt_one
    (x:=lg/(A*f false 0)) (div_pos hlg (mul_pos hA hfpos)) hr1
  have hn : r^N*(A*f false 0)<lg := (lt_div_iff₀ (mul_pos hA hfpos)).mp hN
  have hh := hind N false 0 hzero
  have hh' := (hgb false 0 hzero).1
  unfold scale at hh
  nlinarith

def ODE (m : ℕ) (u v : ℝ → ℝ) : Prop :=
  u 0=0 ∧ v 0=1 ∧ Continuous u ∧ Continuous v ∧
    ∀ x, 0 ≤ x →
      HasDerivAt u (P (m+1) x*u x+P (m+2) x*v x) x ∧
      HasDerivAt v (-(P m x*u x+P (m+1) x*v x)) x

noncomputable def odeWeight (m : ℕ) (u v : ℝ → ℝ) : Weight := fun a x =>
  if a then P m x*u x+P (m+1) x*v x
  else P (m+1) x*u x+P (m+2) x*v x

theorem odeWeight_continuous (m : ℕ) (u v : ℝ → ℝ) (hODE : ODE m u v)
    (a : Bool) : Continuous (odeWeight m u v a) := by
  obtain ⟨_,_,hu,hv,_⟩ := hODE
  cases a
  · exact ((P_continuous _).mul hu).add ((P_continuous _).mul hv)
  · exact ((P_continuous _).mul hu).add ((P_continuous _).mul hv)

theorem odeWeight_localInt (m : ℕ) (u v : ℝ → ℝ) (hODE : ODE m u v) (c : ℝ) :
    LocalInt c (odeWeight m u v) := by
  intro a s _ t _
  exact (odeWeight_continuous m u v hODE a).intervalIntegrable _ _

theorem odeWeight_prefix (m : ℕ) (u v : ℝ → ℝ) (hODE : ODE m u v)
    (x : ℝ) (hx : 0 ≤ x) :
    (∫ y in (0:ℝ)..x,odeWeight m u v false y)=u x := by
  have h := intervalIntegral.integral_eq_sub_of_hasDerivAt
    (a:=0) (b:=x) (f:=u) (f':=odeWeight m u v false)
    (fun y hy => by
      rw [Set.uIcc_of_le hx] at hy
      exact (hODE.2.2.2.2 y hy.1).1)
    ((odeWeight_continuous m u v hODE false).intervalIntegrable _ _)
  simpa [hODE.1] using h

theorem odeWeight_suffix (m : ℕ) (u v : ℝ → ℝ) (hODE : ODE m u v)
    (x c : ℝ) (hx : 0 ≤ x) (hxc : x≤ c) :
    (∫ y in x..c,odeWeight m u v true y)=v x-v c := by
  have h := intervalIntegral.integral_eq_sub_of_hasDerivAt
    (a:=x) (b:=c) (f:=fun y => -v y) (f':=odeWeight m u v true)
    (fun y hy => by
      rw [Set.uIcc_of_le hxc] at hy
      have h := ((hODE.2.2.2.2 y (le_trans hx hy.1)).2).neg
      simpa [odeWeight] using h)
    ((odeWeight_continuous m u v hODE true).intervalIntegrable _ _)
  linarith

theorem ode_kernel_exact (m : ℕ) (u v : ℝ → ℝ) (hODE : ODE m u v)
    (c : ℝ) (a : Bool) (x : ℝ) (hx : x ∈ Set.Icc (0:ℝ) c) :
    K m c (odeWeight m u v) a x=
      odeWeight m u v a x-(if a then P (m+1) x else P (m+2) x)*v c := by
  unfold K
  rw [odeWeight_prefix m u v hODE x hx.1,odeWeight_suffix m u v hODE x c hx.1 hx.2]
  cases a <;> simp [odeWeight] <;> ring

theorem ode_harmonic_at_zero (m : ℕ) (u v : ℝ → ℝ) (hODE : ODE m u v)
    (c : ℝ) (hc : v c=0) (a : Bool) (x : ℝ) (hx : x ∈ Set.Icc (0:ℝ) c) :
    K m c (odeWeight m u v) a x=odeWeight m u v a x := by
  rw [ode_kernel_exact m u v hODE c a x hx,hc,mul_zero,sub_zero]

noncomputable def integratingFactor (m : ℕ) (x : ℝ) : ℝ :=
  Real.exp (-(∫ y in (0:ℝ)..x,P (m+1) y))

theorem integratingFactor_pos (m : ℕ) (x : ℝ) : 0 < integratingFactor m x := Real.exp_pos _
theorem integratingFactor_derivative (m : ℕ) (x : ℝ) :
    HasDerivAt (integratingFactor m) (integratingFactor m x*(-P (m+1) x)) x := by
  have hh := intervalIntegral.integral_hasDerivAt_right
    ((P_continuous (m+1)).intervalIntegrable 0 x)
    (P_continuous (m+1)).stronglyMeasurable.stronglyMeasurableAtFilter
    (P_continuous (m+1)).continuousAt
  exact hh.neg.exp

theorem integratingFactor_continuous (m : ℕ) : Continuous (integratingFactor m) :=
  continuous_iff_continuousAt.mpr (fun x => (integratingFactor_derivative m x).continuousAt)

theorem u_pos_before_zero (m : ℕ) (u v : ℝ → ℝ) (hODE : ODE m u v)
    (c : ℝ) (hc : 0 < c) (hv : ∀ x ∈ Set.Ioo (0:ℝ) c, 0 < v x) :
    ∀ x ∈ Set.Ioc (0:ℝ) c, 0 < u x := by
  let g := fun x => integratingFactor m x*u x
  have hgc : Continuous g := (integratingFactor_continuous m).mul hODE.2.2.1
  have hgd : ∀ x ∈ Set.Ioo (0:ℝ) c,
      HasDerivAt g (integratingFactor m x*P (m+2) x*v x) x := by
    intro x hx
    have h := (integratingFactor_derivative m x).mul ((hODE.2.2.2.2 x hx.1.le).1)
    convert h using 1
    ring
  have hmono : StrictMonoOn g (Set.Icc 0 c) := by
    apply strictMonoOn_of_deriv_pos (convex_Icc _ _) hgc.continuousOn
    intro x hx
    rw [interior_Icc] at hx
    rw [(hgd x hx).deriv]
    exact mul_pos (mul_pos (integratingFactor_pos m x) (P_pos (m+2) hx.1.le)) (hv x hx)
  intro x hx
  have h := hmono ⟨le_rfl,hc.le⟩ ⟨hx.1.le,hx.2⟩ hx.1
  unfold g at h
  rw [hODE.1,mul_zero] at h
  exact pos_of_mul_pos_right h (integratingFactor_pos m x).le

theorem odeWeight_pos_before_zero (m : ℕ) (u v : ℝ → ℝ) (hODE : ODE m u v)
    (c : ℝ) (hc : 0 < c) (hv : ∀ x ∈ Set.Ioo (0:ℝ) c, 0 < v x)
    (he : 0 ≤ v c) (a : Bool) (x : ℝ) (hx : x ∈ Set.Icc (0:ℝ) c) :
    0 < odeWeight m u v a x := by
  by_cases h0 : x=0
  · subst x
    cases a <;> simp [odeWeight,hODE.1,hODE.2.1] <;> exact P_pos _ (by norm_num)
  have hxp : 0 < x := lt_of_le_of_ne hx.1 (Ne.symm h0)
  have hu := u_pos_before_zero m u v hODE c hc hv x ⟨hxp,hx.2⟩
  have hvx : 0 ≤ v x := by
    by_cases hxc : x=c
    · simpa [hxc] using he
    · exact (hv x ⟨hxp,lt_of_le_of_ne hx.2 hxc⟩).le
  cases a
  · exact add_pos_of_pos_of_nonneg (mul_pos (P_pos _ hx.1) hu) (mul_nonneg (P_pos _ hx.1).le hvx)
  · exact add_pos_of_pos_of_nonneg (mul_pos (P_pos _ hx.1) hu) (mul_nonneg (P_pos _ hx.1).le hvx)

theorem P_uniform_lower (j : ℕ) (c x : ℝ) (hx : x ∈ Set.Icc (0:ℝ) c) :
    Real.exp (-c)≤ P j x := by
  unfold P
  have h := single_le_sum (s:=range (j+1)) (f:=fun i => x^i/(i.factorial:ℝ))
    (fun i _ => div_nonneg (pow_nonneg hx.1 _) (by positivity)) (mem_range.mpr (by omega : 0<j+1))
  norm_num at h
  have h1 : Real.exp (-c)≤Real.exp (-x) := Real.exp_le_exp.mpr (by linarith [hx.2])
  have h2 := mul_le_mul_of_nonneg_left h (Real.exp_pos (-x)).le
  rw [mul_one] at h2
  exact le_trans h1 h2

theorem continuous_positive_bound {c : ℝ} (hc : 0 ≤ c) (f : Weight)
    (hcont : ∀ a, ContinuousOn (f a) (Set.Icc 0 c))
    (hpos : ∀ a x, x ∈ Set.Icc (0:ℝ) c → 0 < f a x) : PositiveBound c f := by
  have hne : (Set.Icc (0:ℝ) c).Nonempty := ⟨0,le_rfl,hc⟩
  obtain ⟨a,ha,hmin0⟩ := isCompact_Icc.exists_isMinOn hne (hcont false)
  obtain ⟨b,hb,hmin1⟩ := isCompact_Icc.exists_isMinOn hne (hcont true)
  obtain ⟨d,hd,hmax0⟩ := isCompact_Icc.exists_isMaxOn hne (hcont false)
  obtain ⟨e,he,hmax1⟩ := isCompact_Icc.exists_isMaxOn hne (hcont true)
  refine ⟨min (f false a) (f true b),max (f false d) (f true e),
    lt_min (hpos false a ha) (hpos true b hb),?_⟩
  intro a' x hx
  cases a'
  · exact ⟨le_trans (min_le_left _ _) (hmin0 hx),le_trans (hmax0 hx) (le_max_left _ _)⟩
  · exact ⟨le_trans (min_le_right _ _) (hmin1 hx),le_trans (hmax1 hx) (le_max_right _ _)⟩

theorem ode_uniform_subcritical (m : ℕ) (u v : ℝ → ℝ) (hODE : ODE m u v)
    (c : ℝ) (hc : 0 < c) (hv : ∀ x ∈ Set.Ioo (0:ℝ) c, 0 < v x) (hvc : 0 < v c) :
    PositiveBound c (odeWeight m u v) ∧
      ∃ α : ℝ, 0 ≤ α ∧ α < 1 ∧ Below c (K m c (odeWeight m u v)) (scale α (odeWeight m u v)) := by
  let f := odeWeight m u v
  have hfpos := odeWeight_pos_before_zero m u v hODE c hc hv hvc.le
  have hb := continuous_positive_bound hc.le f (fun a => (odeWeight_continuous m u v hODE a).continuousOn) hfpos
  refine ⟨hb,?_⟩
  obtain ⟨l,H,hl,hLH⟩ := hb
  have hH : 0 < H := lt_of_lt_of_le hl (le_trans (hLH false 0 ⟨le_rfl,hc.le⟩).1
    (hLH false 0 ⟨le_rfl,hc.le⟩).2)
  let d := min (1/2) (Real.exp (-c)*v c/H)
  have hd : 0 < d := lt_min (by norm_num) (div_pos (mul_pos (Real.exp_pos _) hvc) hH)
  have hd' : d≤1/2 := min_le_left _ _
  have hd'' : d≤Real.exp (-c)*v c/H := min_le_right _ _
  refine ⟨1-d,by linarith,by linarith,?_⟩
  intro a x hx
  have hP : Real.exp (-c)≤(if a then P (m+1) x else P (m+2) x) := by
    cases a <;> exact P_uniform_lower _ c x hx
  have h1 := mul_le_mul_of_nonneg_left (hLH a x hx).2 hd.le
  have h2 := (le_div_iff₀ hH).mp hd''
  have h3 := mul_le_mul_of_nonneg_right hP hvc.le
  change K m c f a x ≤ (1-d)*f a x
  rw [ode_kernel_exact m u v hODE c a x hx]
  change f a x-(if a then P (m+1) x else P (m+2) x)*v c ≤ (1-d)*f a x
  linarith

noncomputable def extend (f : Weight) (r s : ℝ) : Weight := fun a x =>
  if x≤ r then f a x else s

theorem extend_left_integral (f : Weight) (r s a b : ℝ) (h : a≤b) (hb : b≤ r) (j : Bool) :
    (∫ x in a..b,extend f r s j x)=∫ x in a..b,f j x := by
  apply intervalIntegral.integral_congr
  intro x hx
  rw [Set.uIcc_of_le h] at hx
  simp [extend,le_trans hx.2 hb]

theorem extend_right_integral (f : Weight) (r s a b : ℝ) (h : a≤b) (ha : r≤a) (j : Bool) :
    (∫ x in a..b,extend f r s j x)=(b-a)*s := by
  calc
    _ = ∫ x in a..b,s := by
      apply intervalIntegral.integral_congr_ae
      filter_upwards with x hx
      rw [Set.uIoc_of_le h] at hx
      simp [extend,not_le.mpr (lt_of_le_of_lt ha hx.1)]
    _ = _ := by rw [intervalIntegral.integral_const,smul_eq_mul]

theorem extend_localInt (f : Weight) (r c s : ℝ) (hr : 0 ≤ r) (hc : r≤ c) (hf : LocalInt r f) :
    LocalInt c (extend f r s) := by
  have h0 : (0:ℝ)∈Set.Icc 0 r := ⟨le_rfl,hr⟩
  have hR : r∈Set.Icc 0 r := ⟨hr,le_rfl⟩
  have hwhole (j : Bool) : IntervalIntegrable (extend f r s j) volume 0 c := by
    have hl := IntervalIntegrable.congr (f:=f j) (g:=extend f r s j)
      (a:=0) (b:=r) (by
        intro x hx
        rw [Set.uIoc_of_le hr] at hx
        simp [extend,hx.2]) (hf j 0 h0 r hR)
    have hh := IntervalIntegrable.congr (f:=fun _=>s) (g:=extend f r s j)
      (a:=r) (b:=c) (by
        intro x hx
        rw [Set.uIoc_of_le hc] at hx
        simp [extend,not_le.mpr hx.1]) (continuous_const.intervalIntegrable (μ:=volume) r c)
    exact hl.trans hh
  intro j a ha b hb
  apply (hwhole j).mono_set
  rw [Set.uIcc_of_le (le_trans hr hc)]
  exact Set.uIcc_subset_Icc ha hb

theorem harmonic_extension_supercritical (m : ℕ) (r c : ℝ) (hr : 0 < r) (hc : r < c)
    (f : Weight) (hf : LocalInt r f) (hfp : PositiveBound r f)
    (hharm : ∀ a x, x ∈ Set.Icc (0:ℝ) r → K m r f a x=f a x) :
    ∃ g : Weight, LocalInt c g ∧ PositiveBound c g ∧
      ∃ β : ℝ, 1<β ∧ Below c (scale β g) (K m c g) := by
  obtain ⟨l,H,hl,hLH⟩ := hfp
  have hH : 0 < H := lt_of_lt_of_le hl (le_trans (hLH false 0 ⟨le_rfl,hr.le⟩).1
    (hLH false 0 ⟨le_rfl,hr.le⟩).2)
  let s := Real.exp (-c)*r*l/2
  have hs : 0 < s := by dsimp [s];positivity
  let g := extend f r s
  have hgi := extend_localInt f r c s hr.le hc.le hf
  have hgp : PositiveBound c g := by
    refine ⟨min l s,max H s,lt_min hl hs,?_⟩
    intro a x hx
    by_cases hxr : x≤ r
    · simp only [g,extend,if_pos hxr]
      exact ⟨le_trans (min_le_left _ _) (hLH a x ⟨hx.1,hxr⟩).1,
        le_trans (hLH a x ⟨hx.1,hxr⟩).2 (le_max_left _ _)⟩
    · simp only [g,extend,if_neg hxr]
      exact ⟨min_le_right _ _,le_max_right _ _⟩
  let d := min 1 (Real.exp (-c)*s*(c-r)/H)
  have hd : 0 < d := lt_min (by norm_num) (div_pos (mul_pos (mul_pos (Real.exp_pos _) hs) (sub_pos.mpr hc)) hH)
  have hd1 : d≤1 := min_le_left _ _
  have hd2 : d≤Real.exp (-c)*s*(c-r)/H := min_le_right _ _
  refine ⟨g,hgi,hgp,1+d,by linarith,?_⟩
  intro a x hx
  have hR : r∈Set.Icc (0:ℝ) c := ⟨hr.le,hc.le⟩
  have h0 : (0:ℝ)∈Set.Icc 0 c := ⟨le_rfl,le_trans hr.le hc.le⟩
  have hC : c∈Set.Icc (0:ℝ) c := ⟨le_trans hr.le hc.le,le_rfl⟩
  by_cases hxr : x≤ r
  · have hp : ∫ y in (0:ℝ)..x,g false y=∫ y in (0:ℝ)..x,f false y :=
      extend_left_integral f r s 0 x hx.1 hxr false
    have hsuf : (∫ y in x..c,g true y)=(∫ y in x..r,f true y)+(c-r)*s := by
      have h := intervalIntegral.integral_add_adjacent_intervals (hgi true x hx r hR) (hgi true r hR c hC)
      rw [extend_left_integral f r s x r hxr le_rfl true,extend_right_integral f r s r c hc.le le_rfl true] at h
      exact h.symm
    have hgx : g a x=f a x := by simp [g,extend,hxr]
    have he : K m c g a x=f a x+(if a then P (m+1) x else P (m+2) x)*((c-r)*s) := by
      unfold K
      rw [hp,hsuf]
      have h := hharm a x ⟨hx.1,hxr⟩
      unfold K at h
      cases a <;> simp at h ⊢ <;> nlinarith
    have hP : Real.exp (-c)≤(if a then P (m+1) x else P (m+2) x) := by cases a <;> exact P_uniform_lower _ c x hx
    have h1 := mul_le_mul_of_nonneg_right hP (mul_nonneg (sub_nonneg.mpr hc.le) hs.le)
    have h2 := mul_le_mul_of_nonneg_left (hLH a x ⟨hx.1,hxr⟩).2 hd.le
    have h3 := (le_div_iff₀ hH).mp hd2
    unfold scale
    rw [hgx,he]
    nlinarith
  · have hxr' : r < x := lt_of_not_ge hxr
    have hgx : g a x=s := by simp [g,extend,hxr]
    have hprefix : r*l≤∫ y in (0:ℝ)..x,g false y := by
      have h1 := intervalIntegral.integral_mono_on (μ:=volume) hr.le
        (continuous_const.intervalIntegrable 0 r) (hf false 0 ⟨le_rfl,hr.le⟩ r ⟨hr.le,le_rfl⟩)
        (fun y hy => (hLH false y hy).1)
      rw [intervalIntegral.integral_const,sub_zero,smul_eq_mul] at h1
      have h2 := intervalIntegral.integral_add_adjacent_intervals (hgi false 0 h0 r hR) (hgi false r hR x hx)
      rw [extend_left_integral f r s 0 r hr.le le_rfl false,
        extend_right_integral f r s r x hxr'.le le_rfl false] at h2
      have h3 := mul_nonneg (sub_nonneg.mpr hxr'.le) hs.le
      linarith
    have hsuffix : 0≤∫ y in x..c,g true y := by
      rw [extend_right_integral f r s x c hx.2 hxr'.le true]
      exact mul_nonneg (sub_nonneg.mpr hx.2) hs.le
    have hP : Real.exp (-c)≤(if a then P m x else P (m+1) x) := by
      cases a <;> exact P_uniform_lower _ c x hx
    have hprod : Real.exp (-c)*r*l≤
        (if a then P m x else P (m+1) x)*(∫ y in (0:ℝ)..x,g false y) := by
      rw [mul_assoc]
      exact mul_le_mul hP hprefix (by positivity) (le_trans (Real.exp_pos _).le hP)
    have hsum : Real.exp (-c)*r*l≤K m c g a x := by
      unfold K
      cases a
      · simp at hprod ⊢
        exact le_trans hprod (le_add_of_nonneg_right (mul_nonneg (P_pos _ hx.1).le hsuffix))
      · simp at hprod ⊢
        exact le_trans hprod (le_add_of_nonneg_right (mul_nonneg (P_pos _ hx.1).le hsuffix))
    unfold scale
    rw [hgx]
    dsimp [s] at hs hsum ⊢
    nlinarith

theorem P0 (x : ℝ) : P 0 x=Real.exp (-x) := by simp [P]
theorem P1 (x : ℝ) : P 1 x=Real.exp (-x)*(1+x) := by norm_num [P,sum_range_succ]
theorem P2 (x : ℝ) : P 2 x=Real.exp (-x)*(1+x+x^2/2) := by norm_num [P,sum_range_succ]

noncomputable def w3 (u v : ℝ → ℝ) (x : ℝ) : ℝ := u x+(1+x)*v x

theorem w3_derivatives (u v : ℝ → ℝ) (hODE : ODE 0 u v)
    (x : ℝ) (hx : 0 ≤ x) :
    HasDerivAt v (-(Real.exp (-x))*w3 u v x) x ∧
    HasDerivAt (w3 u v) ((1-Real.exp (-x)*(x+x^2/2))*v x) x := by
  obtain ⟨hu,hv⟩ := hODE.2.2.2.2 x hx
  norm_num only [Nat.zero_add,P0,P1,P2] at hu hv
  have h1 : HasDerivAt (fun y : ℝ => 1+y) 1 x := by
    simpa using (hasDerivAt_const x (1:ℝ)).add (hasDerivAt_id x)
  constructor
  · convert hv using 1
    unfold w3
    ring
  · have h := hu.add (h1.mul hv)
    convert h using 1
    ring

theorem w3_coefficient_pos (x : ℝ) (hx : 0 ≤ x) :
    0<1-Real.exp (-x)*(x+x^2/2) := by
  have h := Real.sum_le_exp_of_nonneg hx 3
  norm_num [sum_range_succ] at h
  have hlt : x+x^2/2<Real.exp x := by linarith
  have hm := mul_lt_mul_of_pos_left hlt (Real.exp_pos (-x))
  rw [←Real.exp_add,neg_add_cancel,Real.exp_zero] at hm
  linarith

theorem w3_initial (u v : ℝ → ℝ) (hODE : ODE 0 u v) : w3 u v 0=1 := by
  simp [w3,hODE.1,hODE.2.1]

theorem integral_exp_neg (a b : ℝ) :
    (∫ x in a..b,Real.exp (-x))=Real.exp (-a)-Real.exp (-b) := by
  have h : ∀ x : ℝ, HasDerivAt (fun y => -Real.exp (-y)) (Real.exp (-x)) x := by
    intro x
    have h := (hasDerivAt_id x).neg.exp.neg
    convert h using 1
    simp
  have hh := intervalIntegral.integral_eq_sub_of_hasDerivAt (a:=a) (b:=b)
    (fun x _ => h x) ((Real.continuous_exp.comp continuous_neg).intervalIntegrable _ _)
  linarith

theorem k3_exists_zero (u v : ℝ → ℝ) (hODE : ODE 0 u v) : ∃ x : ℝ, 0 < x ∧ v x=0 := by
  by_contra! hn
  have hvpos (x : ℝ) (hx : 0 ≤ x) : 0 < v x := by
    by_cases hx0 : x=0
    · subst x; rw [hODE.2.1]; norm_num
    by_contra! hneg
    have h0 : 0∈Set.Icc (v x) (v 0) := ⟨hneg,by rw [hODE.2.1];norm_num⟩
    obtain ⟨y,hy,hy0⟩ := intermediate_value_Icc' hx hODE.2.2.2.1.continuousOn h0
    by_cases h : y=0
    · rw [h,hODE.2.1] at hy0
      norm_num at hy0
    exact hn y (lt_of_le_of_ne hy.1 (Ne.symm h)) hy0
  have hwc : Continuous (w3 u v) := hODE.2.2.1.add ((continuous_const.add continuous_id).mul hODE.2.2.2.1)
  have hm (a b : ℝ) (ha : 0 ≤ a) (hab : a≤b) :
      StrictMonoOn (w3 u v) (Set.Icc a b) := by
    apply strictMonoOn_of_deriv_pos (convex_Icc _ _) hwc.continuousOn
    intro x hx
    rw [interior_Icc] at hx
    have hx0 := le_trans ha hx.1.le
    rw [(w3_derivatives u v hODE x hx0).2.deriv]
    exact mul_pos (w3_coefficient_pos x hx0) (hvpos x hx0)
  let W := w3 u v 1
  have hW : 1 < W := by
    have h := hm 0 1 (by norm_num) (by norm_num)
      (show (0:ℝ)∈Set.Icc 0 1 from ⟨le_rfl,by norm_num⟩)
      (show (1:ℝ)∈Set.Icc 0 1 from ⟨by norm_num,le_rfl⟩) (by norm_num)
    rw [w3_initial u v hODE] at h
    exact h
  let R := 2*W/(W-1)
  have hR : 1 < R := (lt_div_iff₀ (by linarith : 0<W-1)).mpr (by linarith)
  let b := 1+Real.log R
  have hb : 1 < b := by have h := Real.log_pos hR;dsimp [b];linarith
  have hbw : Real.exp (-b)=Real.exp (-1)/R := by
    unfold b
    rw [show -(1+Real.log R)= -1-Real.log R by ring,Real.exp_sub,Real.exp_log (by linarith)]
  have hlow1 : (∫ x in (0:ℝ)..1,Real.exp (-x))≤∫ x in (0:ℝ)..1,Real.exp (-x)*w3 u v x := by
    apply intervalIntegral.integral_mono_on (by norm_num) ((Real.continuous_exp.comp continuous_neg).intervalIntegrable _ _)
      (((Real.continuous_exp.comp continuous_neg).mul hwc).intervalIntegrable _ _)
    intro x hx
    have hh : 1≤w3 u v x := by
      have he := (hm 0 1 (by norm_num) (by norm_num)).monotoneOn (show (0:ℝ)∈Set.Icc 0 1 from ⟨le_rfl,by norm_num⟩)
        hx hx.1
      simpa [w3_initial u v hODE] using he
    have h := mul_le_mul_of_nonneg_left hh (Real.exp_pos (-x)).le
    simpa using h
  have hlow2 : (∫ x in (1:ℝ)..b,W*Real.exp (-x))≤∫ x in (1:ℝ)..b,Real.exp (-x)*w3 u v x := by
    apply intervalIntegral.integral_mono_on hb.le ((continuous_const.mul (Real.continuous_exp.comp continuous_neg)).intervalIntegrable _ _)
      (((Real.continuous_exp.comp continuous_neg).mul hwc).intervalIntegrable _ _)
    intro x hx
    have hh : W≤w3 u v x := (hm 1 b (by norm_num) hb.le).monotoneOn ⟨le_rfl,hb.le⟩ hx hx.1
    have h := mul_le_mul_of_nonneg_left hh (Real.exp_pos (-x)).le
    change W*Real.exp (-x)≤Real.exp (-x)*w3 u v x
    rwa [mul_comm W]
  have hcont : Continuous (fun x => Real.exp (-x)*w3 u v x) := (Real.continuous_exp.comp continuous_neg).mul hwc
  have hsum := intervalIntegral.integral_add_adjacent_intervals (hcont.intervalIntegrable (μ:=volume) 0 1)
    (hcont.intervalIntegrable 1 b)
  have hder := intervalIntegral.integral_eq_sub_of_hasDerivAt (a:=0) (b:=b)
    (f:=fun x => -v x) (f':=fun x=>Real.exp (-x)*w3 u v x)
    (fun x hx => by
      rw [Set.uIcc_of_le (by linarith : 0≤b)] at hx
      have h := (w3_derivatives u v hODE x hx.1).1.neg
      convert h using 1
      ring)
    (hcont.intervalIntegrable 0 b)
  simp only [hODE.2.1] at hder
  rw [intervalIntegral.integral_const_mul,integral_exp_neg, hbw] at hlow2
  rw [integral_exp_neg,neg_zero,Real.exp_zero] at hlow1
  have hcalc : W*(Real.exp (-1)/R)=(W-1)*Real.exp (-1)/2 := by
    unfold R
    field_simp
  rw [mul_sub,hcalc] at hlow2
  have hcontra := mul_pos (sub_pos.mpr hW) (Real.exp_pos (-1))
  have hV := hvpos b (by linarith)
  linarith

theorem k3_first_zero_exists (u v : ℝ → ℝ) (hODE : ODE 0 u v) :
    ∃ c : ℝ, 0 < c ∧ v c=0 ∧ ∀ x ∈ Set.Ioo (0:ℝ) c, 0 < v x := by
  obtain ⟨b,hb,hv⟩ := k3_exists_zero u v hODE
  let Z : Set ℝ := Set.Icc 0 b ∩ {x | v x=0}
  have hZ : IsCompact Z := isCompact_Icc.inter_right (isClosed_eq hODE.2.2.2.1 continuous_const)
  have hne : Z.Nonempty := ⟨b,⟨hb.le,le_rfl⟩,hv⟩
  obtain ⟨c,hc,hmin⟩ := hZ.exists_isMinOn hne continuous_id.continuousOn
  have hc' : 0 < c := by
    have h0 := hc.1.1
    by_contra! hh
    have he : c=0 := by linarith
    have hz : v c=0 := hc.2
    rw [he,hODE.2.1] at hz
    norm_num at hz
  refine ⟨c,hc',hc.2,?_⟩
  intro x hx
  by_contra! hneg
  obtain ⟨y,hy,hvy⟩ := intermediate_value_Icc' hx.1.le hODE.2.2.2.1.continuousOn
    (show (0:ℝ)∈Set.Icc (v x) (v 0) from ⟨hneg,by rw [hODE.2.1];norm_num⟩)
  have hyZ : y∈Z := ⟨⟨hy.1,le_trans (le_trans hy.2 hx.2.le) hc.1.2⟩,hvy⟩
  have h := hmin hyZ
  change c≤y at h
  linarith [hy.2,hx.2]

#print axioms P_continuous
#print axioms P_pos
#print axioms P_le_succ
#print axioms P_strict_succ
#print axioms P_lt_one
#print axioms P_le_one
#print axioms scale_localInt
#print axioms K_monotone
#print axioms K_scale
#print axioms kernel_no_sub_and_super
#print axioms odeWeight_continuous
#print axioms odeWeight_localInt
#print axioms odeWeight_prefix
#print axioms odeWeight_suffix
#print axioms ode_kernel_exact
#print axioms ode_harmonic_at_zero
#print axioms integratingFactor_pos
#print axioms integratingFactor_derivative
#print axioms integratingFactor_continuous
#print axioms u_pos_before_zero
#print axioms odeWeight_pos_before_zero
#print axioms P_uniform_lower
#print axioms continuous_positive_bound
#print axioms ode_uniform_subcritical
#print axioms extend_left_integral
#print axioms extend_right_integral
#print axioms extend_localInt
#print axioms harmonic_extension_supercritical
#print axioms P0
#print axioms P1
#print axioms P2
#print axioms w3_derivatives
#print axioms w3_coefficient_pos
#print axioms w3_initial
#print axioms integral_exp_neg
#print axioms k3_exists_zero
#print axioms k3_first_zero_exists
end Hermon
