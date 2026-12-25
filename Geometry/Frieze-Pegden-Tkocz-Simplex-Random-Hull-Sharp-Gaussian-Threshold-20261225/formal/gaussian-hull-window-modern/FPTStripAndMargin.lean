module

public import FPTNormalizedExpDepth

@[expose] public section

open MeasureTheory ProbabilityTheory Set Finset
open scoped ENNReal BigOperators

namespace FPT

noncomputable def unitExpProduct (m : ℕ) : Measure (Fin m→ℝ) :=
  Measure.pi (fun _ : Fin m=>expMeasure 1)

instance unitExpProduct_probability (m : ℕ) : IsProbabilityMeasure (unitExpProduct m) := by
  letI inst : ∀ _ : Fin m,IsProbabilityMeasure (expMeasure 1) := fun _=>isProbabilityMeasure_expMeasure zero_lt_one
  letI instσ : ∀ _ : Fin m,SigmaFinite (expMeasure 1) := fun i => by
    letI := inst i
    infer_instance
  exact @MeasureTheory.Measure.pi.instIsProbabilityMeasure _ _ _ _ (fun _ : Fin m=>expMeasure 1) inst

theorem unitExpProduct_coordinate (m : ℕ) (i : Fin m) :
    Measure.map (fun y : Fin m→ℝ=>y i) (unitExpProduct m)=expMeasure 1 :=
  @finite_pi_coordinate_law _ _ (fun _ : Fin m=>expMeasure 1)
    (fun _=>isProbabilityMeasure_expMeasure zero_lt_one) i

theorem unitExpProduct_independent (m : ℕ) :
    iIndepFun (fun i (y : Fin m→ℝ)=>y i) (unitExpProduct m) :=
  @finite_pi_coordinates_independent _ _ (fun _ : Fin m=>expMeasure 1)
    (fun _=>isProbabilityMeasure_expMeasure zero_lt_one)

theorem unitExpProduct_coordinates_positive (m : ℕ) :
    ∀ᵐ y ∂unitExpProduct m,∀ i,0<y i := by
  rw [ae_all_iff]
  intro i
  have h := expMeasure_ae_positive 1 zero_lt_one
  rw [←unitExpProduct_coordinate m i] at h
  exact ae_of_ae_map (measurable_pi_apply i).aemeasurable h

/-- Exact interval upper estimate for a single signed scaled unit exponential. -/
theorem unit_exp_scaled_interval_upper (a l u : ℝ) (ha : a≠0) :
    (Measure.map (fun x : ℝ=>a*x) (expMeasure 1)) (Icc l u) ≤
      ENNReal.ofReal (|a⁻¹| *(u-l)) := by
  have hd : expMeasure 1 = volume.withDensity (fun x=>ENNReal.ofReal (exponentialPDFReal 1 x)) := rfl
  rw [hd,map_real_density_mul _ (measurable_exponentialPDFReal 1) a ha,
    withDensity_apply _ measurableSet_Icc]
  have hb (x : ℝ) : exponentialPDFReal 1 x≤1 := by
    rw [expPDFReal_formula]
    split_ifs with hx
    · simp only [one_mul]
      exact Real.exp_le_one_iff.mpr (neg_nonpos.mpr hx)
    · norm_num
  calc
    _ ≤ ∫⁻ _ in Icc l u, ENNReal.ofReal |a⁻¹| := by
      apply lintegral_mono
      intro x
      apply ENNReal.ofReal_le_ofReal
      unfold scaledDensity
      simpa only [mul_one] using mul_le_mul_of_nonneg_left (hb _) (abs_nonneg (a⁻¹))
    _ = _ := by
      rw [lintegral_const,Measure.restrict_apply_univ,Real.volume_Icc,←ENNReal.ofReal_mul (abs_nonneg (a⁻¹))]

