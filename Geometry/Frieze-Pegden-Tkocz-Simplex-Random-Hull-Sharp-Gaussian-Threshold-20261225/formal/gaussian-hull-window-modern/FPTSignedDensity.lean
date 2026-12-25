module

public import FPTConvolutionDensity
public import FPTIndependentMoments
public import Mathlib.MeasureTheory.Measure.Lebesgue.Basic

@[expose] public section

open MeasureTheory ProbabilityTheory Set Finset
open scoped ENNReal BigOperators

namespace FPT

/-- A probability measure with a measurable nonnegative integrable,
interval-quasiconcave density representative. -/
def HasQCDensity (ν : Measure ℝ) : Prop :=
  ∃ f : ℝ → ℝ, Integrable f volume ∧ Measurable f ∧ (∀ x,0≤f x) ∧
    (∀ a z b : ℝ, a≤z → z≤b → min (f a) (f b)≤f z) ∧
      ν = volume.withDensity (fun x => ENNReal.ofReal (f x))

/-- Exact Lebesgue density scaling law for any nonzero real scalar, including
reflection. -/
theorem map_density_mul (f : ℝ → ℝ≥0∞) (hf : Measurable f) (a : ℝ) (ha : a≠0) :
    Measure.map (fun x : ℝ => a*x) (volume.withDensity f) =
      volume.withDensity (fun y => ENNReal.ofReal |a⁻¹| * f (a⁻¹*y)) := by
  refine Measure.ext_of_lintegral _ ?_
  intro h hh
  have hma : Measurable (fun x : ℝ => a*x) := measurable_const.mul measurable_id
  have hmi : Measurable (fun x : ℝ => a⁻¹*x) := measurable_const.mul measurable_id
  have hmh : Measurable (fun x : ℝ => h (a*x)) := hh.comp hma
  have hmF : Measurable (fun y : ℝ => ENNReal.ofReal |a⁻¹| * f (a⁻¹*y)) :=
    measurable_const.mul (hf.comp hmi)
  rw [lintegral_map hh hma, lintegral_withDensity_eq_lintegral_mul volume hf hmh,
    lintegral_withDensity_eq_lintegral_mul volume hmF hh]
  simp only [Pi.mul_apply]
  let H : ℝ → ℝ≥0∞ := fun y => f (a⁻¹*y)*h y
  have hmH : Measurable H := (hf.comp hmi).mul hh
  calc
    _ = ∫⁻ x, H (a*x) := by
      apply lintegral_congr
      intro x
      unfold H
      rw [← mul_assoc, inv_mul_cancel₀ ha, one_mul]
    _ = ∫⁻ y, H y ∂Measure.map (fun x : ℝ => a*x) volume := (lintegral_map hmH hma).symm
    _ = ENNReal.ofReal |a⁻¹| * ∫⁻ y, H y := by
      rw [Real.map_volume_mul_left ha,lintegral_smul_measure]
      rfl
    _ = _ := by
      rw [←lintegral_const_mul _ hmH]
      apply lintegral_congr
      intro x
      unfold H
      rw [mul_assoc]

noncomputable def scaledDensity (a : ℝ) (f : ℝ → ℝ) (y : ℝ) : ℝ :=
  |a⁻¹| * f (a⁻¹*y)

theorem map_real_density_mul (f : ℝ → ℝ) (hf : Measurable f) (a : ℝ) (ha : a≠0) :
    Measure.map (fun x : ℝ => a*x) (volume.withDensity (fun x => ENNReal.ofReal (f x))) =
      volume.withDensity (fun y => ENNReal.ofReal (scaledDensity a f y)) := by
  rw [map_density_mul _ hf.ennreal_ofReal a ha]
  congr 1
  funext x
  unfold scaledDensity
  rw [ENNReal.ofReal_mul (abs_nonneg _)]

