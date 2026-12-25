module

public import FPTSignedDensity
public import FPTProductTilt
public import FPTScaledAntiConcentration
public import FPTTiltedMomentLaw
public import FPTBarrier

@[expose] public section

open MeasureTheory ProbabilityTheory Set Finset
open scoped ENNReal BigOperators

namespace FPT

noncomputable def expTiltLinear {ι : Type*} [Fintype ι]
    (r : ι→ℝ) (x : ι→ℝ) : ℝ := ∑ i, (1-r i)*x i

/-- Actual tilted product-exponential Laplace lower bound, with explicit
constant. All moments and the density shape are derived, not assumed. -/
theorem tilted_product_laplace_lower {m : ℕ} (r : Fin m→ℝ)
    (hr : ∀ i,0<r i) (hc : ∑ i,((r i)⁻¹-1)=0)
    (hnonunit : ∃ i,r i≠1) :
    let V : ℝ := ∑ i,((r i)⁻¹-1)^2
    ENNReal.ofReal (Real.exp (-1)/(1048576*(9:ℝ)^4*(1+Real.sqrt V))) ≤
      ∫⁻ x in {x : Fin m→ℝ | 0≤expTiltLinear r x},
        ENNReal.ofReal (Real.exp (-expTiltLinear r x))
          ∂Measure.pi (fun i=>expMeasure (r i)) := by
  dsimp only
  let ν := fun i=>expMeasure (r i)
  letI : ∀ i,IsProbabilityMeasure (ν i) := fun i=>isProbabilityMeasure_expMeasure (hr i)
  let μ := Measure.pi ν
  let E : Fin m→(Fin m→ℝ)→ℝ := fun i x=>x i
  let Z := expTiltLinear r
  let V : ℝ := ∑ i,((r i)⁻¹-1)^2
  let s := Real.sqrt V
  have hE (i : Fin m) : Measurable (E i) := measurable_pi_apply i
  have hI : iIndepFun E μ := finite_pi_coordinates_independent ν
  have hLaw (i : Fin m) : Measure.map (E i) μ=expMeasure (r i) := finite_pi_coordinate_law ν i
  have hM := tilted_exponential_sum_moments μ E r hr hE hI hLaw hc
  obtain ⟨hZ,hInt,hMean,hVar,hFourth⟩ := hM
  change Measurable Z at hZ
  have hv0 : 0<V := by
    obtain ⟨i,hi⟩ := hnonunit
    have hh : (r i)⁻¹-1≠0 := by
      intro h
      have h' : (r i)⁻¹=1 := by linarith
      have hh' : (r i)⁻¹*r i = 1 := inv_mul_cancel₀ (hr i).ne'
      rw [h',one_mul] at hh'
      exact hi hh'
    exact Finset.sum_pos' (fun j _=>sq_nonneg _) ⟨i,Finset.mem_univ i,sq_pos_of_ne_zero hh⟩
  have hs : 0<s := Real.sqrt_pos.mpr hv0
  have hs2 : s^2=V := Real.sq_sqrt hv0.le
  have hSome : ∃ i∈(Finset.univ : Finset (Fin m)), (1-r i)≠0 := by
    obtain ⟨i,hi⟩ := hnonunit
    exact ⟨i,Finset.mem_univ i,by intro h; exact hi (by linarith)⟩
  have hQC : HasQCDensity (Measure.map Z μ) :=
    independent_signed_exp_sum_hasQC μ E r (fun i=>1-r i) hr hE hI hLaw Finset.univ hSome
  obtain ⟨f,hfi,hfm,hfn,hqc,hden⟩ := hQC
  let P := Measure.map Z μ
  letI : IsProbabilityMeasure P := Measure.isProbabilityMeasure_map hZ.aemeasurable
  have hpInt (k : ℕ) (hk : k≤4) : Integrable (fun z : ℝ=>z^k) P := by
    apply (integrable_map_measure (measurable_id.pow_const k).aemeasurable.aestronglyMeasurable hZ.aemeasurable).mpr
    exact hInt k hk
  have hP1 : Integrable (fun z : ℝ=>z) P := by simpa only [pow_one] using hpInt 1 (by omega)
  have hPa : Integrable (fun z : ℝ=>|z|) P := hP1.abs
  have hPmom (k : ℕ) :
      (∫ z : ℝ,z^k ∂P) = ∫ x,Z x^k ∂μ :=
    integral_map (μ:=μ) hZ.aemeasurable (measurable_id.pow_const k).aemeasurable.aestronglyMeasurable
  have hPm : ∫ z : ℝ,z ∂P=0 := by
    have hh := hPmom 1
    simp only [pow_one] at hh
    rw [hh]
    exact hMean
  have hPv : ∫ z : ℝ,z^2 ∂P=s^2 := by
    rw [hPmom,hs2]
    exact hVar
  have hPf : ∫ z : ℝ,z^4 ∂P≤9*s^4 := by
    rw [hPmom,show s^4=V^2 by rw [show s^4=(s^2)^2 by ring,hs2]]
    exact hFourth
  have hden' (a b : ℝ) : P.real (Icc a b)=∫ z in Icc a b,f z := by
    change (Measure.map Z μ).real _=_
    rw [hden,probability_density_interval_mass f hfm hfn a b]
  have hLap := centered_unimodal_laplace_lower P f 9 s (by norm_num) hs hP1 hPa
    (hpInt 2 (by omega)) (hpInt 4 (by omega)) hPm hPv hPf hfi hden' (fun a b z => hqc a z b)
  have hexp : Measurable (fun z : ℝ=>ENNReal.ofReal (Real.exp (-z))) :=
    ((measurable_id.neg).exp).ennreal_ofReal
  have hset : MeasurableSet (Ici (0:ℝ)) := measurableSet_Ici
  have hEq : (∫⁻ z in Ici (0:ℝ), ENNReal.ofReal (Real.exp (-z)) ∂P) =
      ∫⁻ x in {x : Fin m→ℝ | 0≤Z x}, ENNReal.ofReal (Real.exp (-Z x)) ∂μ :=
    setLIntegral_map hset hexp hZ
  have hdenInt : (∫⁻ z in Ici (0:ℝ), ENNReal.ofReal (Real.exp (-z)) ∂P) =
      ∫⁻ z in Ici (0:ℝ), ENNReal.ofReal (Real.exp (-z)*f z) := by
    change (∫⁻ z in Ici (0:ℝ), ENNReal.ofReal (Real.exp (-z)) ∂Measure.map Z μ) = _
    rw [hden,setLIntegral_withDensity_eq_setLIntegral_mul _ hfm.ennreal_ofReal hexp hset]
    apply lintegral_congr
    intro z
    simp only [Pi.mul_apply]
    rw [←ENNReal.ofReal_mul (hfn z),mul_comm (f z)]
  rw [←hdenInt,hEq] at hLap
  exact hLap

#print axioms FPT.tilted_product_laplace_lower
end FPT
