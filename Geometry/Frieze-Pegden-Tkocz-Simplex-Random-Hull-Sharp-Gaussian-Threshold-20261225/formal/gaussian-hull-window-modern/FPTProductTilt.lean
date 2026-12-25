module

public import FPTExpMoments
public import FPTIndependentMoments
public import Mathlib.MeasureTheory.Constructions.Pi

@[expose] public section

open MeasureTheory ProbabilityTheory Set Finset
open scoped ENNReal BigOperators

namespace FPT

/-- Actual coordinate marginals of the finite product of probability laws. -/
theorem finite_pi_coordinate_law {ι : Type*} [Fintype ι] (ν : ι→Measure ℝ)
    [∀ i, IsProbabilityMeasure (ν i)] (i : ι) :
    Measure.map (fun x : ι→ℝ => x i) (Measure.pi ν) = ν i := by
  classical
  ext s hs
  rw [Measure.map_apply (measurable_pi_apply i) hs]
  have hrect : (fun x : ι→ℝ => x i) ⁻¹' s =
      Set.pi Set.univ (fun j => if j=i then s else Set.univ) := by
    ext x
    simp only [Set.mem_preimage,Set.mem_pi,Set.mem_univ,true_implies]
    constructor
    · intro hx j
      by_cases h : j=i
      · subst j; simpa using hx
      · simp [h]
    · intro hx
      simpa using hx i
  rw [hrect,Measure.pi_pi]
  calc
    _ = ∏ j : ι, if j=i then ν i s else 1 := by
      apply Finset.prod_congr rfl
      intro j hj
      by_cases h : j=i
      · subst j; simp
      · simp [h]
    _ = _ := by simp

theorem finite_pi_coordinates_independent {ι : Type*} [Fintype ι] (ν : ι→Measure ℝ)
    [∀ i, IsProbabilityMeasure (ν i)] :
    iIndepFun (fun i (x : ι→ℝ) => x i) (Measure.pi ν) := by
  apply (iIndepFun_iff_map_fun_eq_pi_map (fun i=>(measurable_pi_apply i).aemeasurable)).mpr
  rw [show (fun (x : ι→ℝ) i=>x i)=id by rfl,Measure.map_id]
  congr 1
  funext i
  exact (finite_pi_coordinate_law ν i).symm

/-- Likelihood ratio of the positive-rate exponential measure with target
rate s relative to source rate r. -/
noncomputable def expRateLikelihood (r s x : ℝ) : ℝ≥0∞ :=
  ENNReal.ofReal ((s/r)*Real.exp ((r-s)*x))

theorem expRateLikelihood_measurable (r s : ℝ) : Measurable (expRateLikelihood r s) := by
  unfold expRateLikelihood
  fun_prop