/-- Nonnegative measurable density of any probability measure is integrable. -/
theorem integrable_of_probability_density (f : ℝ → ℝ) (hf : Measurable f) (hfn : ∀ x,0≤f x)
    [IsProbabilityMeasure (volume.withDensity (fun x => ENNReal.ofReal (f x)))] :
    Integrable f volume := by
  refine ⟨hf.aestronglyMeasurable, ?_⟩
  rw [hasFiniteIntegral_iff_norm]
  have he : (fun x => ENNReal.ofReal ‖f x‖) = fun x => ENNReal.ofReal (f x) := by
    ext x
    rw [Real.norm_eq_abs,abs_of_nonneg (hfn x)]
  rw [he, ←setLIntegral_univ, ←withDensity_apply _ MeasurableSet.univ, measure_univ]
  exact ENNReal.one_lt_top

theorem scaledDensity_qc (a : ℝ) (ha : a≠0) (f : ℝ → ℝ)
    (hqc : ∀ x z y : ℝ, x≤z → z≤y → min (f x) (f y)≤f z) :
    ∀ x z y : ℝ, x≤z → z≤y → min (scaledDensity a f x) (scaledDensity a f y)≤scaledDensity a f z := by
  intro x z y hxz hzy
  unfold scaledDensity
  rw [←mul_min_of_nonneg _ _ (abs_nonneg (a⁻¹))]
  apply mul_le_mul_of_nonneg_left _ (abs_nonneg _)
  rcases lt_or_gt_of_ne ha with han | hap
  · have hneg : a⁻¹≤0 := (inv_neg''.mpr han).le
    rw [min_comm]
    exact hqc _ _ _ (mul_le_mul_of_nonpos_left hzy hneg) (mul_le_mul_of_nonpos_left hxz hneg)
  · have hpos : 0≤a⁻¹ := (inv_pos.mpr hap).le
    exact hqc _ _ _ (mul_le_mul_of_nonneg_left hxz hpos) (mul_le_mul_of_nonneg_left hzy hpos)

theorem hasQCDensity_scale (ν : Measure ℝ) [IsProbabilityMeasure ν]
    (hν : HasQCDensity ν) (a : ℝ) (ha : a≠0) :
    HasQCDensity (Measure.map (fun x : ℝ => a*x) ν) := by
  obtain ⟨f,hfi,hfm,hfn,hqc,hfν⟩ := hν
  have hm : Measurable (fun x : ℝ => a*x) := measurable_const.mul measurable_id
  letI : IsProbabilityMeasure (Measure.map (fun x : ℝ => a*x) ν) :=
    Measure.isProbabilityMeasure_map hm.aemeasurable
  have hmap : Measure.map (fun x : ℝ => a*x) ν =
    volume.withDensity (fun y => ENNReal.ofReal (scaledDensity a f y)) := by
      rw [hfν,map_real_density_mul f hfm a ha]
  have hfm' : Measurable (scaledDensity a f) := measurable_const.mul (hfm.comp (measurable_const.mul measurable_id))
  have hfn' (x : ℝ) : 0≤scaledDensity a f x := mul_nonneg (abs_nonneg _) (hfn _)
  letI : IsProbabilityMeasure (volume.withDensity (fun y => ENNReal.ofReal (scaledDensity a f y))) :=
    hmap ▸ inferInstance
  exact ⟨scaledDensity a f,integrable_of_probability_density _ hfm' hfn',hfm',hfn',
    scaledDensity_qc a ha f hqc,hmap⟩

theorem expPDFReal_formula (r x : ℝ) :
    exponentialPDFReal r x = if 0≤x then r*Real.exp (-(r*x)) else 0 := by
  unfold exponentialPDFReal gammaPDFReal
  simp only [Real.rpow_one,Real.Gamma_one,div_one,sub_self,Real.rpow_zero,mul_one]

