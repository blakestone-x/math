module

public import FPTStripAndMargin

@[expose] public section

open MeasureTheory ProbabilityTheory Set Finset
open scoped ENNReal BigOperators

namespace FPT

/-- Tonelli factorization on actual finite-dimensional Lebesgue product. -/
theorem finite_real_volume_product_integral (m : ℕ)
    (f : Fin m→ℝ→ℝ≥0∞) (hf : ∀ i,Measurable (f i)) :
    ∫⁻ y : Fin m→ℝ,∏ i,f i (y i) = ∏ i,∫⁻ z,f i z := by
  induction m with
  | zero =>
    simp only [Fintype.prod_empty,lintegral_const,mul_one,one_mul]
    rw [MeasureTheory.Measure.volume_pi_eq_dirac]
    simp
  | succ m ih =>
    let e := MeasurableEquiv.piFinSuccAbove (fun _ : Fin (m+1)=>ℝ) 0
    have hmp : MeasurePreserving e volume (volume.prod volume) :=
      volume_preserving_piFinSuccAbove (fun _ : Fin (m+1)=>ℝ) 0
    let F : ℝ×(Fin m→ℝ)→ℝ≥0∞ := fun z=>f 0 z.1*∏ i : Fin m,f i.succ (z.2 i)
    have hF : Measurable F := (hf 0).comp measurable_fst |>.mul
      (Finset.measurable_prod Finset.univ fun i _=>(hf i.succ).comp ((measurable_pi_apply i).comp measurable_snd))
    have he (y : Fin (m+1)→ℝ) : F (e y)=∏ i,f i (y i) := by
      rw [Fin.prod_univ_succ]
      rfl
    have hmap := lintegral_map (μ:=(volume : Measure (Fin (m+1)→ℝ))) hF e.measurable
    rw [hmp.map_eq] at hmap
    calc
      _=∫⁻ y,F (e y) := lintegral_congr (fun y=>(he y).symm)
      _=∫⁻ z,F z ∂(volume.prod volume) := hmap.symm
      _ = ∫⁻ x : ℝ, ∫⁻ z : Fin m→ℝ, f 0 x * ∏ i,f i.succ (z i) := by
        rw [lintegral_prod _ hF.aemeasurable]
      _ = (∫⁻ x : ℝ,f 0 x)*(∫⁻ z : Fin m→ℝ,∏ i,f i.succ (z i)) := by
        have hmeas : Measurable (fun z : Fin m→ℝ=>∏ i,f i.succ (z i)) :=
          Finset.measurable_prod Finset.univ (fun i _=>(hf i.succ).comp (measurable_pi_apply i))
        simp_rw [lintegral_const_mul _ hmeas]
        rw [lintegral_mul_const _ (hf 0)]
      _=_ := by rw [ih (fun i=>f i.succ) (fun i=>hf i.succ),Fin.prod_univ_succ]

/-- Actual unit exponential vector has the product of scalar densities
with respect to ordinary coordinate Lebesgue measure. -/
theorem unitExpProduct_lebesgue_density (m : ℕ) :
    unitExpProduct m=volume.withDensity (fun y : Fin m→ℝ=>∏ i,exponentialPDF 1 (y i)) := by
  classical
  letI inst : ∀ _ : Fin m,IsProbabilityMeasure (expMeasure 1) := fun _=>isProbabilityMeasure_expMeasure zero_lt_one
  letI instσ : ∀ _ : Fin m,SigmaFinite (expMeasure 1) := fun i => by
    letI := inst i
    infer_instance
  unfold unitExpProduct
  apply Measure.pi_eq
  intro A hA
  rw [withDensity_apply _ (MeasurableSet.pi Set.countable_univ (fun i _=>hA i)),
    ←lintegral_indicator (MeasurableSet.pi Set.countable_univ (fun i _=>hA i))]
  let F : Fin m→ℝ→ℝ≥0∞ := fun i=>(A i).indicator (exponentialPDF 1)
  have hF (i : Fin m) : Measurable (F i) :=
    (measurable_exponentialPDFReal 1).ennreal_ofReal.indicator (hA i)
  have he (y : Fin m→ℝ) :
      (Set.pi Set.univ A).indicator (fun y=>∏ i,exponentialPDF 1 (y i)) y=∏ i,F i (y i) := by
    by_cases hy : y∈Set.pi Set.univ A
    · rw [indicator_of_mem hy]
      apply Finset.prod_congr rfl
      intro i hi
      unfold F
      rw [indicator_of_mem (hy i (Set.mem_univ i))]
    · rw [indicator_of_notMem hy]
      obtain ⟨i,hi⟩ : ∃ i,y i∉A i := by
        by_contra! hn
        exact hy (fun i _=>hn i)
      symm
      apply Finset.prod_eq_zero (Finset.mem_univ i)
      unfold F
      rw [indicator_of_notMem hi]
  rw [show (Set.pi Set.univ A).indicator (fun y=>∏ i,exponentialPDF 1 (y i)) =
    (fun y=>∏ i,F i (y i)) from funext he,finite_real_volume_product_integral m F hF]
  apply Finset.prod_congr rfl
  intro i hi
  unfold F
  rw [lintegral_indicator (hA i)]
  exact (withDensity_apply _ (hA i)).symm

/-- Homogeneous Lebesgue scaling on any finite-dimensional real coordinate
space, by the determinant of scalar multiplication. -/
theorem volume_pi_scale (m : ℕ) (a : ℝ) (ha : a≠0) :
    Measure.map (fun z : Fin m→ℝ=>fun i=>a*z i) volume =
      ENNReal.ofReal (|a⁻¹|^m) • volume := by
  let T : (Fin m→ℝ) →ₗ[ℝ] (Fin m→ℝ) := a • LinearMap.id
  have hdet : LinearMap.det T=a^m := by
    simp [T,LinearMap.det_smul,Module.finrank_pi]
  have hT : LinearMap.det T≠0 := by rw [hdet]; exact pow_ne_zero _ ha
  change Measure.map T volume=_
  rw [Real.map_linearMap_volume_pi_eq_smul_volume_pi hT,hdet,←inv_pow,abs_pow]

#print axioms FPT.unitExpProduct_lebesgue_density
#print axioms FPT.volume_pi_scale
end FPT