/-- Adding an arbitrary independent summand cannot increase this interval concentration bound. -/
theorem independent_unit_exp_add_interval_upper {Ω : Type*} [MeasurableSpace Ω]
    (μ : Measure Ω) [IsProbabilityMeasure μ] (X E : Ω→ℝ)
    (hX : Measurable X) (hE : Measurable E) (hI : IndepFun X E μ)
    (hL : Measure.map E μ=expMeasure 1) (a : ℝ) (ha : a≠0) (h : ℝ) :
    μ {z | X z+a*E z∈Icc 0 h}≤ENNReal.ofReal (|a⁻¹| *h) := by
  let Y : Ω→ℝ := fun z=>a*E z
  have hY : Measurable Y := measurable_const.mul hE
  let μX := Measure.map X μ
  let μY := Measure.map Y μ
  letI : IsProbabilityMeasure μX := Measure.isProbabilityMeasure_map hX.aemeasurable
  letI : IsProbabilityMeasure μY := Measure.isProbabilityMeasure_map hY.aemeasurable
  have hYL : μY=Measure.map (fun x : ℝ=>a*x) (expMeasure 1) := by
    unfold μY Y
    rw [show (fun z => a*E z)=((fun x : ℝ=>a*x) ∘ E) from rfl,
      ←Measure.map_map (show Measurable (fun x : ℝ=>a*x) from measurable_const.mul measurable_id) hE,hL]
  have hIY : IndepFun X Y μ := hI.comp measurable_id (measurable_const.mul measurable_id)
  have hsum : Measurable (fun z=>X z+Y z) := hX.add hY
  change μ ((fun z=>X z+Y z) ⁻¹' Icc 0 h)≤_
  rw [←Measure.map_apply hsum measurableSet_Icc, independent_add_map_conv μ X Y hX hY hIY]
  change (μX.conv μY) (Icc 0 h)≤_
  unfold Measure.conv
  rw [Measure.map_apply (measurable_fst.add measurable_snd) measurableSet_Icc,
    Measure.prod_apply ((measurable_fst.add measurable_snd) measurableSet_Icc)]
  calc
    _≤∫⁻ _ : ℝ, ENNReal.ofReal (|a⁻¹| *h) ∂μX := by
      apply lintegral_mono
      intro x
      change μY (Prod.mk x ⁻¹' ((fun z : ℝ×ℝ=>z.1+z.2) ⁻¹' Icc 0 h))≤ENNReal.ofReal (|a⁻¹| *h)
      rw [show Prod.mk x ⁻¹' ((fun z : ℝ×ℝ=>z.1+z.2) ⁻¹' Icc 0 h) = Icc (-x) (h-x) by
        ext y; simp only [Set.mem_preimage,Set.mem_Icc]; constructor <;> intro hh <;> exact ⟨by linarith [hh.1],by linarith [hh.2]⟩,
        hYL]
      simpa only [sub_neg_eq_add,sub_add_cancel] using unit_exp_scaled_interval_upper a (-x) (h-x) ha
    _=_ := by rw [lintegral_const,measure_univ,mul_one]

/-- All signed linear combinations, a chosen nonzero coefficient controls
their entire small-interval mass. -/
theorem unit_exp_linear_strip_upper {m : ℕ} (b : Fin m→ℝ) (j : Fin m)
    (hb : b j≠0) (h : ℝ) :
    (unitExpProduct m) {y | (∑ i,b i*y i)∈Icc 0 h}≤ENNReal.ofReal (|(b j)⁻¹| *h) := by
  classical
  let μ := unitExpProduct m
  let E : Fin m→(Fin m→ℝ)→ℝ := fun i y=>y i
  let s := (Finset.univ : Finset (Fin m)).erase j
  let X : (Fin m→ℝ)→ℝ := fun y=>∑ i∈s,b i*E i y
  have hE (i : Fin m) : Measurable (E i) := measurable_pi_apply i
  have hX : Measurable X := Finset.measurable_sum s (fun i _=>measurable_const.mul (hE i))
  have hI : iIndepFun E μ := unitExpProduct_independent m
  let Y : Fin m→(Fin m→ℝ)→ℝ := fun i y=>(if i=j then 1 else b i)*E i y
  have hY (i : Fin m) : Measurable (Y i) := measurable_const.mul (hE i)
  have hIY : iIndepFun Y μ := hI.comp
    (fun i z=>(if i=j then 1 else b i)*z) (fun i=>measurable_const.mul measurable_id)
  have hj : j∉s := Finset.notMem_erase _ _
  have hsum : (∑ i∈s,Y i)=X := by
    funext y
    rw [Finset.sum_apply]
    unfold X
    apply Finset.sum_congr rfl
    intro i hi
    have hne : i≠j := fun hi' => hj (hi' ▸ hi)
    simp [Y,hne]
  have hYj : Y j=E j := by funext y; simp [Y]
  have hIX : IndepFun X (E j) μ := by
    have h := hIY.indepFun_finset_sum_of_notMem hY hj
    rwa [hsum,hYj] at h
  have hbound := independent_unit_exp_add_interval_upper μ X (E j) hX (hE j) hIX
    (unitExpProduct_coordinate m j) (b j) hb h
  have heq (y : Fin m→ℝ) : X y+b j*E j y=∑ i,b i*y i := by
    unfold X E s
    exact Finset.sum_erase_add _ _ (Finset.mem_univ j)
  simpa only [heq] using hbound

