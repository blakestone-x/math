import UniformCompactCenters
namespace Crofton
open Classical MeasureTheory Set Filter
variable {X:Type*} [MeasurableSpace X]
noncomputable def incidenceMass (μ:Measure X) (χ:Set (ℝ×X)) (s:ℝ) : ℝ :=
  μ.real {x | (s,x)∈χ}
noncomputable def incidenceLength (ν:Measure ℝ) (χ:Set (ℝ×X)) (x:X) : ℝ :=
  ν.real {s | (s,x)∈χ}
noncomputable def incidenceIndicator (χ:Set (ℝ×X)) (s:ℝ) (x:X) : ℝ :=
  if (s,x)∈χ then 1 else 0
theorem incidenceMass_integral (μ:Measure X) {χ:Set (ℝ×X)} (hχ:MeasurableSet χ) (s:ℝ) :
    ∫ x,incidenceIndicator χ s x ∂μ = incidenceMass μ χ s := by
  unfold incidenceMass incidenceIndicator
  change ∫ x, {x | (s,x)∈χ}.indicator (fun _=>(1:ℝ)) x ∂μ = _
  have H:MeasurableSet {x:X | (s,x)∈χ}:=hχ.preimage (measurable_const.prodMk measurable_id)
  rw [MeasureTheory.integral_indicator H,setIntegral_const,smul_eq_mul,mul_one]
theorem incidenceLength_integral (ν:Measure ℝ) {χ:Set (ℝ×X)} (hχ:MeasurableSet χ) (x:X) :
    ∫ s,incidenceIndicator χ s x ∂ν = incidenceLength ν χ x := by
  unfold incidenceLength incidenceIndicator
  change ∫ s, {s | (s,x)∈χ}.indicator (fun _=>(1:ℝ)) s ∂ν = _
  have H:MeasurableSet {s:ℝ | (s,x)∈χ}:=hχ.preimage (measurable_id.prodMk measurable_const)
  rw [MeasureTheory.integral_indicator H,setIntegral_const,smul_eq_mul,mul_one]
theorem incidenceIndicator_integrable (μ:Measure X) [IsFiniteMeasure μ] (ν:Measure ℝ) [IsFiniteMeasure ν]
    {χ:Set (ℝ×X)} (hχ:MeasurableSet χ) :
    Integrable (Function.uncurry (incidenceIndicator χ)) (ν.prod μ) := by
  apply (integrable_const (1:ℝ)).mono'
  · have H:Measurable (fun z:ℝ×X=>if z∈χ then (1:ℝ) else 0):=Measurable.ite hχ measurable_const measurable_const
    exact H.aestronglyMeasurable
  · apply ae_of_all
    intro z
    change |incidenceIndicator χ z.1 z.2|≤1
    unfold incidenceIndicator
    split_ifs <;> norm_num
theorem incidenceMass_integrable (μ:Measure X) [IsFiniteMeasure μ] (ν:Measure ℝ) [IsFiniteMeasure ν]
    {χ:Set (ℝ×X)} (hχ:MeasurableSet χ) :
    Integrable (incidenceMass μ χ) ν := by
  have H:(fun s=>∫ x,incidenceIndicator χ s x ∂μ)=incidenceMass μ χ:=funext (incidenceMass_integral μ hχ)
  rw [←H]
  exact (incidenceIndicator_integrable μ ν hχ).integral_prod_left
theorem incidenceLength_integrable (μ:Measure X) [IsFiniteMeasure μ] (ν:Measure ℝ) [IsFiniteMeasure ν]
    {χ:Set (ℝ×X)} (hχ:MeasurableSet χ) :
    Integrable (incidenceLength ν χ) μ := by
  have H:(fun x=>∫ s,incidenceIndicator χ s x ∂ν)=incidenceLength ν χ:=funext (incidenceLength_integral ν hχ)
  rw [←H]
  exact (incidenceIndicator_integrable μ ν hχ).integral_prod_right
theorem incidence_fubini (μ:Measure X) [IsFiniteMeasure μ] (ν:Measure ℝ) [IsFiniteMeasure ν]
    {χ:Set (ℝ×X)} (hχ:MeasurableSet χ) :
    ∫ s,incidenceMass μ χ s ∂ν = ∫ x,incidenceLength ν χ x ∂μ := by
  simp_rw [←incidenceMass_integral μ hχ,←incidenceLength_integral ν hχ]
  exact integral_integral_swap (incidenceIndicator_integrable μ ν hχ)
theorem potential_integrand_integrable (μ:Measure X) [IsFiniteMeasure μ] {ρ:X→ℝ} (hρ:Measurable ρ)
    {r:ℝ} (hr:0<r) :
    Integrable (fun x=>r/max r (ρ x)) μ := by
  apply (integrable_const (1:ℝ)).mono'
  · exact (measurable_const.div (measurable_const.max hρ)).aestronglyMeasurable
  · apply ae_of_all
    intro x
    have hmax:=hr.trans_le (le_max_left r (ρ x))
    rw [Real.norm_eq_abs,abs_of_nonneg (div_nonneg hr.le hmax.le)]
    exact (div_le_one hmax).mpr (le_max_left _ _)
