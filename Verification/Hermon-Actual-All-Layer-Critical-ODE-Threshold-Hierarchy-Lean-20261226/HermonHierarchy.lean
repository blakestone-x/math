import HermonODE
open scoped BigOperators Topology
open MeasureTheory Filter Finset Set
namespace Hermon

def FirstZero (v : ℝ → ℝ) (c : ℝ) : Prop :=
  0 < c ∧ v c=0 ∧ ∀ x ∈ Set.Ioo (0:ℝ) c, 0 < v x

theorem firstZero_of_exists_zero (v : ℝ → ℝ) (hv : Continuous v) (hv0 : v 0=1)
    (hex : ∃ c : ℝ, 0 < c ∧ v c=0) : ∃ c, FirstZero v c := by
  obtain ⟨b,hb,hvb⟩ := hex
  let Z : Set ℝ := Set.Icc 0 b∩{x | v x=0}
  have hZ : IsCompact Z := isCompact_Icc.inter_right (isClosed_eq hv continuous_const)
  have hne : Z.Nonempty := ⟨b,⟨hb.le,le_rfl⟩,hvb⟩
  obtain ⟨c,hc,hmin⟩ := hZ.exists_isMinOn hne continuous_id.continuousOn
  have hc' : 0 < c := by
    have h0 := hc.1.1
    by_contra! hh
    have he : c=0 := by linarith
    have hz : v c=0 := hc.2
    rw [he,hv0] at hz
    norm_num at hz
  refine ⟨c,hc',hc.2,?_⟩
  intro x hx
  by_contra! hneg
  obtain ⟨y,hy,hvy⟩ := intermediate_value_Icc' hx.1.le hv.continuousOn
    (show (0:ℝ)∈Set.Icc (v x) (v 0) from ⟨hneg,by rw [hv0];norm_num⟩)
  have hyZ : y ∈ Z := ⟨⟨hy.1,le_trans (le_trans hy.2 hx.2.le) hc.1.2⟩,hvy⟩
  have h := hmin hyZ
  change c ≤ y at h
  linarith [hy.2,hx.2]

theorem firstZero_unique {v : ℝ → ℝ} {c d : ℝ} (hc : FirstZero v c) (hd : FirstZero v d) :
    c=d := by
  obtain ⟨hc0,hcv,hcpos⟩ := hc
  obtain ⟨hd0,hdv,hdpos⟩ := hd
  rcases lt_trichotomy c d with h|h|h
  · have hh := hdpos c ⟨hc0,h⟩
    linarith
  · exact h
  · have hh := hcpos d ⟨hd0,h⟩
    linarith

theorem nozero_positive (v : ℝ → ℝ) (hv : Continuous v) (hv0 : v 0=1)
    (hn : ∀ x>0, v x≠0) : ∀ x≥0, 0 < v x := by
  intro x hx
  by_cases h0 : x=0
  · rw [h0,hv0]; norm_num
  by_contra! hneg
  obtain ⟨y,hy,hvy⟩ := intermediate_value_Icc' hx hv.continuousOn
    (show (0:ℝ)∈Set.Icc (v x) (v 0) from ⟨hneg,by rw [hv0];norm_num⟩)
  by_cases h : y=0
  · rw [h,hv0] at hvy; norm_num at hvy
  exact hn y (lt_of_le_of_ne hy.1 (Ne.symm h)) hvy

theorem K_mono_layer {c : ℝ} (m n : ℕ) (hmn : m≤ n) (f : Weight)
    (hfn : ∀ a x, x ∈ Set.Icc (0:ℝ) c → 0 ≤ f a x) :
    Below c (K m c f) (K n c f) := by
  intro a x hx
  have hP (i j : ℕ) (hij : i≤ j) : P i x≤ P j x := by
    induction j, hij using Nat.le_induction with
    | base => exact le_rfl
    | succ k hk ih => exact le_trans ih (P_le_succ k hx.1)
  have hlo : 0≤∫ y in (0:ℝ)..x,f false y :=
    intervalIntegral.integral_nonneg hx.1 (fun y hy=>hfn false y ⟨hy.1,le_trans hy.2 hx.2⟩)
  have hhi : 0≤∫ y in x..c,f true y :=
    intervalIntegral.integral_nonneg hx.2 (fun y hy=>hfn true y ⟨le_trans hx.1 hy.1,hy.2⟩)
  cases a
  · exact add_le_add (mul_le_mul_of_nonneg_right (hP _ _ (by omega)) hlo)
      (mul_le_mul_of_nonneg_right (hP _ _ (by omega)) hhi)
  · exact add_le_add (mul_le_mul_of_nonneg_right (hP _ _ (by omega)) hlo)
      (mul_le_mul_of_nonneg_right (hP _ _ (by omega)) hhi)