theorem unit_exp_sum_integrable_mean (m : ℕ) :
    Integrable (fun y : Fin m→ℝ=>∑ i,y i) (unitExpProduct m) ∧
      ∫ y,∑ i,y i ∂unitExpProduct m = (m:ℝ) := by
  let μ := unitExpProduct m
  have hI (i : Fin m) : Integrable (fun y : Fin m→ℝ=>y i) μ := by
    have h := exponential_pow_integrable 1 zero_lt_one 1
    simp only [pow_one] at h
    rw [←unitExpProduct_coordinate m i] at h
    exact (integrable_map_measure measurable_id.aemeasurable.aestronglyMeasurable
      (measurable_pi_apply i).aemeasurable).mp h
  have hMean (i : Fin m) : ∫ y : Fin m→ℝ,y i ∂μ = 1 := by
    have h := exponential_raw_moment 1 zero_lt_one 1
    norm_num at h
    rw [←unitExpProduct_coordinate m i] at h
    have hmap : (∫ z : ℝ,z ∂Measure.map (fun y : Fin m→ℝ=>y i) (unitExpProduct m)) = ∫ y : Fin m→ℝ,y i ∂unitExpProduct m :=
      integral_map (measurable_pi_apply i).aemeasurable measurable_id.aemeasurable.aestronglyMeasurable
    rw [hmap] at h
    exact h
  refine ⟨integrable_finset_sum _ (fun i _=>hI i),?_⟩
  rw [integral_finset_sum _ (fun i _=>hI i)]
  simp [hMean]

theorem unit_exp_sum_tail_upper (m : ℕ) (M : ℝ) (hM : 0<M) :
    (unitExpProduct m).real {y | M<∑ i,y i}≤(m:ℝ)/M := by
  obtain ⟨hI,hMean⟩ := unit_exp_sum_integrable_mean m
  have hnn : ∀ᵐ y ∂unitExpProduct m,0≤∑ i,y i := by
    filter_upwards [unitExpProduct_coordinates_positive m] with y hy
    exact Finset.sum_nonneg fun i _=>(hy i).le
  have h := mul_meas_ge_le_integral_of_nonneg hnn hI M
  rw [hMean] at h
  have hsub : {y : Fin m→ℝ | M<∑ i,y i}⊆{y | M≤∑ i,y i} := by
    intro y hy
    exact (show M≤∑ i,y i from le_of_lt (show M<∑ i,y i from hy))
  apply le_trans (measureReal_mono (μ:=unitExpProduct m) hsub)
  exact (le_div_iff₀ hM).mpr (by linarith [h])