theorem incidence_average_bound (μ:Measure X) [IsFiniteMeasure μ] (ν:Measure ℝ) [IsFiniteMeasure ν]
    {χ:Set (ℝ×X)} (hχ:MeasurableSet χ) {ρ:X→ℝ} (hρ:Measurable ρ) {r L:ℝ} (hr:0<r)
    (hcross:∀ x,incidenceLength ν χ x≤L*(r/max r (ρ x))) :
    ∫ s,incidenceMass μ χ s ∂ν ≤ L*potential μ ρ r := by
  rw [incidence_fubini μ ν hχ,potential,←MeasureTheory.integral_const_mul]
  exact integral_mono (incidenceLength_integrable μ ν hχ) ((potential_integrand_integrable μ hρ hr).const_mul L) hcross
theorem rectangle_average {f g:ℝ→ℝ} (ν₁ ν₂:Measure ℝ) [IsFiniteMeasure ν₁] [IsFiniteMeasure ν₂]
    {M C:ℝ} (hf:Integrable f ν₁) (hg:Integrable g ν₂) (hm:∀ᵐ s ∂ν₁,∀ᵐ t ∂ν₂,M≤C*f s*g t) :
    M*ν₁.real univ*ν₂.real univ≤C*(∫ s,f s ∂ν₁)*(∫ t,g t ∂ν₂) := by
  have H:∀ᵐ s ∂ν₁,ν₂.real univ*M≤C*f s*(∫ t,g t ∂ν₂):=by
    filter_upwards [hm] with s hs
    have H:=integral_mono_ae (integrable_const M) (hg.const_mul (C*f s)) hs
    rw [integral_const,smul_eq_mul,MeasureTheory.integral_const_mul] at H
    exact H
  have H2:=integral_mono_ae (integrable_const (ν₂.real univ*M)) ((hf.const_mul C).mul_const (∫ t,g t ∂ν₂)) H
  rw [integral_const,smul_eq_mul,MeasureTheory.integral_mul_const,MeasureTheory.integral_const_mul] at H2
  convert H2 using 1
  ring
theorem incidence_product_mass_bound (μ:Measure X) [IsFiniteMeasure μ] (ν₁ ν₂:Measure ℝ) [IsFiniteMeasure ν₁] [IsFiniteMeasure ν₂]
    {χ₁ χ₂:Set (ℝ×X)} (hχ₁:MeasurableSet χ₁) (hχ₂:MeasurableSet χ₂)
    {ρ:X→ℝ} (hρ:Measurable ρ) {r L C:ℝ} (hr:0<r) (_hL:0≤L) (hC:0≤C)
    (hν₁:0<ν₁.real univ) (hν₂:0<ν₂.real univ)
    (hcross₁:∀ x,incidenceLength ν₁ χ₁ x≤L*(r/max r (ρ x)))
    (hcross₂:∀ x,incidenceLength ν₂ χ₂ x≤L*(r/max r (ρ x)))
    (hrect:∀ᵐ s ∂ν₁,∀ᵐ t ∂ν₂,mass μ ρ r≤C*incidenceMass μ χ₁ s*incidenceMass μ χ₂ t) :
    mass μ ρ r≤(C*L^2/(ν₁.real univ*ν₂.real univ))*(potential μ ρ r)^2 := by
  have H:=rectangle_average ν₁ ν₂ (incidenceMass_integrable μ ν₁ hχ₁) (incidenceMass_integrable μ ν₂ hχ₂) hrect
  have H1:=incidence_average_bound μ ν₁ hχ₁ hρ hr hcross₁
  have H2:=incidence_average_bound μ ν₂ hχ₂ hρ hr hcross₂
  have hI1:0≤∫ s,incidenceMass μ χ₁ s ∂ν₁:=integral_nonneg (fun _=>ENNReal.toReal_nonneg)
  have hI2:0≤∫ s,incidenceMass μ χ₂ s ∂ν₂:=integral_nonneg (fun _=>ENNReal.toReal_nonneg)
  have Hbound:C*(∫ s,incidenceMass μ χ₁ s ∂ν₁)*(∫ t,incidenceMass μ χ₂ t ∂ν₂)≤C*(L*potential μ ρ r)^2:=by
    rw [mul_assoc,pow_two]
    exact mul_le_mul_of_nonneg_left (mul_le_mul H1 H2 hI2 (hI1.trans H1)) hC
  have Htot:=H.trans Hbound
  have hden:0<ν₁.real univ*ν₂.real univ:=mul_pos hν₁ hν₂
  have Hfinal:mass μ ρ r*(ν₁.real univ*ν₂.real univ)≤C*(L*potential μ ρ r)^2:=by simpa [mul_assoc] using Htot
  have Hdiv:mass μ ρ r≤C*(L*potential μ ρ r)^2/(ν₁.real univ*ν₂.real univ):=(le_div_iff₀ hden).mpr Hfinal
  convert Hdiv using 1
  ring
end Crofton

#print axioms Crofton.incidenceMass
#print axioms Crofton.incidenceLength
#print axioms Crofton.incidenceIndicator
#print axioms Crofton.incidenceMass_integral
#print axioms Crofton.incidenceLength_integral
#print axioms Crofton.incidenceIndicator_integrable
#print axioms Crofton.incidenceMass_integrable
#print axioms Crofton.incidenceLength_integrable
#print axioms Crofton.incidence_fubini
#print axioms Crofton.potential_integrand_integrable
#print axioms Crofton.incidence_average_bound
#print axioms Crofton.rectangle_average
#print axioms Crofton.incidence_product_mass_bound
