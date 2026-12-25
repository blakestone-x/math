module

public import FPTProductTilt
public import FPTMomentBall
public import FPTBarrier

@[expose] public section

open MeasureTheory ProbabilityTheory Set Finset
open scoped ENNReal BigOperators

namespace FPT

/-- Actual nonnegative-mean exponential halfspace probability, from the
centered finite-sum moment bound alone. -/
theorem nonnegative_mean_exp_halfspace_lower {m : ℕ} (b : Fin m→ℝ)
    (hmean : 0≤∑ i,b i) :
    ENNReal.ofReal (1/(512*(9:ℝ)^2)) ≤
      (Measure.pi (fun _ : Fin m=>expMeasure 1)) {y : Fin m→ℝ | 0≤∑ i,b i*y i} := by
  classical
  let ν := fun _ : Fin m=>expMeasure 1
  letI instν : ∀ i,IsProbabilityMeasure (ν i) := fun _=>isProbabilityMeasure_expMeasure zero_lt_one
  letI instσ : ∀ i,SigmaFinite (ν i) := fun i => by
    letI := instν i
    infer_instance
  let μ := Measure.pi ν
  letI instμ : IsProbabilityMeasure μ := @MeasureTheory.Measure.pi.instIsProbabilityMeasure _ _ _ _ ν instν
  let E : Fin m→(Fin m→ℝ)→ℝ := fun i y=>y i
  let A : Set (Fin m→ℝ) := {y | 0≤∑ i,b i*y i}
  by_cases hzero : ∀ i,b i=0
  · have hA : A=Set.univ := by
      ext y
      simp [A,hzero]
    change _ ≤ μ A
    rw [hA,measure_univ,←ENNReal.ofReal_one]
    exact ENNReal.ofReal_le_ofReal (by norm_num)
  have hE (i : Fin m) : Measurable (E i) := measurable_pi_apply i
  have hI : iIndepFun E μ := @finite_pi_coordinates_independent _ _ ν instν
  have hLaw (i : Fin m) : Measure.map (E i) μ=expMeasure 1 := @finite_pi_coordinate_law _ _ ν instν i
  let g : Fin m→ℝ→ℝ := fun i x=>b i*(x-1)
  let X : Fin m→(Fin m→ℝ)→ℝ := fun i z=>g i (E i z)
  have hg (i : Fin m) : Measurable (g i) := by unfold g; fun_prop
  have hX (i : Fin m) : Measurable (X i) := (hg i).comp (hE i)
  have hIX : iIndepFun X μ := hI.comp g hg
  have hInt (i : Fin m) (k : ℕ) : Integrable (fun z=>X i z^k) μ := by
    have h := (centered_exp_pow_integrable 1 zero_lt_one k).const_mul ((b i)^k)
    have hi : Integrable (fun x => (g i x)^k) (expMeasure 1) := by
      unfold g
      simpa only [one_mul,mul_pow] using h
    rw [←hLaw i] at hi
    exact (integrable_map_measure ((hg i).pow_const k).aemeasurable.aestronglyMeasurable
      (hE i).aemeasurable).mp hi
  have hMom (i : Fin m) (k : ℕ) :
      rawMoment μ (X i) k = (b i)^k*∫ x,(x-1)^k ∂expMeasure 1 := by
    unfold rawMoment
    have h := integral_map (μ:=μ) (hE i).aemeasurable
      ((hg i).pow_const k).aemeasurable.aestronglyMeasurable
    change (∫ x,(g i x)^k ∂Measure.map (E i) μ)=∫ z,X i z^k ∂μ at h
    rw [hLaw i] at h
    rw [←h]
    unfold g
    simp only [mul_pow,integral_const_mul]
  have hM1 (i : Fin m) : rawMoment μ (X i) 1=0 := by
    rw [hMom]
    simpa only [one_mul,pow_one,mul_zero] using congrArg (fun q:ℝ=>b i*q) (centered_exp_moments 1 zero_lt_one).1
  have hM2 (i : Fin m) : rawMoment μ (X i) 2=(b i)^2 := by
    rw [hMom]
    have h := (centered_exp_moments 1 zero_lt_one).2.1
    simp only [one_mul] at h
    rw [h,mul_one]
  have hM4 (i : Fin m) : rawMoment μ (X i) 4=9*(b i)^4 := by
    rw [hMom]
    have h := (centered_exp_moments 1 zero_lt_one).2.2
    simp only [one_mul] at h
    rw [h]
    ring
  have hK (i : Fin m) : rawMoment μ (X i) 4≤9*(rawMoment μ (X i) 2)^2 := by
    rw [hM2,hM4]
    ring_nf
    exact le_rfl
  let Z : (Fin m→ℝ)→ℝ := fun z=>∑ i,X i z
  let V : ℝ := ∑ i,(b i)^2
  have hsum := independent_sum_centered_kurtosis μ X hX hIX 9 (by norm_num)
    (fun i k _=>hInt i k) hM1 hK Finset.univ
  obtain ⟨hIS,hMS,hVS,hKS⟩ := hsum
  have hv : (∑ i,rawMoment μ (X i) 2)=V := by
    unfold V
    apply Finset.sum_congr rfl
    intro i hi
    exact hM2 i
  rw [hv] at hVS
  rw [hVS] at hKS
  unfold rawMoment at hMS hVS hKS
  have hZ : Measurable Z := Finset.measurable_sum Finset.univ (fun i _=>hX i)
  have hV : 0<V := by
    push_neg at hzero
    obtain ⟨i,hi⟩ := hzero
    exact Finset.sum_pos' (fun j _=>sq_nonneg _) ⟨i,Finset.mem_univ i,sq_pos_of_ne_zero hi⟩
  let s := Real.sqrt V
  have hs : 0<s := Real.sqrt_pos.mpr hV
  have hs2 : s^2=V := Real.sq_sqrt hV.le
  let W : (Fin m→ℝ)→ℝ := fun z=>s⁻¹*Z z
  have hW : Measurable W := measurable_const.mul hZ
  have hWi : Integrable W μ := by
    have h := hIS 1 (by omega)
    simp only [pow_one] at h
    exact h.const_mul _
  have hWa : Integrable (fun z=>|W z|) μ := hWi.abs
  have hW2 : Integrable (fun z=>W z^2) μ := by
    unfold W
    simp only [mul_pow]
    exact (hIS 2 (by omega)).const_mul _
  have hW4 : Integrable (fun z=>W z^4) μ := by
    unfold W
    simp only [mul_pow]
    exact (hIS 4 (by omega)).const_mul _
  have hWm : ∫ z,W z ∂μ=0 := by
    unfold W Z
    simp only [pow_one] at hMS
    rw [integral_const_mul,hMS,mul_zero]
  have hWv : ∫ z,W z^2 ∂μ=1 := by
    unfold W Z
    simp only [mul_pow,integral_const_mul,hVS,←hs2,inv_pow]
    exact inv_mul_cancel₀ (sq_pos_of_pos hs).ne'
  have hWfour : ∫ z,W z^4 ∂μ≤9 := by
    unfold W Z
    simp only [mul_pow,integral_const_mul]
    calc
      _≤(s⁻¹)^4*(9*V^2) := mul_le_mul_of_nonneg_left hKS (by positivity)
      _=_ := by rw [←hs2]; field_simp [hs.ne']
  have hright := centered_right_mass μ W 9 (by norm_num) hW hWi hWa hW2 hW4 hWm hWv hWfour
  have hsub : {y | W y ∈ Icc (1/(32*(9:ℝ))) (32*9)} ⊆ A := by
    intro y hy
    have hWpos : 0≤W y := (by norm_num : 0≤1/(32*(9:ℝ))).trans hy.1
    have hZpos : 0≤Z y := nonneg_of_mul_nonneg_right hWpos (inv_pos.mpr hs)
    have heq : Z y = (∑ i,b i*E i y)-∑ i,b i := by
      unfold Z
      calc
        _ = ∑ i,(b i*E i y-b i) := by
          apply Finset.sum_congr rfl
          intro i hi
          unfold X g
          ring
        _ = _ := by rw [Finset.sum_sub_distrib]
    change 0≤∑ i,b i*E i y
    linarith
  have hmono := measureReal_mono (μ:=μ) hsub (measure_ne_top μ A)
  have hreal : 1/(512*(9:ℝ)^2)≤μ.real A := hright.trans hmono
  change ENNReal.ofReal (1/(512*(9:ℝ)^2))≤μ A
  have hfinite : μ A<⊤ := measure_lt_top μ A
  exact (ENNReal.ofReal_le_ofReal hreal).trans (ENNReal.ofReal_toReal hfinite.ne).le

#print axioms FPT.nonnegative_mean_exp_halfspace_lower
end FPT