/-- Stronger than mere depth: a positive-margin bounded-norm sample is
captured with at least half the explicit pointwise depth lower. -/
theorem unit_exp_margin_hit {m : ℕ} (hm : 0<m) (x b : Fin m→ℝ)
    (hx : ∀ i,0<x i) (hxsum : ∑ i,x i=1) (hbx : ∑ i,b i*x i=0)
    (q : ℝ) (hq : 0<q) (hqD : ENNReal.ofReal q≤exponentialSimplexDepth x)
    (j : Fin m) (hb : 1/2≤|b j|) :
    ENNReal.ofReal (q/2)≤(unitExpProduct m)
      {y | (∀ i,0<y i) ∧ q/8<∑ i,b i*y i ∧ ∑ i,y i≤4*(m:ℝ)/q} := by
  let μ := unitExpProduct m
  let T : (Fin m→ℝ)→ℝ := fun y=>∑ i,b i*y i
  let S : (Fin m→ℝ)→ℝ := fun y=>∑ i,y i
  let A : Set (Fin m→ℝ) := {y | 0≤T y}
  let D : Set (Fin m→ℝ) := {y | T y∈Icc 0 (q/8)}
  let C : Set (Fin m→ℝ) := {y | 4*(m:ℝ)/q<S y}
  let P : Set (Fin m→ℝ) := {y | ¬∀ i,0<y i}
  let H : Set (Fin m→ℝ) := {y | (∀ i,0<y i) ∧ q/8<T y ∧ S y≤4*(m:ℝ)/q}
  have hA : ENNReal.ofReal q≤μ A := hqD.trans
    (iInf_le (fun c : {c : Fin m→ℝ // ∑ i,c i*x i=0} =>
      (unitExpProduct m) {y | 0≤∑ i,c.val i*y i}) ⟨b,hbx⟩)
  have ha : q≤μ.real A := by
    have hh := ENNReal.toReal_mono (measure_ne_top μ A) hA
    simpa only [ENNReal.toReal_ofReal hq.le,Measure.real] using hh
  have hbj : b j≠0 := by intro h; rw [h,abs_zero] at hb; norm_num at hb
  have hD := unit_exp_linear_strip_upper b j hbj (q/8)
  have hdb : |(b j)⁻¹|≤2 := by rw [abs_inv]; exact (inv_le_comm₀ (abs_pos.mpr hbj) (by norm_num)).mpr (by simpa using hb)
  have hd : μ.real D≤q/4 := by
    have hmul := mul_le_mul_of_nonneg_right hdb (by positivity : 0≤q/8)
    have hh : μ D≤ENNReal.ofReal (q/4) := hD.trans (ENNReal.ofReal_le_ofReal (by linarith))
    have ht := ENNReal.toReal_mono ENNReal.ofReal_ne_top hh
    simpa only [Measure.real,ENNReal.toReal_ofReal (by positivity : 0≤q/4)] using ht
  have hM : 0<4*(m:ℝ)/q := by positivity
  have hc := unit_exp_sum_tail_upper m (4*(m:ℝ)/q) hM
  have hc' : μ.real C≤q/4 := by
    change μ.real C≤_
    refine hc.trans (le_of_eq ?_)
    field_simp [hq.ne',show (m:ℝ)≠0 by positivity] <;> ring
  have hp : μ P=0 := by
    have h := unitExpProduct_coordinates_positive m
    rw [ae_iff] at h
    exact h
  have hp' : μ.real P=0 := by simp [Measure.real,hp]
  have hsub : A⊆H∪(D∪(C∪P)) := by
    intro y hy
    by_cases hp : ∀ i,0<y i
    · by_cases hc : S y≤4*(m:ℝ)/q
      · by_cases hd : q/8<T y
        · exact Or.inl ⟨hp,hd,hc⟩
        · exact Or.inr (Or.inl ⟨hy,le_of_not_gt hd⟩)
      · exact Or.inr (Or.inr (Or.inl (lt_of_not_ge hc)))
    · exact Or.inr (Or.inr (Or.inr hp))
  have hu := (measureReal_mono (μ:=μ) hsub).trans (measureReal_union_le (μ:=μ) H (D∪(C∪P)))
  have hu' := measureReal_union_le (μ:=μ) D (C∪P)
  have hu'' := measureReal_union_le (μ:=μ) C P
  have hH : q/2≤μ.real H := by linarith
  exact (ENNReal.ofReal_le_ofReal hH).trans (ENNReal.ofReal_toReal (measure_ne_top μ H)).le

#print axioms FPT.unit_exp_linear_strip_upper
#print axioms FPT.unit_exp_margin_hit
end FPT