theorem hasQCDensity_exponential (r : ℝ) (hr : 0<r) : HasQCDensity (expMeasure r) := by
  let f := exponentialPDFReal r
  have hm : Measurable f := measurable_exponentialPDFReal r
  have hn (x : ℝ) : 0≤f x := exponentialPDFReal_nonneg hr x
  letI : IsProbabilityMeasure (expMeasure r) := isProbabilityMeasure_expMeasure hr
  have hEq : expMeasure r = volume.withDensity (fun x => ENNReal.ofReal (f x)) := rfl
  letI : IsProbabilityMeasure (volume.withDensity (fun x => ENNReal.ofReal (f x))) := hEq ▸ inferInstance
  refine ⟨f,integrable_of_probability_density _ hm hn,hm,hn,?_,hEq⟩
  intro a z b haz hzb
  by_cases ha : 0≤a
  · have hz := ha.trans haz
    have hb := hz.trans hzb
    have hfb : f b≤f z := by
      unfold f
      rw [expPDFReal_formula,expPDFReal_formula,if_pos hb,if_pos hz]
      exact mul_le_mul_of_nonneg_left
        (Real.exp_le_exp.mpr (by nlinarith [mul_nonneg hr.le (sub_nonneg.mpr hzb)])) hr.le
    exact (min_le_right _ _).trans hfb
  · have hfa : f a=0 := by unfold f; rw [expPDFReal_formula,if_neg ha]
    rw [hfa]
    exact (min_le_left _ _).trans (hn z)