theorem harmonic_of_firstZero (m : ℕ) (u v : ℝ → ℝ) (hODE : ODE m u v)
    (c : ℝ) (hc : FirstZero v c) :
    LocalInt c (odeWeight m u v) ∧ PositiveBound c (odeWeight m u v) ∧
    ∀ a x, x ∈ Set.Icc (0:ℝ) c → K m c (odeWeight m u v) a x=odeWeight m u v a x := by
  obtain ⟨hc0,hvc,hvpos⟩ := hc
  refine ⟨odeWeight_localInt m u v hODE c,?_,?_⟩
  · apply continuous_positive_bound hc0.le _
      (fun a => (odeWeight_continuous m u v hODE a).continuousOn)
    exact odeWeight_pos_before_zero m u v hODE c hc0 hvpos (by rw [hvc])
  · exact ode_harmonic_at_zero m u v hODE c hvc

theorem all_layers_first_zero (u3 v3 : ℝ → ℝ) (h3 : ODE 0 u3 v3)
    (m : ℕ) (u v : ℝ → ℝ) (hODE : ODE m u v) :
    ∃ c, FirstZero v c := by
  apply firstZero_of_exists_zero v hODE.2.2.2.1 hODE.2.1
  by_contra! hn
  obtain ⟨r,hr,hvr,hpos⟩ := k3_first_zero_exists u3 v3 h3
  have hzero : FirstZero v3 r := ⟨hr,hvr,hpos⟩
  obtain ⟨hfint,hfpos,hh⟩ := harmonic_of_firstZero 0 u3 v3 h3 r hzero
  let c := r+1
  have hc : r<c := by dsimp [c];linarith
  obtain ⟨g,hgint,hgp,β,hβ,hsuper⟩ := harmonic_extension_supercritical 0 r c hr hc
    (odeWeight 0 u3 v3) hfint hfpos hh
  have hvpos := nozero_positive v hODE.2.2.2.1 hODE.2.1 hn
  have hc0 : 0 < c := by linarith
  obtain ⟨hfp,α,hα,hα1,hsub⟩ := ode_uniform_subcritical m u v hODE c hc0
    (fun x hx => hvpos x hx.1.le) (hvpos c hc0.le)
  have hgn : ∀ a x, x ∈ Set.Icc (0:ℝ) c → 0 ≤ g a x := by
    obtain ⟨l,h,hl,hb⟩ := hgp
    intro a x hx
    exact le_trans hl.le (hb a x hx).1
  have hsupm : Below c (scale β g) (K m c g) := by
    intro a x hx
    exact le_trans (hsuper a x hx) (K_mono_layer 0 m (Nat.zero_le m) g hgn a x hx)
  exact kernel_no_sub_and_super hc0.le m (odeWeight m u v) g
    (odeWeight_localInt m u v hODE c) hgint hfp hgp α β hα (by linarith) (by linarith) hsub hsupm

theorem root_subcritical_before (m : ℕ) (u v : ℝ → ℝ) (hODE : ODE m u v)
    (r : ℝ) (hr : FirstZero v r) (c : ℝ) (hc : 0 < c) (hcr : c < r) :
    PositiveBound c (odeWeight m u v) ∧
    ∃ α : ℝ, 0 ≤ α ∧ α < 1 ∧ Below c (K m c (odeWeight m u v)) (scale α (odeWeight m u v)) := by
  exact ode_uniform_subcritical m u v hODE c hc
    (fun x hx => hr.2.2 x ⟨hx.1,lt_trans hx.2 hcr⟩)
    (hr.2.2 c ⟨hc,hcr⟩)

