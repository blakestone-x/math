import MWWContact
open scoped BigOperators ENNReal Topology
open MeasureTheory Filter Finset ProbabilityTheory
namespace MWW

noncomputable def bump (x : ℝ) : ℝ := expNegInvGlue x*expNegInvGlue (1-x)

theorem bump_smooth (n : ℕ∞) : ContDiff ℝ (n : WithTop ℕ∞) bump :=
  expNegInvGlue.contDiff.mul (expNegInvGlue.contDiff.comp (contDiff_const.sub contDiff_id))

theorem bump_nonneg (x : ℝ) : 0 ≤ bump x := mul_nonneg (expNegInvGlue.nonneg _) (expNegInvGlue.nonneg _)
theorem bump_pos {x : ℝ} (hx : 0 < x) (hx' : x< 1) : 0 < bump x :=
  mul_pos (expNegInvGlue.pos_of_pos hx) (expNegInvGlue.pos_of_pos (by linarith))

theorem bump_eq_exp {x : ℝ} (hx : 0 < x) (hx' : x< 1) :
    bump x=Real.exp (-1/x-1/(1-x)) := by
  unfold bump expNegInvGlue
  rw [if_neg (not_le.mpr hx),if_neg (show ¬1-x≤0 by linarith),←Real.exp_add]
  congr 1
  ring

theorem bump_zero_outside {x : ℝ} (h : x≤0 ∨ 1≤ x) : bump x=0 := by
  rcases h with h|h
  · simp [bump,expNegInvGlue.zero_of_nonpos h]
  · simp [bump,expNegInvGlue.zero_of_nonpos (show 1-x≤0 by linarith)]

theorem bump_continuous : Continuous bump := (bump_smooth 1).continuous

theorem bump_derivative_continuous : Continuous (deriv bump) :=
  (bump_smooth 1).continuous_deriv (by norm_num)

theorem bump_has_deriv (x : ℝ) : HasDerivAt bump (deriv bump x) x :=
  ((bump_smooth 1).differentiable (by norm_num) x).hasDerivAt

theorem bump_interior_derivative {x : ℝ} (hx : 0 < x) (hx' : x< 1) :
    deriv bump x=bump x*(1/x^2-1/(1-x)^2) := by
  have h1 : HasDerivAt (fun y : ℝ => -1/y) (1/x^2) x := by
    convert (hasDerivAt_const x (-1:ℝ)).div (hasDerivAt_id x) hx.ne' using 1
    simp only [id_eq]
    ring
  have h2 : HasDerivAt (fun y : ℝ => 1/(1-y)) (1/(1-x)^2) x := by
    have h : HasDerivAt (fun y : ℝ => 1-y) (-1) x := by
      convert (hasDerivAt_const x (1:ℝ)).sub (hasDerivAt_id x) using 1
      ring
    convert (hasDerivAt_const x (1:ℝ)).div h (by linarith : 1-x ≠ 0) using 1
    ring
  have he := (h1.sub h2).exp
  have hloc : ∀ᶠ y in 𝓝 x, bump y=Real.exp (-1/y-1/(1-y)) := by
    filter_upwards [Ioo_mem_nhds hx hx'] with y hy
    exact bump_eq_exp hy.1 hy.2
  have h' := he.congr_of_eventuallyEq hloc
  rw [h'.deriv,bump_eq_exp hx hx']
  rfl

theorem bump_derivative_upper_tail (δ : ℝ) (hδ : 0 < δ) (hδ' : δ≤ 1/3)
    (x : ℝ) (hx : x∈Set.Icc (1-δ) 1) :
    deriv bump x ≤ -(1/(2*δ^2))*bump x := by
  by_cases h1 : x=1
  · subst x
    have hz := bump_zero_outside (x:=1) (Or.inr le_rfl)
    have hmin : IsLocalMin bump 1 := by
      filter_upwards with z
      rw [hz]
      exact bump_nonneg z
    rw [hmin.deriv_eq_zero,hz,mul_zero]
  have hxpos : 0 < x := by linarith [hx.1]
  have hxlt : x< 1 := lt_of_le_of_ne hx.2 h1
  have hdx : 0< 1-x := by linarith
  have hx2 : (2/3:ℝ)≤ x := by linarith [hx.1]
  have hxx : (4/9:ℝ)≤ x^2 := by nlinarith
  have hA : 1/x^2≤9/4 := (div_le_iff₀ (sq_pos_of_pos hxpos)).mpr (by nlinarith)
  have hB : 1/δ^2≤ 1/(1-x)^2 := by
    apply one_div_le_one_div_of_le (sq_pos_of_pos hdx)
    have : 1-x≤ δ := by linarith [hx.1]
    nlinarith
  have hδ2 : δ^2≤ 1/9 := by nlinarith
  have hC : (9/4:ℝ)≤ 1/(2*δ^2) := (le_div_iff₀ (by positivity)).mpr (by nlinarith)
  have hD : 1/δ^2=2*(1/(2*δ^2)) := by ring
  rw [bump_interior_derivative hxpos hxlt,mul_comm (bump x)]
  apply mul_le_mul_of_nonneg_right _ (bump_nonneg _)
  linarith

theorem bump_tail_residual_integral (δ : ℝ) (hδ : 0 < δ) (hδ' : δ≤ 1/3) :
    (∫ x in (1-δ)..1, (x-(1-δ))*bump x) ≤
       2*δ^2*(∫ x in (1-δ)..1,bump x) := by
  let t := 1-δ
  have ht : t≤ 1 := by dsimp [t];linarith
  have hparts := intervalIntegral.integral_mul_deriv_eq_deriv_mul_of_hasDerivAt
    (a:=t) (b:=1) (u:=fun x : ℝ => x-t) (v:=bump) (u':=fun _=>1) (v':=deriv bump)
    (by fun_prop) bump_continuous.continuousOn
    (fun x _ => by simpa using (hasDerivAt_id x).sub_const t)
    (fun x _ => bump_has_deriv x)
    (continuous_const.intervalIntegrable _ _) (bump_derivative_continuous.intervalIntegrable _ _)
  have hz := bump_zero_outside (x:=1) (Or.inr le_rfl)
  simp [hz] at hparts
  have hmon : (∫ x in t..1,(x-t)*bump x) ≤
      ∫ x in t..1, -(2*δ^2)*((x-t)*deriv bump x) := by
    apply intervalIntegral.integral_mono_on ht
    · exact (continuous_id.sub continuous_const |>.mul bump_continuous).intervalIntegrable _ _
    · exact (continuous_const.mul ((continuous_id.sub continuous_const).mul bump_derivative_continuous)).intervalIntegrable _ _
    intro x hx
    have hh := bump_derivative_upper_tail δ hδ hδ' x hx
    have hpos : 0<2*δ^2 := by positivity
    have h' := mul_le_mul_of_nonneg_left hh hpos.le
    have hcalc : (2*δ^2)*(-(1/(2*δ^2))*bump x) = -bump x := by field_simp
    rw [hcalc] at h'
    have hh' : bump x≤-(2*δ^2)*deriv bump x := by linarith
    have h'' := mul_le_mul_of_nonneg_left hh' (sub_nonneg.mpr hx.1)
    nlinarith
  rw [intervalIntegral.integral_const_mul,hparts] at hmon
  change (∫ x in t..1, (x-t)*bump x) ≤ _
  linarith

theorem bump_compact : HasCompactSupport bump := by
  apply HasCompactSupport.intro (K:=Set.Icc (0:ℝ) 1) isCompact_Icc
  intro x hx
  simp only [Set.mem_Icc,not_and_or,not_le] at hx
  exact bump_zero_outside (hx.imp le_of_lt le_of_lt)

theorem bump_integrable : Integrable bump volume := bump_continuous.integrable_of_hasCompactSupport bump_compact
noncomputable def bumpNorm : ℝ := ∫ x,bump x

theorem bump_norm_pos : 0 < bumpNorm :=
  integral_pos_of_integrable_nonneg_nonzero (x:=1/2) bump_continuous bump_integrable
    bump_nonneg (bump_pos (by norm_num) (by norm_num)).ne'

noncomputable def bumpDensity (x : ℝ) : ℝ := bump x/bumpNorm
noncomputable def bumpLaw : Measure ℝ := volume.withDensity (fun x => ENNReal.ofReal (bumpDensity x))

theorem density_nonneg (x : ℝ) : 0 ≤ bumpDensity x := div_nonneg (bump_nonneg x) bump_norm_pos.le
theorem density_pos {x : ℝ} (hx : 0 < x) (hx' : x< 1) : 0 < bumpDensity x :=
  div_pos (bump_pos hx hx') bump_norm_pos

theorem density_zero_outside {x : ℝ} (hx : x≤0 ∨ 1≤ x) : bumpDensity x=0 := by
  simp [bumpDensity,bump_zero_outside hx]

theorem density_smooth (n : ℕ∞) : ContDiff ℝ (n : WithTop ℕ∞) bumpDensity :=
  (bump_smooth n).div contDiff_const (fun _ => bump_norm_pos.ne')

theorem density_integrable : Integrable bumpDensity volume := bump_integrable.div_const bumpNorm
theorem density_integral : ∫ x,bumpDensity x=1 := by
  unfold bumpDensity
  rw [integral_div]
  change bumpNorm/bumpNorm=1
  exact div_self bump_norm_pos.ne'

theorem bumpLaw_probability : IsProbabilityMeasure bumpLaw := by
  constructor
  rw [bumpLaw,withDensity_apply _ MeasurableSet.univ,Measure.restrict_univ,
    ←ofReal_integral_eq_lintegral_ofReal density_integrable (Filter.Eventually.of_forall density_nonneg),
    density_integral,ENNReal.ofReal_one]

theorem density_measurable : Measurable bumpDensity := (density_smooth 1).continuous.measurable

theorem bumpLaw_set_integral (g : ℝ → ℝ) (A : Set ℝ) (hA : MeasurableSet A) :
    (∫ x in A,g x ∂bumpLaw)=∫ x in A,bumpDensity x*g x := by
  unfold bumpLaw
  rw [setIntegral_withDensity_eq_setIntegral_toReal_smul
    density_measurable.ennreal_ofReal (Filter.Eventually.of_forall (fun x => ENNReal.ofReal_lt_top)) g hA]
  apply setIntegral_congr_fun hA
  intro x hx
  simp [ENNReal.toReal_ofReal (density_nonneg x),smul_eq_mul]

theorem bumpLaw_mass (A : Set ℝ) (hA : MeasurableSet A) :
    bumpLaw.real A=∫ x in A,bumpDensity x := by
  have h := bumpLaw_set_integral (fun _ => (1:ℝ)) A hA
  simpa [setIntegral_const] using h

theorem bumpLaw_id_integrable : Integrable (fun x : ℝ => x) bumpLaw := by
  unfold bumpLaw
  rw [integrable_withDensity_iff density_measurable.ennreal_ofReal
    (Filter.Eventually.of_forall (fun x => ENNReal.ofReal_lt_top))]
  simp only [ENNReal.toReal_ofReal (density_nonneg _)]
  have hcompact : HasCompactSupport bumpDensity := by
    apply HasCompactSupport.intro (K:=Set.Icc (0:ℝ) 1) isCompact_Icc
    intro x hx
    simp only [Set.mem_Icc,not_and_or,not_le] at hx
    exact density_zero_outside (hx.imp le_of_lt le_of_lt)
  exact (continuous_id.mul (density_smooth 1).continuous).integrable_of_hasCompactSupport hcompact.mul_left

theorem bumpLaw_upper_tail_mass_pos (t : ℝ) (ht : t< 1) : 0 < bumpLaw.real (Set.Ioi t) := by
  have hc : t < max t 0+(1-max t 0)/2 := by
    have hmax : max t 0< 1 := max_lt ht (by norm_num)
    have hh := le_max_left t 0
    linarith
  let a := max t 0
  have ha : 0≤a := le_max_right _ _
  have ha1 : a< 1 := max_lt ht (by norm_num)
  have hpos : 0<∫ x in a..1,bumpDensity x := by
    apply intervalIntegral.integral_pos ha1 (density_smooth 1).continuous.continuousOn
      (fun x _ => density_nonneg x)
    refine ⟨(a+1)/2,⟨by linarith,by linarith⟩,density_pos (by linarith) (by linarith)⟩
  rw [intervalIntegral.integral_of_le ha1.le] at hpos
  rw [←bumpLaw_mass _ measurableSet_Ioc] at hpos
  have hsubset : Set.Ioc a 1 ⊆ Set.Ioi t := by intro x hx; exact lt_of_le_of_lt (le_max_left _ _) hx.1
  letI : IsProbabilityMeasure bumpLaw := bumpLaw_probability
  have hm := measure_mono hsubset (μ:=bumpLaw)
  have hm' := ENNReal.toReal_mono (measure_ne_top bumpLaw (Set.Ioi t)) hm
  exact lt_of_lt_of_le hpos hm'

theorem bumpLaw_lower_tail_mass_pos (t : ℝ) (ht : 0< t) : 0 < bumpLaw.real (Set.Iic t) := by
  let b := min t 1
  have hb : 0 < b := lt_min ht (by norm_num)
  have hb1 : b≤ 1 := min_le_right _ _
  have hpos : 0<∫ x in (0:ℝ)..b,bumpDensity x := by
    apply intervalIntegral.integral_pos hb (density_smooth 1).continuous.continuousOn
      (fun x _ => density_nonneg x)
    refine ⟨b/2,⟨by linarith,by linarith⟩,density_pos (by linarith) (by linarith)⟩
  rw [intervalIntegral.integral_of_le hb.le] at hpos
  rw [←bumpLaw_mass _ measurableSet_Ioc] at hpos
  have hsub : Set.Ioc (0:ℝ) b ⊆ Set.Iic t := by intro x hx; exact le_trans hx.2 (min_le_left _ _)
  letI : IsProbabilityMeasure bumpLaw := bumpLaw_probability
  have hm := measure_mono hsub (μ:=bumpLaw)
  have hm' := ENNReal.toReal_mono (measure_ne_top bumpLaw (Set.Iic t)) hm
  exact lt_of_lt_of_le hpos hm'

theorem tail_integral_cutoff (f : ℝ → ℝ) (t : ℝ) (h : ∀ x, 1< x → f x=0) :
    (∫ x in Set.Ioi t,f x)=∫ x in Set.Ioc t 1,f x := by
  have hs : Set.Ioc t 1 ⊆ Set.Ioi t := fun x hx => hx.1
  have hh : (∫ x in Set.Ioc t 1,f x ∂(volume.restrict (Set.Ioi t))) =
      ∫ x,f x ∂(volume.restrict (Set.Ioi t)) := by
    have hz : ∀ᵐ x ∂(volume.restrict (Set.Ioi t)), x∉Set.Ioc t 1 → f x=0 := by
      filter_upwards [ae_restrict_mem (μ:=volume) (measurableSet_Ioi (a:=t))] with x hx hnot
      exact h x (lt_of_not_ge (fun h1 => hnot ⟨hx,h1⟩))
    rw [←integral_indicator measurableSet_Ioc]
    apply integral_congr_ae
    filter_upwards [hz] with x hx
    by_cases hm : x∈Set.Ioc t 1
    · simp [hm]
    · simp [hm,hx hm]
  rw [Measure.restrict_restrict_of_subset hs] at hh
  exact hh.symm

theorem bumpLaw_tail_residual (δ : ℝ) (hδ : 0 < δ) (hδ' : δ≤ 1/3) :
    (∫ x in Set.Ioi (1-δ), (x-(1-δ)) ∂bumpLaw) ≤
      2*δ^2*bumpLaw.real (Set.Ioi (1-δ)) := by
  let t := 1-δ
  have ht : t≤ 1 := by dsimp [t];linarith
  change (∫ x in Set.Ioi t,(x-t) ∂bumpLaw)≤2*δ^2*bumpLaw.real (Set.Ioi t)
  rw [bumpLaw_set_integral _ _ measurableSet_Ioi,bumpLaw_mass _ measurableSet_Ioi]
  rw [tail_integral_cutoff (fun x => bumpDensity x*(x-t)) t (fun x hx => by simp [density_zero_outside (Or.inr hx.le)]),
    tail_integral_cutoff bumpDensity t (fun x hx => density_zero_outside (Or.inr hx.le)),
    ←intervalIntegral.integral_of_le ht,←intervalIntegral.integral_of_le ht]
  have h1 : (fun x => bumpDensity x*(x-t))=(fun x => ((x-t)*bump x)/bumpNorm) := by
    funext x
    unfold bumpDensity
    ring
  rw [h1,intervalIntegral.integral_div]
  unfold bumpDensity
  rw [intervalIntegral.integral_div]
  apply (div_le_iff₀ bump_norm_pos).mpr
  rw [mul_assoc,div_mul_cancel₀ _ bump_norm_pos.ne']
  have h := bump_tail_residual_integral δ hδ hδ'
  change (∫ x in t..1, (x-t)*bump x) ≤ 2*δ^2*(∫ x in t..1,bump x) at h
  exact h

noncomputable def upperMean (t : ℝ) : ℝ :=
  (∫ x in Set.Ioi t,x ∂bumpLaw)/bumpLaw.real (Set.Ioi t)

noncomputable def lowerMean (t : ℝ) : ℝ :=
  (∫ x in Set.Iic t,x ∂bumpLaw)/bumpLaw.real (Set.Iic t)

theorem actual_upperMean (t : ℝ) (ht : t< 1) :
    (∫ x in Set.Ioi t,x ∂bumpLaw)=bumpLaw.real (Set.Ioi t)*upperMean t := by
  unfold upperMean
  field_simp [(bumpLaw_upper_tail_mass_pos t ht).ne']

theorem actual_lowerMean (t : ℝ) (ht : 0 < t) :
    (∫ x in Set.Iic t,x ∂bumpLaw)=bumpLaw.real (Set.Iic t)*lowerMean t := by
  unfold lowerMean
  field_simp [(bumpLaw_lower_tail_mass_pos t ht).ne']

theorem lowerMean_le (t : ℝ) (ht : 0 < t) : lowerMean t≤ t := by
  letI : IsProbabilityMeasure bumpLaw := bumpLaw_probability
  have h := setIntegral_mono_on (s:=Set.Iic t) (μ:=bumpLaw)
    bumpLaw_id_integrable.integrableOn (integrable_const t).integrableOn measurableSet_Iic
    (fun x hx => hx)
  rw [actual_lowerMean t ht,setIntegral_const,smul_eq_mul] at h
  exact le_of_mul_le_mul_left h (bumpLaw_lower_tail_mass_pos t ht)

theorem upperMean_ge (t : ℝ) (ht : t< 1) : t≤upperMean t := by
  letI : IsProbabilityMeasure bumpLaw := bumpLaw_probability
  have h := setIntegral_mono_on (s:=Set.Ioi t) (μ:=bumpLaw)
    (integrable_const t).integrableOn bumpLaw_id_integrable.integrableOn measurableSet_Ioi
    (fun x hx => hx.le)
  rw [actual_upperMean t ht,setIntegral_const,smul_eq_mul] at h
  exact le_of_mul_le_mul_left h (bumpLaw_upper_tail_mass_pos t ht)

theorem upperMean_residual (δ : ℝ) (hδ : 0 < δ) (hδ' : δ≤ 1/3) :
    upperMean (1-δ)-(1-δ)≤2*δ^2 := by
  letI : IsProbabilityMeasure bumpLaw := bumpLaw_probability
  let t := 1-δ
  have ht : t< 1 := by dsimp [t];linarith
  have h := bumpLaw_tail_residual δ hδ hδ'
  change (∫ x in Set.Ioi t,x-t ∂bumpLaw)≤2*δ^2*bumpLaw.real (Set.Ioi t) at h
  rw [integral_sub bumpLaw_id_integrable.integrableOn (integrable_const t),actual_upperMean t ht,
    setIntegral_const,smul_eq_mul] at h
  have hpos := bumpLaw_upper_tail_mass_pos t ht
  have h' : bumpLaw.real (Set.Ioi t)*(upperMean t-t)≤bumpLaw.real (Set.Ioi t)*(2*δ^2) := by nlinarith
  exact le_of_mul_le_mul_left h' hpos

theorem bumpLaw_continuous_integrable (φ : ℝ → ℝ) (hφ : Continuous φ) :
    Integrable φ bumpLaw := by
  unfold bumpLaw
  rw [integrable_withDensity_iff density_measurable.ennreal_ofReal
    (Filter.Eventually.of_forall (fun x => ENNReal.ofReal_lt_top))]
  simp only [ENNReal.toReal_ofReal (density_nonneg _)]
  have hcompact : HasCompactSupport bumpDensity := by
    apply HasCompactSupport.intro (K:=Set.Icc (0:ℝ) 1) isCompact_Icc
    intro x hx
    simp only [Set.mem_Icc,not_and_or,not_le] at hx
    exact density_zero_outside (hx.imp le_of_lt le_of_lt)
  exact (hφ.mul (density_smooth 1).continuous).integrable_of_hasCompactSupport hcompact.mul_left

noncomputable def delta (n : ℕ) : ℝ := 1/(4*(n:ℝ)+4)
noncomputable def cutoff (n : ℕ) : ℝ := 1-delta n
noncomputable def bumpWitness (n : ℕ) : ℝ → ℝ :=
  twoPoint id (cutoff n) (lowerMean (cutoff n)) (upperMean (cutoff n))

theorem delta_properties (n : ℕ) :
    0<delta n ∧ delta n≤ 1/3 ∧ 0<cutoff n ∧ cutoff n< 1 ∧
      (n:ℝ)*(2*delta n^2)<delta n := by
  unfold cutoff delta
  have hN : 0≤(n:ℝ) := by positivity
  have hden : 0<4*(n:ℝ)+4 := by positivity
  have hδ : 0< 1/(4*(n:ℝ)+4) := one_div_pos.mpr hden
  have hδ' : 1/(4*(n:ℝ)+4)≤ 1/3 := (div_le_iff₀ hden).mpr (by linarith)
  refine ⟨hδ,hδ',by linarith,by linarith,?_⟩
  have hcalc : (n:ℝ)*(2*(1/(4*(n:ℝ)+4))^2) < 1/(4*(n:ℝ)+4) := by
    apply (lt_div_iff₀ hden).mpr
    field_simp
    linarith
  exact hcalc

theorem bumpWitness_convex_order (n : ℕ) (φ : ℝ → ℝ) (hφ : ConvexOn ℝ Set.univ φ) :
    (∫ x,φ (bumpWitness n x) ∂bumpLaw)≤∫ x,φ x ∂bumpLaw := by
  letI : IsProbabilityMeasure bumpLaw := bumpLaw_probability
  obtain ⟨hd,hd',ht,ht',hthin⟩ := delta_properties n
  have hφc : Continuous φ := continuousOn_univ.mp (hφ.continuousOn isOpen_univ)
  have hL : bumpLaw (Set.Iic (cutoff n)) ≠ 0 :=
    (measureReal_eq_zero_iff).not.mp (bumpLaw_lower_tail_mass_pos _ ht).ne'
  have hU : bumpLaw (Set.Ioi (cutoff n)) ≠ 0 :=
    (measureReal_eq_zero_iff).not.mp (bumpLaw_upper_tail_mass_pos _ ht').ne'
  exact two_point_convex_order id measurable_id bumpLaw_id_integrable (cutoff n)
    (lowerMean _) (upperMean _) hL hU (actual_lowerMean _ ht)
    (actual_upperMean _ ht') φ hφ hφc (bumpLaw_continuous_integrable φ hφc)

theorem bumpWitness_not_realizable {Ω : Type*} [MeasurableSpace Ω]
    (ν : Measure Ω) [IsProbabilityMeasure ν] (n : ℕ) (hn : 0 < n)
    (X : Fin n → Ω → ℝ) (hX : ∀ i,IdentDistrib id (X i) bumpLaw ν) :
    ¬IdentDistrib (bumpWitness n) (fun ω => average (fun i => X i ω)) bumpLaw ν := by
  letI : IsProbabilityMeasure bumpLaw := bumpLaw_probability
  intro hY
  obtain ⟨hd,hd',ht,ht',hthin⟩ := delta_properties n
  have hB : ∀ c : ℝ, c < 1 → bumpLaw {ω | c < id ω} ≠ 0 := by
    intro c hc
    exact (measureReal_eq_zero_iff).not.mp (bumpLaw_upper_tail_mass_pos c hc).ne'
  have hnec := distribution_contact_and_support_necessity hn id measurable_id bumpLaw_id_integrable
    (cutoff n) (lowerMean _) (upperMean _) 1 (lowerMean_le _ ht) (upperMean_ge _ ht')
    (actual_upperMean _ ht') hB X hX hY
  have htail := upperMean_residual (delta n) hd hd'
  change upperMean (cutoff n)-cutoff n≤2*(delta n)^2 at htail
  have hmul := mul_le_mul_of_nonneg_left htail (show 0≤(n:ℝ) by positivity)
  have hrel : 1-cutoff n=delta n := by unfold cutoff;ring
  rw [hrel] at hnec
  linarith

theorem log_density_formula {x : ℝ} (hx : 0 < x) (hx' : x < 1) :
    Real.log (bumpDensity x) = -1/x-1/(1-x)-Real.log bumpNorm := by
  rw [bumpDensity,Real.log_div (bump_pos hx hx').ne' bump_norm_pos.ne',bump_eq_exp hx hx',Real.log_exp]

theorem log_density_first_derivative {x : ℝ} (hx : 0 < x) (hx' : x < 1) :
    deriv (fun y => Real.log (bumpDensity y)) x = 1/x^2-1/(1-x)^2 := by
  have h1 : HasDerivAt (fun y : ℝ => -1/y) (1/x^2) x := by
    convert (hasDerivAt_const x (-1:ℝ)).div (hasDerivAt_id x) hx.ne' using 1
    simp only [id_eq]
    ring
  have h2 : HasDerivAt (fun y : ℝ => 1/(1-y)) (1/(1-x)^2) x := by
    have h : HasDerivAt (fun y : ℝ => 1-y) (-1) x := by
      convert (hasDerivAt_const x (1:ℝ)).sub (hasDerivAt_id x) using 1
      ring
    convert (hasDerivAt_const x (1:ℝ)).div h (by linarith : 1-x ≠ 0) using 1
    ring
  have h := (h1.sub h2).sub_const (Real.log bumpNorm)
  have hloc : ∀ᶠ y in 𝓝 x, Real.log (bumpDensity y) = -1/y-1/(1-y)-Real.log bumpNorm := by
    filter_upwards [Ioo_mem_nhds hx hx'] with y hy
    exact log_density_formula hy.1 hy.2
  exact (h.congr_of_eventuallyEq hloc).deriv

theorem log_density_second_derivative {x : ℝ} (hx : 0 < x) (hx' : x < 1) :
    deriv (deriv (fun y => Real.log (bumpDensity y))) x = -2/x^3-2/(1-x)^3 := by
  have h1 : HasDerivAt (fun y : ℝ => 1/y^2) (-2/x^3) x := by
    convert (hasDerivAt_const x (1:ℝ)).div ((hasDerivAt_id x).pow 2) (pow_ne_zero _ hx.ne') using 1
    simp only [id_eq,Pi.pow_apply]
    norm_num
    field_simp [hx.ne']
  have h2 : HasDerivAt (fun y : ℝ => 1/(1-y)^2) (2/(1-x)^3) x := by
    have h : HasDerivAt (fun y : ℝ => 1-y) (-1) x := by
      convert (hasDerivAt_const x (1:ℝ)).sub (hasDerivAt_id x) using 1
      ring
    convert (hasDerivAt_const x (1:ℝ)).div (h.pow 2) (pow_ne_zero _ (by linarith : 1-x ≠ 0)) using 1
    simp only [Pi.pow_apply]
    norm_num
    field_simp
  have he := h1.sub h2
  have hloc : ∀ᶠ y in 𝓝 x, deriv (fun z => Real.log (bumpDensity z)) y =
      1/y^2-1/(1-y)^2 := by
    filter_upwards [Ioo_mem_nhds hx hx'] with y hy
    exact log_density_first_derivative hy.1 hy.2
  exact (he.congr_of_eventuallyEq hloc).deriv

theorem bump_strict_log_concavity :
    StrictConcaveOn ℝ (Set.Ioo 0 1) (fun x => Real.log (bumpDensity x)) := by
  apply strictConcaveOn_of_deriv2_neg' (convex_Ioo _ _)
  · apply ContinuousOn.log (density_smooth 1).continuous.continuousOn
    intro x hx
    exact (density_pos hx.1 hx.2).ne'
  · intro x hx
    change deriv (deriv (fun y => Real.log (bumpDensity y))) x < 0
    rw [log_density_second_derivative hx.1 hx.2]
    have h1 : 0 < (2:ℝ)/x^3 := div_pos (by norm_num) (pow_pos hx.1 _)
    have h2 : 0 < (2:ℝ)/(1-x)^3 := div_pos (by norm_num) (pow_pos (sub_pos.mpr hx.2) _)
    calc
      _ = -((2:ℝ)/x^3)-2/(1-x)^3 := by ring
      _ < 0 := sub_neg.mpr (lt_trans (neg_lt_zero.mpr h1) h2)

theorem bumpLaw_noAtoms : NoAtoms bumpLaw := by
  constructor
  intro x
  exact (withDensity_absolutelyContinuous volume _) (measure_singleton x)

theorem bumpLaw_supported : ∀ᵐ x ∂bumpLaw, x∈Set.Ioo (0:ℝ) 1 := by
  rw [ae_iff]
  change bumpLaw (Set.Ioo (0:ℝ) 1)ᶜ=0
  unfold bumpLaw
  rw [withDensity_apply _ measurableSet_Ioo.compl]
  have hzero : (fun x => ENNReal.ofReal (bumpDensity x)) =ᵐ[volume.restrict (Set.Ioo (0:ℝ) 1)ᶜ] 0 := by
    filter_upwards [ae_restrict_mem (μ:=volume) (measurableSet_Ioo (a:=(0:ℝ)) (b:=1)).compl] with x hx
    have hd : bumpDensity x=0 := by
      apply density_zero_outside
      by_cases h : 0<x
      · exact Or.inr (le_of_not_gt (fun hh => hx ⟨h,hh⟩))
      · exact Or.inl (le_of_not_gt h)
    simp [hd]
  rw [lintegral_congr_ae hzero]
  simp

theorem bumpWitness_measurable (n : ℕ) : Measurable (bumpWitness n) := by
  unfold bumpWitness twoPoint
  exact Measurable.ite (measurableSet_le measurable_id measurable_const) measurable_const measurable_const

#print axioms bump_smooth
#print axioms bump_nonneg
#print axioms bump_pos
#print axioms bump_eq_exp
#print axioms bump_zero_outside
#print axioms bump_continuous
#print axioms bump_derivative_continuous
#print axioms bump_has_deriv
#print axioms bump_interior_derivative
#print axioms bump_derivative_upper_tail
#print axioms bump_tail_residual_integral
#print axioms bump_compact
#print axioms bump_integrable
#print axioms bump_norm_pos
#print axioms density_nonneg
#print axioms density_pos
#print axioms density_zero_outside
#print axioms density_smooth
#print axioms density_integrable
#print axioms density_integral
#print axioms bumpLaw_probability
#print axioms density_measurable
#print axioms bumpLaw_set_integral
#print axioms bumpLaw_mass
#print axioms bumpLaw_id_integrable
#print axioms bumpLaw_upper_tail_mass_pos
#print axioms bumpLaw_lower_tail_mass_pos
#print axioms tail_integral_cutoff
#print axioms bumpLaw_tail_residual
#print axioms actual_upperMean
#print axioms actual_lowerMean
#print axioms lowerMean_le
#print axioms upperMean_ge
#print axioms upperMean_residual
#print axioms bumpLaw_continuous_integrable
#print axioms delta_properties
#print axioms bumpWitness_convex_order
#print axioms bumpWitness_not_realizable
#print axioms log_density_formula
#print axioms log_density_first_derivative
#print axioms log_density_second_derivative
#print axioms bump_strict_log_concavity
#print axioms bumpLaw_noAtoms
#print axioms bumpLaw_supported
#print axioms bumpWitness_measurable
end MWW