theorem expMeasure_change_rate (r s : ℝ) (hr : 0<r) (_hs : 0<s) :
    (expMeasure r).withDensity (expRateLikelihood r s) = expMeasure s := by
  change (volume.withDensity (exponentialPDF r)).withDensity (expRateLikelihood r s) =
    volume.withDensity (exponentialPDF s)
  have hPDF : Measurable (exponentialPDF r) := (measurable_exponentialPDFReal r).ennreal_ofReal
  rw [←withDensity_mul volume hPDF (expRateLikelihood_measurable r s)]
  congr 1
  funext x
  simp only [Pi.mul_apply]
  by_cases hx : 0≤x
  · rw [exponentialPDF_of_nonneg hx,exponentialPDF_of_nonneg hx]
    unfold expRateLikelihood
    rw [←ENNReal.ofReal_mul (mul_nonneg hr.le (Real.exp_nonneg _))]
    congr 1
    have he : Real.exp (-(r*x))*Real.exp ((r-s)*x)=Real.exp (-(s*x)) := by
      rw [←Real.exp_add]
      congr 1
      ring
    calc
      _ = (r*(s/r))*(Real.exp (-(r*x))*Real.exp ((r-s)*x)) := by ring
      _ = _ := by rw [he]; field_simp [hr.ne']
  · rw [exponentialPDF_of_neg (lt_of_not_ge hx),exponentialPDF_of_neg (lt_of_not_ge hx),zero_mul]

/-- Actual finite-product exponential likelihood ratio, proved on measurable
rectangles via the kernel-checked coordinate independence and product
integral factorization. -/
theorem expProduct_change_rates {ι : Type*} [Fintype ι]
    (r s : ι→ℝ) (hr : ∀ i,0<r i) (hs : ∀ i,0<s i) :
    (Measure.pi (fun i=>expMeasure (r i))).withDensity
      (fun x : ι→ℝ => ∏ i, expRateLikelihood (r i) (s i) (x i)) =
        Measure.pi (fun i=>expMeasure (s i)) := by
  classical
  let ν := fun i=>expMeasure (r i)
  let ν' := fun i=>expMeasure (s i)
  letI : ∀ i,IsProbabilityMeasure (ν i) := fun i=>isProbabilityMeasure_expMeasure (hr i)
  letI : ∀ i,IsProbabilityMeasure (ν' i) := fun i=>isProbabilityMeasure_expMeasure (hs i)
  let μ := Measure.pi ν
  apply Eq.symm
  apply Measure.pi_eq
  intro A hA
  rw [withDensity_apply _ (MeasurableSet.pi Set.countable_univ (fun i _=>hA i)),
    ←lintegral_indicator (MeasurableSet.pi Set.countable_univ (fun i _=>hA i))]
  let F : ι→ℝ→ℝ≥0∞ := fun i => (A i).indicator (expRateLikelihood (r i) (s i))
  let X : ι→(ι→ℝ)→ℝ≥0∞ := fun i x=>F i (x i)
  have hF (i : ι) : Measurable (F i) := (expRateLikelihood_measurable (r i) (s i)).indicator (hA i)
  have hX (i : ι) : Measurable (X i) := (hF i).comp (measurable_pi_apply i)
  have hI : iIndepFun X μ := (finite_pi_coordinates_independent ν).comp F hF
  have hrect (x : ι→ℝ) :
      (Set.pi Set.univ A).indicator (fun x => ∏ i, expRateLikelihood (r i) (s i) (x i)) x =
        ∏ i, X i x := by
    by_cases hx : x∈Set.pi Set.univ A
    · rw [indicator_of_mem hx]
      apply Finset.prod_congr rfl
      intro i hi
      unfold X F
      rw [indicator_of_mem (hx i (Set.mem_univ i))]
    · rw [indicator_of_notMem hx]
      have hsome : ∃ i,x i∉A i := by
        by_contra hn
        push_neg at hn
        apply hx
        intro i hi
        exact hn i
      obtain ⟨i,hi⟩ := hsome
      symm
      apply Finset.prod_eq_zero (Finset.mem_univ i)
      unfold X F
      rw [indicator_of_notMem hi]
  calc
    _ = ∫⁻ x, ∏ i, X i x ∂μ := lintegral_congr hrect
    _ = ∏ i, ∫⁻ x, X i x ∂μ := lintegral_prod_eq_prod_lintegral_of_indepFun Finset.univ X hI hX
    _ = _ := by
      apply Finset.prod_congr rfl
      intro i hi
      have hm : Measurable (fun x : ι→ℝ => x i) := measurable_pi_apply i
      have hmap : (∫⁻ v, F i v ∂Measure.map (fun x : ι→ℝ=>x i) μ) = ∫⁻ x,F i (x i) ∂μ :=
        lintegral_map (hF i) hm
      change (∫⁻ x,F i (x i) ∂μ) = ν' i (A i)
      rw [←hmap,show μ=Measure.pi ν from rfl,finite_pi_coordinate_law ν i]
      unfold F ν ν'
      rw [lintegral_indicator (hA i),←withDensity_apply _ (hA i),
        expMeasure_change_rate (r i) (s i) (hr i) (hs i)]

#print axioms FPT.finite_pi_coordinate_law
#print axioms FPT.finite_pi_coordinates_independent
#print axioms FPT.expMeasure_change_rate
#print axioms FPT.expProduct_change_rates
end FPT