theorem expMeasure_scale_positive (r a : ℝ) (_hr : 0<r) (ha : 0<a) :
    Measure.map (fun x : ℝ => a*x) (expMeasure r) = expMeasure (r/a) := by
  change Measure.map (fun x : ℝ => a*x) (volume.withDensity (exponentialPDF r)) =
    volume.withDensity (exponentialPDF (r/a))
  have hPDF : Measurable (exponentialPDF r) := (measurable_exponentialPDFReal r).ennreal_ofReal
  rw [map_density_mul _ hPDF a ha.ne']
  congr 1
  funext y
  rw [abs_of_pos (inv_pos.mpr ha)]
  by_cases hy : 0≤y
  · rw [exponentialPDF_of_nonneg (mul_nonneg (inv_pos.mpr ha).le hy),exponentialPDF_of_nonneg hy,
      ←ENNReal.ofReal_mul (inv_pos.mpr ha).le]
    congr 1
    rw [show r*(a⁻¹*y) = (r/a)*y by field_simp [ha.ne']]
    field_simp [ha.ne']
  · rw [exponentialPDF_of_neg (mul_neg_of_pos_of_neg (inv_pos.mpr ha) (lt_of_not_ge hy)),
      exponentialPDF_of_neg (lt_of_not_ge hy),mul_zero]

theorem hasQCDensity_conv_exponential (ν : Measure ℝ) [IsProbabilityMeasure ν]
    (hν : HasQCDensity ν) (r : ℝ) (hr : 0<r) : HasQCDensity (ν.conv (expMeasure r)) := by
  obtain ⟨f,hfi,hfm,hfn,hqc,hfν⟩ := hν
  have hmap : ν.conv (expMeasure r) =
      volume.withDensity (fun x => ENNReal.ofReal (expSmooth r f x)) := by
    rw [hfν,expSmooth_conv_measure r hr f hfi hfm hfn]
  letI : IsProbabilityMeasure (volume.withDensity (fun x => ENNReal.ofReal (f x))) := hfν ▸ inferInstance
  exact ⟨expSmooth r f,expSmooth_integrable r hr f hfi hfm hfn,
    expSmooth_measurable r hr f hfi hfm hfn,expSmooth_nonnegative r hr f hfn,
    expSmooth_quasiconcave_general r hr f hfi hfm hfn hqc,hmap⟩

/-- Actual law identity for a sum of independent real random variables. -/
theorem independent_add_map_conv {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω)
    [IsProbabilityMeasure μ] (X Y : Ω→ℝ) (hX : Measurable X) (hY : Measurable Y)
    (hI : IndepFun X Y μ) :
    Measure.map (fun z => X z+Y z) μ = (Measure.map X μ).conv (Measure.map Y μ) := by
  unfold Measure.conv
  rw [←(indepFun_iff_map_prod_eq_prod_map_map hX.aemeasurable hY.aemeasurable).mp hI,
    Measure.map_map (measurable_fst.add measurable_snd) (hX.prodMk hY)]
  rfl

theorem add_positive_exp_hasQC {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω)
    [IsProbabilityMeasure μ] (X E : Ω→ℝ) (hX : Measurable X) (hE : Measurable E)
    (hI : IndepFun X E μ) (hQC : HasQCDensity (Measure.map X μ)) (r : ℝ) (hr : 0<r)
    (hLaw : Measure.map E μ=expMeasure r) (a : ℝ) (ha : 0<a) :
    HasQCDensity (Measure.map (fun z=>X z+a*E z) μ) := by
  let Y : Ω→ℝ := fun z=>a*E z
  have hY : Measurable Y := measurable_const.mul hE
  have hIY : IndepFun X Y μ := hI.comp measurable_id (measurable_const.mul measurable_id)
  have hYL : Measure.map Y μ=expMeasure (r/a) := by
    unfold Y
    have hma : Measurable (fun x : ℝ=>a*x) := measurable_const.mul measurable_id
    rw [show (fun z => a*E z)=((fun x : ℝ=>a*x) ∘ E) by rfl,
      ←Measure.map_map hma hE,hLaw,expMeasure_scale_positive r a hr ha]
  rw [independent_add_map_conv μ X Y hX hY hIY,hYL]
  letI : IsProbabilityMeasure (Measure.map X μ) := Measure.isProbabilityMeasure_map hX.aemeasurable
  exact hasQCDensity_conv_exponential _ hQC (r/a) (div_pos hr ha)

/-- Adding any nonzero signed exponential coefficient to an independent
quasiconcave density preserves the existence of such a density. -/
theorem add_signed_exp_hasQC {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω)
    [IsProbabilityMeasure μ] (X E : Ω→ℝ) (hX : Measurable X) (hE : Measurable E)
    (hI : IndepFun X E μ) (hQC : HasQCDensity (Measure.map X μ)) (r : ℝ) (hr : 0<r)
    (hLaw : Measure.map E μ=expMeasure r) (a : ℝ) (ha : a≠0) :
    HasQCDensity (Measure.map (fun z=>X z+a*E z) μ) := by
  rcases lt_or_gt_of_ne ha with han | hap
  · let X' : Ω→ℝ := fun z => -X z
    have hX' : Measurable X' := hX.neg
    have hI' : IndepFun X' E μ := hI.comp measurable_neg measurable_id
    letI : IsProbabilityMeasure (Measure.map X μ) := Measure.isProbabilityMeasure_map hX.aemeasurable
    have hQC' : HasQCDensity (Measure.map X' μ) := by
      have h := hasQCDensity_scale _ hQC (-1) (by norm_num)
      have hmneg : Measurable (fun x : ℝ=>(-1)*x) := measurable_const.mul measurable_id
      rwa [Measure.map_map hmneg hX,
        show ((fun x : ℝ => (-1)*x) ∘ X)=X' by ext z; simp [X']] at h
    have hsum := add_positive_exp_hasQC μ X' E hX' hE hI' hQC' r hr hLaw (-a) (neg_pos.mpr han)
    have hM : Measurable (fun z => X' z+(-a)*E z) := hX'.add (measurable_const.mul hE)
    letI : IsProbabilityMeasure (Measure.map (fun z => X' z+(-a)*E z) μ) :=
      Measure.isProbabilityMeasure_map hM.aemeasurable
    have hnew := hasQCDensity_scale _ hsum (-1) (by norm_num)
    have hmneg : Measurable (fun x : ℝ=>(-1)*x) := measurable_const.mul measurable_id
    rwa [Measure.map_map hmneg hM,
      show ((fun x : ℝ=> (-1)*x) ∘ (fun z=>X' z+(-a)*E z)) = (fun z=>X z+a*E z) by
        ext z; simp only [Function.comp_apply]; unfold X'; ring] at hnew
  · exact add_positive_exp_hasQC μ X E hX hE hI hQC r hr hLaw a hap

#print axioms FPT.map_density_mul
#print axioms FPT.hasQCDensity_scale
#print axioms FPT.hasQCDensity_exponential
#print axioms FPT.expMeasure_scale_positive
#print axioms FPT.add_signed_exp_hasQC
/-- Actual finite sums of jointly independent signed exponentials possess a
quasiconcave density whenever at least one coefficient is nonzero. No
possible cancellation of signs changes this conclusion. -/
theorem independent_signed_exp_sum_hasQC {Ω ι : Type*} [MeasurableSpace Ω]
    (μ : Measure Ω) [IsProbabilityMeasure μ] (E : ι→Ω→ℝ)
    (r a : ι→ℝ) (hr : ∀ i,0<r i) (hE : ∀ i, Measurable (E i))
    (hI : iIndepFun E μ) (hLaw : ∀ i, Measure.map (E i) μ=expMeasure (r i))
    (s : Finset ι) (hs : ∃ i∈s,a i≠0) :
    HasQCDensity (Measure.map (fun z=>∑ i∈s,a i*E i z) μ) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp at hs
  | insert j s hj ih =>
    have hSome : a j≠0 ∨ ∃ i∈s,a i≠0 := by
      obtain ⟨i,hi,ha⟩ := hs
      rcases Finset.mem_insert.mp hi with rfl | hi
      · exact Or.inl ha
      · exact Or.inr ⟨i,hi,ha⟩
    by_cases hjs : a j=0
    · have hs' : ∃ i∈s,a i≠0 := hSome.resolve_left (not_not.mpr hjs)
      simpa only [Finset.sum_insert hj,hjs,zero_mul,zero_add] using ih hs'
    · by_cases hs' : ∃ i∈s,a i≠0
      · let X : Ω→ℝ := fun z=>∑ i∈s,a i*E i z
        have hX : Measurable X := Finset.measurable_sum s (fun i _=>measurable_const.mul (hE i))
        let Y : ι→Ω→ℝ := fun i z => (if i=j then 1 else a i)*E i z
        have hY (i : ι) : Measurable (Y i) := measurable_const.mul (hE i)
        have hIY : iIndepFun Y μ := hI.comp
          (fun i x=>(if i=j then 1 else a i)*x) (fun i=>measurable_const.mul measurable_id)
        have hsum : (∑ i∈s,Y i) = X := by
          funext z
          rw [Finset.sum_apply]
          unfold X
          apply Finset.sum_congr rfl
          intro i hi
          have hne : i≠j := fun h=>hj (h ▸ hi)
          simp [Y,hne]
        have hYj : Y j=E j := by funext z; simp [Y]
        have hIXj : IndepFun X (E j) μ := by
          have h := hIY.indepFun_finset_sum_of_notMem hY hj
          rwa [hsum,hYj] at h
        have hQC : HasQCDensity (Measure.map X μ) := ih hs'
        have h := add_signed_exp_hasQC μ X (E j) hX (hE j) hIXj hQC (r j) (hr j) (hLaw j) (a j) hjs
        simpa only [Finset.sum_insert hj, X, add_comm] using h
      · have hzero (z : Ω) : (∑ i∈s,a i*E i z)=0 := by
          apply Finset.sum_eq_zero
          intro i hi
          have hz : a i=0 := by by_contra hn; exact hs' ⟨i,hi,hn⟩
          rw [hz,zero_mul]
        have hmeas : Measurable (fun x : ℝ=>a j*x) := measurable_const.mul measurable_id
        letI : IsProbabilityMeasure (expMeasure (r j)) := isProbabilityMeasure_expMeasure (hr j)
        have h := hasQCDensity_scale _ (hasQCDensity_exponential (r j) (hr j)) (a j) hjs
        rw [←hLaw j,Measure.map_map hmeas (hE j)] at h
        simpa only [Finset.sum_insert hj,hzero,add_zero,Function.comp_apply] using h

/-- Convert the actual density measure identity to the interval-mass
formulation used by the anti-concentration theorem. -/
theorem probability_density_interval_mass (f : ℝ→ℝ) (hfm : Measurable f) (hfn : ∀ x,0≤f x)
    (a b : ℝ) :
    (volume.withDensity (fun x=>ENNReal.ofReal (f x))).real (Icc a b) =
      ∫ x in Icc a b, f x := by
  unfold Measure.real
  rw [withDensity_apply _ measurableSet_Icc]
  exact (integral_eq_lintegral_of_nonneg_ae (ae_of_all _ hfn) hfm.aestronglyMeasurable).symm

#print axioms FPT.independent_signed_exp_sum_hasQC
#print axioms FPT.probability_density_interval_mass
end FPT
