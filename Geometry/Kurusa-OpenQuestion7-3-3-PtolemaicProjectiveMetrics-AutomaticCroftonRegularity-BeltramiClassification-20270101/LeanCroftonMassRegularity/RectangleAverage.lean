import AffineCrossing
namespace Crofton
open Classical MeasureTheory Set
variable {X:Type*} [MeasurableSpace X]
def affineIncidence (α β:X→ℝ) (h:ℝ) : Set (ℝ×X) :=
  {z | |α z.2*z.1+β z.2|≤h}
theorem affineIncidence_measurable {α β:X→ℝ} (hα:Measurable α) (hβ:Measurable β) (h:ℝ) :
    MeasurableSet (affineIncidence α β h) := by
  have H:Measurable (fun z:ℝ×X=>α z.2*z.1+β z.2):=((hα.comp measurable_snd).mul measurable_fst).add (hβ.comp measurable_snd)
  exact measurableSet_le (continuous_abs.measurable.comp H) measurable_const
theorem affineIncidence_average (μ:Measure X) [IsFiniteMeasure μ] {α β ρ:X→ℝ}
    (hα:Measurable α) (hβ:Measurable β) (hρ:Measurable ρ) {A B H r C₂:ℝ}
    (hAB:A≤B) (hH:1≤H) (hr:0<r) (hC₂:0<C₂)
    (hgeom:∀ x,(∃ s∈Icc A B,|α x*s+β x|≤H*r)→ρ x≤C₂*|α x|+H*r) :
    ∫ s in Icc A B,incidenceMass μ (affineIncidence α β (H*r)) s ≤
      max ((B-A)*2*H) (4*H*C₂)*potential μ ρ r := by
  let ν:=volume.restrict (Icc A B)
  letI : IsFiniteMeasure ν:=⟨by dsimp [ν]; rw [Measure.restrict_apply_univ,Real.volume_Icc]; exact ENNReal.ofReal_lt_top⟩
  apply incidence_average_bound μ ν (affineIncidence_measurable hα hβ _) hρ hr
  intro x
  change affineCrossingLength A B (α x) (β x) (H*r)≤_
  exact affineCrossingLength_potential_bound hAB hH hr hC₂ (hgeom x)
theorem affine_rectangle_mass_bound (μ:Measure X) [IsFiniteMeasure μ] {α β₁ β₂ ρ:X→ℝ}
    (hα:Measurable α) (hβ₁:Measurable β₁) (hβ₂:Measurable β₂) (hρ:Measurable ρ)
    {A B D E H r C₂ C:ℝ} (hAB:A<B) (hDE:D<E) (hH:1≤H) (hr:0<r) (hC₂:0<C₂) (hC:0≤C)
    (hgeom₁:∀ x,(∃ s∈Icc A B,|α x*s+β₁ x|≤H*r)→ρ x≤C₂*|α x|+H*r)
    (hgeom₂:∀ x,(∃ t∈Icc D E,|α x*t+β₂ x|≤H*r)→ρ x≤C₂*|α x|+H*r)
    (hrect:∀ᵐ s ∂volume.restrict (Icc A B),∀ᵐ t ∂volume.restrict (Icc D E),
      mass μ ρ r≤C*incidenceMass μ (affineIncidence α β₁ (H*r)) s*incidenceMass μ (affineIncidence α β₂ (H*r)) t) :
    mass μ ρ r≤(C*(max (max ((B-A)*2*H) ((E-D)*2*H)) (4*H*C₂))^2/((B-A)*(E-D)))*(potential μ ρ r)^2 := by
  let ν₁:=volume.restrict (Icc A B)
  let ν₂:=volume.restrict (Icc D E)
  letI : IsFiniteMeasure ν₁:=⟨by dsimp [ν₁]; rw [Measure.restrict_apply_univ,Real.volume_Icc]; exact ENNReal.ofReal_lt_top⟩
  letI : IsFiniteMeasure ν₂:=⟨by dsimp [ν₂]; rw [Measure.restrict_apply_univ,Real.volume_Icc]; exact ENNReal.ofReal_lt_top⟩
  let L:=max (max ((B-A)*2*H) ((E-D)*2*H)) (4*H*C₂)
  have hL:0≤L:=by dsimp [L]; positivity
  have hν₁:ν₁.real univ=B-A:=by dsimp [ν₁]; rw [measureReal_restrict_apply_univ,Real.volume_real_Icc_of_le hAB.le]
  have hν₂:ν₂.real univ=E-D:=by dsimp [ν₂]; rw [measureReal_restrict_apply_univ,Real.volume_real_Icc_of_le hDE.le]
  have hcross₁:∀ x,incidenceLength ν₁ (affineIncidence α β₁ (H*r)) x≤L*(r/max r (ρ x)):=by
    intro x
    change affineCrossingLength A B (α x) (β₁ x) (H*r)≤_
    apply (affineCrossingLength_potential_bound hAB.le hH hr hC₂ (hgeom₁ x)).trans
    apply mul_le_mul_of_nonneg_right
    · exact max_le_max (le_max_left _ _) le_rfl
    · exact div_nonneg hr.le (hr.le.trans (le_max_left _ _))
  have hcross₂:∀ x,incidenceLength ν₂ (affineIncidence α β₂ (H*r)) x≤L*(r/max r (ρ x)):=by
    intro x
    change affineCrossingLength D E (α x) (β₂ x) (H*r)≤_
    apply (affineCrossingLength_potential_bound hDE.le hH hr hC₂ (hgeom₂ x)).trans
    apply mul_le_mul_of_nonneg_right
    · exact max_le_max (le_max_right _ _) le_rfl
    · exact div_nonneg hr.le (hr.le.trans (le_max_left _ _))
  have Hbound:=incidence_product_mass_bound μ ν₁ ν₂ (affineIncidence_measurable hα hβ₁ _)
    (affineIncidence_measurable hα hβ₂ _) hρ hr hL hC (by rw [hν₁]; linarith) (by rw [hν₂]; linarith) hcross₁ hcross₂ hrect
  simpa [hν₁,hν₂,L] using Hbound
end Crofton

#print axioms Crofton.affineIncidence
#print axioms Crofton.affineIncidence_measurable
#print axioms Crofton.affineIncidence_average
#print axioms Crofton.affine_rectangle_mass_bound
