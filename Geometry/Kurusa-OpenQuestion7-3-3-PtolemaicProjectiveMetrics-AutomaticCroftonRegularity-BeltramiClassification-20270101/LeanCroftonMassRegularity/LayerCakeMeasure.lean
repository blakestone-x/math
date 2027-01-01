import TailMassBootstrap

namespace Crofton
open MeasureTheory Set Filter intervalIntegral
variable {X:Type*} [MeasurableSpace X]
noncomputable def mass (μ:Measure X) (ρ:X→ℝ) (t:ℝ) : ℝ := μ.real {x | ρ x≤t}
theorem mass_nonnegative (μ:Measure X) (ρ:X→ℝ) (t:ℝ) :
    0≤mass μ ρ t := ENNReal.toReal_nonneg
theorem mass_monotone (μ:Measure X) [IsFiniteMeasure μ] (ρ:X→ℝ) :
    Monotone (mass μ ρ) := by
  intro s t h
  exact measureReal_mono (fun x hx=>hx.trans h)
theorem mass_le_total (μ:Measure X) [IsFiniteMeasure μ] (ρ:X→ℝ) (t:ℝ) :
    mass μ ρ t≤μ.real univ := measureReal_mono (subset_univ _)
noncomputable def kernel (ρ:X→ℝ) (x:X) (t:ℝ) : ℝ := if ρ x≤t then (t^2)⁻¹ else 0
theorem kernel_integrable (μ:Measure X) [IsFiniteMeasure μ] {ρ:X→ℝ} (hρ:Measurable ρ)
    {r:ℝ} (hr:0<r) :
    Integrable (Function.uncurry (kernel ρ)) (μ.prod (volume.restrict (Ioi r))) := by
  have H:IntegrableOn (fun t:ℝ=>t^(-2:ℝ)) (Ioi r):=integrableOn_Ioi_rpow_of_lt (by norm_num) hr
  refine (H.comp_snd μ).mono' ?_ ?_
  · apply Measurable.aestronglyMeasurable
    unfold kernel Function.uncurry
    exact Measurable.ite (measurableSet_le (hρ.comp measurable_fst) measurable_snd)
      ((measurable_snd.pow_const 2).inv) measurable_const
  · apply ae_of_all
    intro z
    change |kernel ρ z.1 z.2|≤z.2^(-2:ℝ)
    rw [Real.rpow_neg_ofNat,zpow_neg]
    unfold kernel
    split_ifs
    · exact le_of_eq (abs_of_nonneg (by positivity))
    · simp only [abs_zero]; positivity
theorem inv_sq_tail {r:ℝ} (hr:0<r) :
    (∫ t in Ioi r,(t^2)⁻¹)=r⁻¹ := by
  have H:=integral_Ioi_rpow_of_lt (by norm_num :(-2:ℝ)< -1) hr
  norm_num at H
  simpa [Real.rpow_neg_one] using H
omit [MeasurableSpace X] in theorem kernel_integral_right {ρ:X→ℝ} (x:X) {r:ℝ} (hr:0<r) :
    (∫ t in Ioi r,kernel ρ x t)=(max r (ρ x))⁻¹ := by
  unfold kernel
  change (∫ t, (Ici (ρ x)).indicator (fun t:ℝ=>(t^2)⁻¹) t ∂volume.restrict (Ioi r))=_
  rw [MeasureTheory.integral_indicator measurableSet_Ici,Measure.restrict_restrict measurableSet_Ici]
  by_cases h:ρ x≤r
  · have Hset:Ici (ρ x)∩Ioi r=Ioi r:=inter_eq_right.mpr (fun t ht=>h.trans ht.le)
    rw [max_eq_left h,Hset]
    exact inv_sq_tail hr
  · have hlt:=lt_of_not_ge h
    have Hset:Ici (ρ x)∩Ioi r=Ici (ρ x):=inter_eq_left.mpr (fun t ht=>hlt.trans_le ht)
    rw [max_eq_right hlt.le,Hset,integral_Ici_eq_integral_Ioi]
    exact inv_sq_tail (hr.trans hlt)
theorem kernel_integral_left (μ:Measure X) {ρ:X→ℝ} (hρ:Measurable ρ) (t:ℝ) :
    (∫ x,kernel ρ x t ∂μ)=mass μ ρ t/t^2 := by
  unfold kernel mass
  change (∫ x, {x | ρ x≤t}.indicator (fun _=>(t^2)⁻¹) x ∂μ)=_
  rw [MeasureTheory.integral_indicator (measurableSet_le hρ measurable_const),setIntegral_const,smul_eq_mul]
  ring
theorem tailMass_layercake (μ:Measure X) [IsFiniteMeasure μ] {ρ:X→ℝ} (hρ:Measurable ρ) {r:ℝ} (hr:0<r) :
    tailMass (mass μ ρ) r = ∫ x,(max r (ρ x))⁻¹ ∂μ := by
  unfold tailMass
  simp_rw [←kernel_integral_left μ hρ]
  rw [←integral_integral_swap (kernel_integrable μ hρ hr)]
  simp_rw [kernel_integral_right _ hr]
end Crofton

#print axioms Crofton.mass
#print axioms Crofton.mass_nonnegative
#print axioms Crofton.mass_monotone
#print axioms Crofton.mass_le_total
#print axioms Crofton.kernel
#print axioms Crofton.kernel_integrable
#print axioms Crofton.inv_sq_tail
#print axioms Crofton.kernel_integral_right
#print axioms Crofton.kernel_integral_left
#print axioms Crofton.tailMass_layercake