theorem firstZero_layer_monotone (m n : ℕ) (hmn : m≤ n)
    (u v U V : ℝ → ℝ) (hODE : ODE m u v) (hODE' : ODE n U V)
    (r s : ℝ) (hr : FirstZero v r) (hs : FirstZero V s) : s≤ r := by
  by_contra! h
  let c := (r+s)/2
  have hc : r<c := by dsimp [c];linarith
  have hcs : c<s := by dsimp [c];linarith
  have hc0 : 0 < c := by linarith [hr.1]
  obtain ⟨hfint,hfp,hh⟩ := harmonic_of_firstZero m u v hODE r hr
  obtain ⟨g,hgint,hgp,β,hβ,hsuper⟩ := harmonic_extension_supercritical m r c hr.1 hc
    (odeWeight m u v) hfint hfp hh
  obtain ⟨hUp,α,hα,hα1,hsub⟩ := root_subcritical_before n U V hODE' s hs c hc0 hcs
  have hgn : ∀ a x, x ∈ Set.Icc (0:ℝ) c → 0 ≤ g a x := by
    obtain ⟨l,h,hl,hb⟩ := hgp
    intro a x hx
    exact le_trans hl.le (hb a x hx).1
  have hsupn : Below c (scale β g) (K n c g) := by
    intro a x hx
    exact le_trans (hsuper a x hx) (K_mono_layer m n hmn g hgn a x hx)
  exact kernel_no_sub_and_super hc0.le n (odeWeight n U V) g
    (odeWeight_localInt n U V hODE' c) hgint hUp hgp α β hα (by linarith) (by linarith) hsub hsupn

theorem K_continuous (m : ℕ) (c : ℝ) (f : Weight) (hf : ∀ a, Continuous (f a))
    (a : Bool) : Continuous (K m c f a) := by
  have hp (j : Bool) : Continuous fun x => ∫ y in (0:ℝ)..x,f j y :=
    intervalIntegral.continuous_primitive (fun s t => (hf j).intervalIntegrable s t) 0
  have hs : Continuous fun x => ∫ y in x..c,f true y := by
    have he : (fun x => ∫ y in x..c,f true y) =
        (fun x => (∫ y in (0:ℝ)..c,f true y)-(∫ y in (0:ℝ)..x,f true y)) := by
      funext x
      have h := intervalIntegral.integral_add_adjacent_intervals ((hf true).intervalIntegrable (μ:=volume) 0 x)
        ((hf true).intervalIntegrable x c)
      linarith
    rw [he]
    exact continuous_const.sub (hp true)
  cases a
  · exact ((P_continuous _).mul (hp false)).add ((P_continuous _).mul hs)
  · exact ((P_continuous _).mul (hp false)).add ((P_continuous _).mul hs)

theorem K_sub_continuous (m : ℕ) (c : ℝ) (f g : Weight)
    (hf : ∀ a,Continuous (f a)) (hg : ∀ a,Continuous (g a))
    (a : Bool) (x : ℝ) :
    K m c (fun j y => f j y-g j y) a x=K m c f a x-K m c g a x := by
  unfold K
  rw [intervalIntegral.integral_sub ((hf false).intervalIntegrable _ _) ((hg false).intervalIntegrable _ _),
    intervalIntegral.integral_sub ((hf true).intervalIntegrable _ _) ((hg true).intervalIntegrable _ _)]
  cases a <;> simp <;> ring

theorem K_strict_layer_at_positive (m : ℕ) (c : ℝ) (f : Weight)
    (hf : LocalInt c f) (hfp : PositiveBound c f)
    (a : Bool) (x : ℝ) (hx : x ∈ Set.Icc (0:ℝ) c) (hx0 : 0 < x) :
    K m c f a x< K (m+1) c f a x := by
  obtain ⟨l,H,hl,hLH⟩ := hfp
  have h0 : (0:ℝ)∈Set.Icc 0 c := ⟨le_rfl,le_trans hx.1 hx.2⟩
  have hpre : 0<∫ y in (0:ℝ)..x,f false y := by
    have h := intervalIntegral.integral_mono_on (μ:=volume) hx.1 (continuous_const.intervalIntegrable 0 x)
      (hf false 0 h0 x hx) (fun y hy => (hLH false y ⟨hy.1,le_trans hy.2 hx.2⟩).1)
    rw [intervalIntegral.integral_const,sub_zero,smul_eq_mul] at h
    exact lt_of_lt_of_le (mul_pos hx0 hl) h
  have hsuf : 0≤∫ y in x..c,f true y :=
    intervalIntegral.integral_nonneg hx.2 (fun y hy => le_trans hl.le (hLH true y ⟨le_trans hx.1 hy.1,hy.2⟩).1)
  cases a
  · exact add_lt_add_of_lt_of_le (mul_lt_mul_of_pos_right (P_strict_succ (m+1) hx0) hpre)
      (mul_le_mul_of_nonneg_right (P_le_succ (m+2) hx.1) hsuf)
  · exact add_lt_add_of_lt_of_le (mul_lt_mul_of_pos_right (P_strict_succ m hx0) hpre)
      (mul_le_mul_of_nonneg_right (P_le_succ (m+1) hx.1) hsuf)

theorem K_positive_from_positive_interior (m : ℕ) (c : ℝ) (hc : 0 < c) (f : Weight)
    (hf : ∀ a,Continuous (f a))
    (hfn : ∀ a x, x ∈ Set.Icc (0:ℝ) c → 0 ≤ f a x)
    (hfp : ∀ a x, x ∈ Set.Ioc (0:ℝ) c → 0 < f a x)
    (a : Bool) (x : ℝ) (hx : x ∈ Set.Icc (0:ℝ) c) :
    0 < K m c f a x := by
  have hlo : 0≤∫ y in (0:ℝ)..x,f false y :=
    intervalIntegral.integral_nonneg hx.1 (fun y hy=>hfn false y ⟨hy.1,le_trans hy.2 hx.2⟩)
  have hhi : 0≤∫ y in x..c,f true y :=
    intervalIntegral.integral_nonneg hx.2 (fun y hy=>hfn true y ⟨le_trans hx.1 hy.1,hy.2⟩)
  by_cases hx0 : 0 < x
  · have hpos : 0<∫ y in (0:ℝ)..x,f false y := intervalIntegral.integral_pos hx0
      (hf false).continuousOn (fun y hy=>hfn false y ⟨hy.1.le,le_trans hy.2 hx.2⟩)
      ⟨x, ⟨hx.1,le_rfl⟩, hfp false x ⟨hx0,hx.2⟩⟩
    cases a
    · exact add_pos_of_pos_of_nonneg (mul_pos (P_pos _ hx.1) hpos) (mul_nonneg (P_pos _ hx.1).le hhi)
    · exact add_pos_of_pos_of_nonneg (mul_pos (P_pos _ hx.1) hpos) (mul_nonneg (P_pos _ hx.1).le hhi)
  · have hxzero : x=0 := by linarith [hx.1]
    have hpos : 0<∫ y in x..c,f true y := by
      rw [hxzero]
      exact intervalIntegral.integral_pos hc (hf true).continuousOn
        (fun y hy=>hfn true y ⟨hy.1.le,hy.2⟩) ⟨c,⟨hc.le,le_rfl⟩,hfp true c ⟨hc,le_rfl⟩⟩
    cases a
    · exact add_pos_of_nonneg_of_pos (mul_nonneg (P_pos _ hx.1).le hlo) (mul_pos (P_pos _ hx.1) hpos)
    · exact add_pos_of_nonneg_of_pos (mul_nonneg (P_pos _ hx.1).le hlo) (mul_pos (P_pos _ hx.1) hpos)

theorem strict_adjacent_supercritical (m : ℕ) (c : ℝ) (hc : 0 < c) (f : Weight)
    (hf : ∀ a,Continuous (f a)) (hfp : PositiveBound c f)
    (hharm : ∀ a x, x ∈ Set.Icc (0:ℝ) c → K m c f a x=f a x) :
    ∃ g : Weight, LocalInt c g ∧ PositiveBound c g ∧
      ∃ β : ℝ, 1<β ∧ Below c (scale β g) (K (m+1) c g) := by
  let g := K (m+1) c f
  let d : Weight := fun a x => g a x-f a x
  have hfi : LocalInt c f := fun a s _ t _ => (hf a).intervalIntegrable s t
  have hgc : ∀ a,Continuous (g a) := K_continuous (m+1) c f hf
  have hdc : ∀ a,Continuous (d a) := fun a=>(hgc a).sub (hf a)
  have hfn : ∀ a x, x ∈ Set.Icc (0:ℝ) c → 0 ≤ f a x := by
    obtain ⟨l,H,hl,hLH⟩ := hfp
    intro a x hx; exact le_trans hl.le (hLH a x hx).1
  have hbelow : Below c f g := by
    intro a x hx
    rw [←hharm a x hx]
    exact K_mono_layer m (m+1) (by omega) f hfn a x hx
  have hstrict : ∀ a x, x ∈ Set.Ioc (0:ℝ) c → f a x<g a x := by
    intro a x hx
    rw [←hharm a x ⟨hx.1.le,hx.2⟩]
    exact K_strict_layer_at_positive m c f hfi hfp a x ⟨hx.1.le,hx.2⟩ hx.1
  have hgp : PositiveBound c g := by
    apply continuous_positive_bound hc.le g (fun a=>(hgc a).continuousOn)
    obtain ⟨l,H,hl,hLH⟩ := hfp
    intro a x hx
    exact lt_of_lt_of_le hl (le_trans (hLH a x hx).1 (hbelow a x hx))
  have hKdp : ∀ a x, x ∈ Set.Icc (0:ℝ) c → 0 < K (m+1) c d a x :=
    K_positive_from_positive_interior (m+1) c hc d hdc
      (fun a x hx => sub_nonneg.mpr (hbelow a x hx)) (fun a x hx=>sub_pos.mpr (hstrict a x hx))
  have hKdb := continuous_positive_bound hc.le (K (m+1) c d)
    (fun a=>(K_continuous (m+1) c d hdc a).continuousOn) hKdp
  refine ⟨g,fun a s _ t _ => (hgc a).intervalIntegrable s t,hgp,?_⟩
  obtain ⟨l,H,hl,hLH⟩ := hgp
  obtain ⟨e,E,he,hE⟩ := hKdb
  have hH : 0 < H := lt_of_lt_of_le hl (le_trans (hLH false 0 ⟨le_rfl,hc.le⟩).1
    (hLH false 0 ⟨le_rfl,hc.le⟩).2)
  let δ := e/H
  have hδ : 0 < δ := div_pos he hH
  refine ⟨1+δ,by linarith,?_⟩
  intro a x hx
  have hK := K_sub_continuous (m+1) c g f hgc hf a x
  change K (m+1) c d a x=K (m+1) c g a x-g a x at hK
  have he' := (hE a x hx).1
  have hmul := mul_le_mul_of_nonneg_left (hLH a x hx).2 hδ.le
  have hcalc : δ*H=e := by unfold δ;field_simp
  rw [hcalc] at hmul
  unfold scale
  linarith

theorem firstZero_strict_adjacent (m : ℕ) (u v U V : ℝ → ℝ)
    (hODE : ODE m u v) (hODE' : ODE (m+1) U V)
    (r s : ℝ) (hr : FirstZero v r) (hs : FirstZero V s) : s < r := by
  by_contra! h
  obtain ⟨hfint,hfp,hh⟩ := harmonic_of_firstZero m u v hODE r hr
  obtain ⟨g,hgi,hgp,β,hβ,hsuper⟩ := strict_adjacent_supercritical m r hr.1
    (odeWeight m u v) (odeWeight_continuous m u v hODE) hfp hh
  by_cases hrs : r=s
  · subst s
    obtain ⟨hUi,hUp,hU⟩ := harmonic_of_firstZero (m+1) U V hODE' r hs
    have hsub : Below r (K (m+1) r (odeWeight (m+1) U V)) (scale 1 (odeWeight (m+1) U V)) := by
      intro a x hx
      rw [hU a x hx]
      simp [scale]
    exact kernel_no_sub_and_super hr.1.le (m+1) (odeWeight (m+1) U V) g hUi hgi hUp hgp
      1 β (by norm_num) (by linarith) hβ hsub hsuper
  · obtain ⟨hUp,α,hα,hα1,hsub⟩ := root_subcritical_before (m+1) U V hODE' s hs r hr.1 (lt_of_le_of_ne h hrs)
    exact kernel_no_sub_and_super hr.1.le (m+1) (odeWeight (m+1) U V) g
      (odeWeight_localInt (m+1) U V hODE' r) hgi hUp hgp α β hα (by linarith) (by linarith) hsub hsuper

def oneWeight : Weight := fun _ _ => 1

theorem K_one_formula (m : ℕ) (c x : ℝ) (a : Bool) :
    K m c oneWeight a x=
      (if a then P m x else P (m+1) x)*x+
      (if a then P (m+1) x else P (m+2) x)*(c-x) := by
  unfold K oneWeight
  simp only [intervalIntegral.integral_const,smul_eq_mul,mul_one,sub_zero]
  cases a <;> rfl

theorem K_one_at_one_le (m : ℕ) (a : Bool) (x : ℝ) (hx : x ∈ Set.Icc (0:ℝ) 1) :
    K m 1 oneWeight a x≤ 1 := by
  rw [K_one_formula]
  have h1 : (if a then P m x else P (m+1) x)≤ 1 := by cases a <;> exact P_le_one _ hx.1
  have h2 : (if a then P (m+1) x else P (m+2) x)≤ 1 := by cases a <;> exact P_le_one _ hx.1
  have h3 := mul_le_mul_of_nonneg_right h1 hx.1
  have h4 := mul_le_mul_of_nonneg_right h2 (sub_nonneg.mpr hx.2)
  linarith

theorem K_one_at_one_strict (m : ℕ) (a : Bool) (x : ℝ) (hx : x ∈ Set.Icc (0:ℝ) 1)
    (hx0 : 0 < x) : K m 1 oneWeight a x<1 := by
  rw [K_one_formula]
  have h1 : (if a then P m x else P (m+1) x)<1 := by cases a <;> exact P_lt_one _ hx0
  have h2 : (if a then P (m+1) x else P (m+2) x)≤ 1 := by cases a <;> exact P_le_one _ hx.1
  have h3 := mul_lt_mul_of_pos_right h1 hx0
  have h4 := mul_le_mul_of_nonneg_right h2 (sub_nonneg.mpr hx.2)
  linarith

theorem K_one_at_one_nonneg (m : ℕ) (a : Bool) (x : ℝ) (hx : x ∈ Set.Icc (0:ℝ) 1) :
    0 ≤ K m 1 oneWeight a x := by
  rw [K_one_formula]
  have h1 : 0≤(if a then P m x else P (m+1) x) := by cases a <;> exact (P_pos _ hx.1).le
  have h2 : 0≤(if a then P (m+1) x else P (m+2) x) := by cases a <;> exact (P_pos _ hx.1).le
  exact add_nonneg (mul_nonneg h1 hx.1) (mul_nonneg h2 (sub_nonneg.mpr hx.2))

theorem P_zero (m : ℕ) : P m 0=1 := by
  unfold P
  rw [neg_zero,Real.exp_zero,one_mul,sum_eq_single 0]
  · norm_num
  · intro i hi hne
    simp [zero_pow hne]
  · intro h; exact False.elim (h (mem_range.mpr (by omega)))

theorem K_squared_one_strict_at_one (m : ℕ) (a : Bool) (x : ℝ) (hx : x ∈ Set.Icc (0:ℝ) 1) :
    K m 1 (K m 1 oneWeight) a x<1 := by
  have hcont (j : Bool) : Continuous (K m 1 oneWeight j) :=
    K_continuous m 1 oneWeight (fun _=>continuous_const) j
  by_cases hx0 : 0 < x
  · have hle : Below 1 (K m 1 oneWeight) oneWeight := K_one_at_one_le m
    have hh := K_monotone (fun j s _ t _ => (hcont j).intervalIntegrable s t)
      (fun j s _ t _ => continuous_const.intervalIntegrable s t) hle m a x hx
    exact lt_of_le_of_lt hh (K_one_at_one_strict m a x hx hx0)
  · have hzero : x=0 := by linarith [hx.1]
    subst x
    have hpos : 0<∫ y in (0:ℝ)..1,1-K m 1 oneWeight true y := by
      apply intervalIntegral.integral_pos (by norm_num) (continuous_const.sub (hcont true)).continuousOn
      · intro y hy; exact sub_nonneg.mpr (K_one_at_one_le m true y ⟨hy.1.le,hy.2⟩)
      · exact ⟨1,⟨by norm_num,le_rfl⟩,sub_pos.mpr (K_one_at_one_strict m true 1 ⟨by norm_num,le_rfl⟩ (by norm_num))⟩
    rw [intervalIntegral.integral_sub (continuous_const.intervalIntegrable _ _) ((hcont true).intervalIntegrable _ _),
      intervalIntegral.integral_const] at hpos
    norm_num at hpos
    unfold K
    cases a <;> simpa [P_zero] using hpos

theorem K_add_continuous (m : ℕ) (c : ℝ) (f g : Weight)
    (hf : ∀ a,Continuous (f a)) (hg : ∀ a,Continuous (g a))
    (a : Bool) (x : ℝ) :
    K m c (fun j y => f j y+g j y) a x=K m c f a x+K m c g a x := by
  unfold K
  rw [intervalIntegral.integral_add ((hf false).intervalIntegrable _ _) ((hg false).intervalIntegrable _ _),
    intervalIntegral.integral_add ((hf true).intervalIntegrable _ _) ((hg true).intervalIntegrable _ _)]
  cases a <;> simp <;> ring

theorem c_one_strict_subcritical (m : ℕ) :
    ∃ f : Weight, LocalInt 1 f ∧ PositiveBound 1 f ∧
      ∃ α : ℝ, 0 ≤ α ∧ α < 1 ∧ Below 1 (K m 1 f) (scale α f) := by
  let h := K m 1 oneWeight
  let f : Weight := fun a x => 1+h a x
  let d : Weight := fun a x => 1-K m 1 h a x
  have hhc (a : Bool) : Continuous (h a) := K_continuous m 1 oneWeight (fun _=>continuous_const) a
  have hfc (a : Bool) : Continuous (f a) := continuous_const.add (hhc a)
  have hdc (a : Bool) : Continuous (d a) := continuous_const.sub (K_continuous m 1 h hhc a)
  have hdpos : ∀ a x, x ∈ Set.Icc (0:ℝ) 1 → 0 < d a x :=
    fun a x hx => sub_pos.mpr (K_squared_one_strict_at_one m a x hx)
  have hdb := continuous_positive_bound (by norm_num : (0:ℝ)≤ 1) d
    (fun a => (hdc a).continuousOn) hdpos
  obtain ⟨l,H,hl,hLH⟩ := hdb
  let δ := min (1/2) (l/2)
  have hδ : 0 < δ := lt_min (by norm_num) (by positivity)
  have hδ1 : δ≤ 1/2 := min_le_left _ _
  have hδ2 : δ≤l/2 := min_le_right _ _
  have hfb : ∀ a x, x ∈ Set.Icc (0:ℝ) 1 → 1≤ f a x ∧ f a x≤2 := by
    intro a x hx
    have h1 := K_one_at_one_nonneg m a x hx
    have h2 := K_one_at_one_le m a x hx
    change 1≤ 1+K m 1 oneWeight a x ∧ 1+K m 1 oneWeight a x≤2
    constructor <;> linarith
  refine ⟨f,fun a x _ y _ => (hfc a).intervalIntegrable x y,⟨1,2,by norm_num,hfb⟩,
    1-δ,by linarith,by linarith,?_⟩
  intro a x hx
  have hK : K m 1 f a x=f a x-d a x := by
    change K m 1 (fun a x=>oneWeight a x+h a x) a x=_
    rw [K_add_continuous m 1 oneWeight h (fun _=>continuous_const) hhc]
    change h a x+K m 1 h a x=_
    unfold f d
    ring
  have h1 := mul_le_mul_of_nonneg_left (hfb a x hx).2 hδ.le
  have h2 := (hLH a x hx).1
  unfold scale
  rw [hK]
  linarith

theorem firstZero_gt_one (m : ℕ) (u v : ℝ → ℝ) (hODE : ODE m u v) (r : ℝ)
    (hr : FirstZero v r) : 1 < r := by
  by_contra! h
  obtain ⟨f,hfi,hfp,α,hα,hα1,hsub⟩ := c_one_strict_subcritical m
  obtain ⟨hUi,hUp,hU⟩ := harmonic_of_firstZero m u v hODE r hr
  by_cases h1 : r=1
  · subst r
    have hsuper : Below 1 (scale 1 (odeWeight m u v)) (K m 1 (odeWeight m u v)) := by
      intro a x hx
      rw [hU a x hx]
      simp [scale]
    exact kernel_no_sub_and_super (by norm_num) m f (odeWeight m u v) hfi hUi hfp hUp α 1 hα
      (by norm_num) hα1 hsub hsuper
  · obtain ⟨g,hgi,hgp,β,hβ,hsuper⟩ := harmonic_extension_supercritical m r 1 hr.1
      (lt_of_le_of_ne h h1) (odeWeight m u v) hUi hUp hU
    exact kernel_no_sub_and_super (by norm_num) m f g hfi hgi hfp hgp α β hα
      (by linarith) (by linarith) hsub hsuper

theorem poisson_tail_monotone (x c : ℝ) (hx : 0 ≤ x) (hxc : x≤ c) (j : ℕ) :
    Real.exp x-(∑ i ∈ range j,x^i/(i.factorial:ℝ)) ≤
      Real.exp c-(∑ i ∈ range j,c^i/(i.factorial:ℝ)) := by
  have hxsum := Real.summable_pow_div_factorial x
  have hcsum := Real.summable_pow_div_factorial c
  have heX := (NormedSpace.expSeries_div_hasSum_exp x).tsum_eq
  have heC := (NormedSpace.expSeries_div_hasSum_exp c).tsum_eq
  rw [←Real.exp_eq_exp_ℝ] at heX heC
  have hX := hxsum.sum_add_tsum_nat_add j
  have hC := hcsum.sum_add_tsum_nat_add j
  rw [heX] at hX
  rw [heC] at hC
  have hle := Summable.tsum_le_tsum
    (fun i : ℕ=>div_le_div_of_nonneg_right (pow_le_pow_left₀ hx hxc (i+j)) (by positivity : 0≤((i+j).factorial:ℝ)))
    ((summable_nat_add_iff j).mpr hxsum) ((summable_nat_add_iff j).mpr hcsum)
  linarith

theorem P_uniform_tends_one (c ε : ℝ) (_hc : 0 ≤ c) (hε : 0 < ε) :
    ∃ N : ℕ, ∀ j ≥ N, ∀ x ∈ Set.Icc (0:ℝ) c, 1-ε < P j x := by
  have h := (NormedSpace.expSeries_div_hasSum_exp c).tendsto_sum_nat
  rw [←Real.exp_eq_exp_ℝ] at h
  obtain ⟨N,hN⟩ := eventually_atTop.mp ((tendsto_order.mp h).1 (Real.exp c-ε) (by linarith))
  refine ⟨N,?_⟩
  intro j hj x hx
  have htail := poisson_tail_monotone x c hx.1 hx.2 (j+1)
  have hN' := hN (j+1) (by omega)
  have hsmall : Real.exp x-(∑ i ∈ range (j+1),x^i/(i.factorial:ℝ))<ε := by linarith
  have hnon := sub_nonneg.mpr (Real.sum_le_exp_of_nonneg hx.1 (j+1))
  have he : Real.exp (-x)*(Real.exp x-∑ i ∈ range (j+1),x^i/(i.factorial:ℝ)) = 1-P j x := by
    unfold P
    rw [mul_sub,←Real.exp_add,neg_add_cancel,Real.exp_zero]
  have hle := mul_le_mul_of_nonneg_right (Real.exp_le_one_iff.mpr (by linarith [hx.1] : -x≤0)) hnon
  rw [he,one_mul] at hle
  linarith

theorem K_one_large_layer_supercritical (c : ℝ) (hc : 1 < c) :
    ∃ N : ℕ, ∀ m ≥ N, Below c (scale ((c+1)/2) oneWeight) (K m c oneWeight) := by
  have hc' : 0 < c := by linarith
  let ε := (c-1)/(2*c)
  have hε : 0 < ε := div_pos (sub_pos.mpr hc) (by positivity)
  obtain ⟨N,hN⟩ := P_uniform_tends_one c ε hc'.le hε
  refine ⟨N,?_⟩
  intro m hm a x hx
  have h1 : 1-ε ≤ (if a then P m x else P (m+1) x) := by
    cases a
    · exact (hN (m+1) (by omega) x hx).le
    · exact (hN m hm x hx).le
  have h2 : 1-ε ≤ (if a then P (m+1) x else P (m+2) x) := by
    cases a
    · exact (hN (m+2) (by omega) x hx).le
    · exact (hN (m+1) (by omega) x hx).le
  have hmul1 := mul_le_mul_of_nonneg_right h1 hx.1
  have hmul2 := mul_le_mul_of_nonneg_right h2 (sub_nonneg.mpr hx.2)
  change ((c+1)/2)*1≤K m c oneWeight a x
  rw [mul_one,K_one_formula]
  have he : (1-ε)*x+(1-ε)*(c-x)=(c+1)/2 := by
    unfold ε
    field_simp
    ring
  linarith

theorem firstZeros_tend_to_one (u v : ℕ → ℝ → ℝ)
    (hODE : ∀ m, ODE m (u m) (v m)) (r : ℕ → ℝ)
    (hr : ∀ m,FirstZero (v m) (r m)) :
    (∀ m, 1 < r m) ∧ StrictAnti r ∧ Tendsto r atTop (𝓝 1) := by
  have hgt (m : ℕ) : 1 < r m := firstZero_gt_one m _ _ (hODE m) _ (hr m)
  have hadj (m : ℕ) : r (m+1)<r m := firstZero_strict_adjacent m _ _ _ _
    (hODE m) (hODE (m+1)) _ _ (hr m) (hr (m+1))
  refine ⟨hgt,strictAnti_nat_of_succ_lt hadj,?_⟩
  apply tendsto_order.mpr
  constructor
  · intro a ha
    exact Filter.Eventually.of_forall (fun m => lt_trans ha (hgt m))
  · intro c hc
    obtain ⟨N,hN⟩ := K_one_large_layer_supercritical c hc
    apply eventually_atTop.mpr
    refine ⟨N,?_⟩
    intro m hm
    by_contra! hh
    have hc0 : 0 < c := by linarith
    have hfi : LocalInt c oneWeight := fun a s _ t _ => continuous_const.intervalIntegrable s t
    have hfp : PositiveBound c oneWeight := ⟨1,1,by norm_num,fun _ _ _ => ⟨le_rfl,le_rfl⟩⟩
    have hβ : 1<(c+1)/2 := by linarith
    by_cases hcr : c=r m
    · rw [hcr] at hfi hfp
      obtain ⟨hUi,hUp,hU⟩ := harmonic_of_firstZero m _ _ (hODE m) _ (hr m)
      have hsub : Below (r m) (K m (r m) (odeWeight m (u m) (v m))) (scale 1 (odeWeight m (u m) (v m))) := by
        intro a x hx; rw [hU a x hx]; simp [scale]
      have hsuper := hN m hm
      rw [hcr] at hsuper
      exact kernel_no_sub_and_super (by linarith [hgt m]) m (odeWeight m (u m) (v m)) oneWeight
        hUi hfi hUp hfp 1 ((r m+1)/2) (by norm_num) (by linarith [hgt m]) (by linarith [hgt m]) hsub hsuper
    · obtain ⟨hUp,α,hα,hα1,hsub⟩ := root_subcritical_before m _ _ (hODE m) _ (hr m) c hc0 (lt_of_le_of_ne hh hcr)
      exact kernel_no_sub_and_super hc0.le m (odeWeight m (u m) (v m)) oneWeight
        (odeWeight_localInt m _ _ (hODE m) c) hfi hUp hfp α ((c+1)/2) hα (by linarith) (by linarith) hsub (hN m hm)

#print axioms firstZero_of_exists_zero
#print axioms firstZero_unique
#print axioms nozero_positive
#print axioms K_mono_layer
#print axioms harmonic_of_firstZero
#print axioms all_layers_first_zero
#print axioms root_subcritical_before
#print axioms firstZero_layer_monotone
#print axioms K_continuous
#print axioms K_sub_continuous
#print axioms K_strict_layer_at_positive
#print axioms K_positive_from_positive_interior
#print axioms strict_adjacent_supercritical
#print axioms firstZero_strict_adjacent
#print axioms K_one_formula
#print axioms K_one_at_one_le
#print axioms K_one_at_one_strict
#print axioms K_one_at_one_nonneg
#print axioms P_zero
#print axioms K_squared_one_strict_at_one
#print axioms K_add_continuous
#print axioms c_one_strict_subcritical
#print axioms firstZero_gt_one
#print axioms poisson_tail_monotone
#print axioms P_uniform_tends_one
#print axioms K_one_large_layer_supercritical
#print axioms firstZeros_tend_to_one
end Hermon
