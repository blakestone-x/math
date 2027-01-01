import LayerCakeMeasure

namespace Crofton
open MeasureTheory Set Filter intervalIntegral
open scoped Topology
variable {X:Type*} [MeasurableSpace X]
noncomputable def potential (μ:Measure X) (ρ:X→ℝ) (r:ℝ) : ℝ :=
  ∫ x,r/max r (ρ x) ∂μ
theorem potential_eq_mul_tail (μ:Measure X) [IsFiniteMeasure μ] {ρ:X→ℝ} (hρ:Measurable ρ)
    {r:ℝ} (hr:0<r) :
    potential μ ρ r=r*tailMass (mass μ ρ) r := by
  rw [tailMass_layercake μ hρ hr,←MeasureTheory.integral_const_mul]
  rfl
theorem potential_eq_min_kernel (μ:Measure X) {ρ:X→ℝ} (hρ:∀ x,0≤ρ x) {r:ℝ} (hr:0<r) :
    potential μ ρ r=∫ x,if ρ x=0 then 1 else min 1 (r/ρ x) ∂μ := by
  unfold potential
  apply MeasureTheory.integral_congr_ae
  apply ae_of_all
  intro x
  change r/max r (ρ x)=(if ρ x=0 then 1 else min 1 (r/ρ x))
  by_cases h:ρ x=0
  · simp [h,max_eq_left hr.le,hr.ne']
  · have hp:0<ρ x:=lt_of_le_of_ne (hρ x) (Ne.symm h)
    rw [if_neg h]
    by_cases hle:ρ x≤r
    · rw [max_eq_left hle,div_self hr.ne',min_eq_left]
      exact (le_div_iff₀ hp).mpr (by simpa using hle)
    · rw [max_eq_right (le_of_not_ge hle),min_eq_right]
      exact (div_le_iff₀ hp).mpr (by simpa using le_of_not_ge hle)
theorem potential_tendsto_zero (μ:Measure X) [IsFiniteMeasure μ] {ρ:X→ℝ} (hρ:Measurable ρ)
    (hn:∀ x,0≤ρ x) (hz:μ {x | ρ x=0}=0) :
    Tendsto (potential μ ρ) (𝓝[>] (0:ℝ)) (𝓝 0) := by
  unfold potential
  have H : Tendsto (fun r:ℝ=>∫ x,r/max r (ρ x) ∂μ) (𝓝[>] (0:ℝ)) (𝓝 (∫ x,(0:ℝ) ∂μ)) := by
    apply MeasureTheory.tendsto_integral_filter_of_dominated_convergence (fun _=>1)
    · apply Filter.Eventually.of_forall
      intro r
      exact (measurable_const.div (measurable_const.max hρ)).aestronglyMeasurable
    · filter_upwards [self_mem_nhdsWithin (s:=Ioi (0:ℝ))] with r hr
      apply ae_of_all
      intro x
      have hrpos:0<r:=hr
      have hmax:0<max r (ρ x):=hrpos.trans_le (le_max_left _ _)
      rw [Real.norm_eq_abs,abs_of_nonneg (div_nonneg hrpos.le hmax.le)]
      exact (div_le_one hmax).mpr (le_max_left _ _)
    · exact integrable_const _
    · have Hne:∀ᵐ x ∂μ,ρ x≠0 := by
        rw [ae_iff]
        simpa using hz
      filter_upwards [Hne] with x hx
      have hp:0<ρ x:=lt_of_le_of_ne (hn x) (Ne.symm hx)
      have hc:ContinuousAt (fun r:ℝ=>r/max r (ρ x)) 0 :=
        continuousAt_id.div (continuousAt_id.max continuousAt_const) (by simpa [max_eq_right hp.le] using hp.ne')
      have Hc:Tendsto (fun r:ℝ=>r/max r (ρ x)) (𝓝[>] 0) (𝓝 (0/max 0 (ρ x))) := hc.tendsto.mono_left nhdsWithin_le_nhds
      simpa [max_eq_right hp.le] using Hc
  simpa using H
theorem actual_mass_bootstrap_at_radius (μ:Measure X) [IsFiniteMeasure μ] {ρ:X→ℝ} (hρ:Measurable ρ)
    {a b C:ℝ} (ha:0<a) (hab:a≤b) (hC:0<C)
    (hineq:∀ t∈Icc a b,mass μ ρ t≤C*(potential μ ρ t)^2)
    (hsmall:potential μ ρ b≤1/(2*C)) :
    mass μ ρ a≤a^2/(C*b^2) := by
  apply quadratic_mass_bootstrap (B:=μ.real univ) ha hab hC
    (mass_monotone μ ρ).measurable (mass_nonnegative μ ρ) (mass_le_total μ ρ) (mass_monotone μ ρ)
  · intro t ht
    rw [←potential_eq_mul_tail μ hρ (ha.trans_le ht.1)]
    exact hineq t ht
  · rwa [←potential_eq_mul_tail μ hρ (ha.trans_le hab)]
theorem actual_mass_local_quadratic (μ:Measure X) [IsFiniteMeasure μ] {ρ:X→ℝ}
    (hρ:Measurable ρ) (hn:∀ x,0≤ρ x) (hz:μ {x | ρ x=0}=0)
    {R C:ℝ} (hR:0<R) (hC:0<C)
    (hineq:∀ t∈Ioo 0 R,mass μ ρ t≤C*(potential μ ρ t)^2) :
    ∃ b>0,b<R∧∀ a∈Ioc 0 b,mass μ ρ a≤a^2/(C*b^2) := by
  have hlim:=potential_tendsto_zero μ hρ hn hz
  have hsmall:∀ᶠ r in 𝓝[>] (0:ℝ), potential μ ρ r<1/(2*C):=
    hlim.eventually (Iio_mem_nhds (by positivity))
  have hnear:∀ᶠ r in 𝓝[>] (0:ℝ),r∈Ioo 0 R := by
    filter_upwards [self_mem_nhdsWithin (s:=Ioi (0:ℝ)),mem_nhdsWithin_of_mem_nhds (Iio_mem_nhds hR)] with r hr hR'
    exact ⟨hr,hR'⟩
  obtain ⟨b,hb,hbs⟩:=(hnear.and hsmall).exists
  refine ⟨b,hb.1,hb.2,?_⟩
  intro a ha
  exact actual_mass_bootstrap_at_radius μ hρ ha.1 ha.2 hC
    (fun t ht=>hineq t ⟨ha.1.trans_le ht.1,lt_of_le_of_lt ht.2 hb.2⟩) hbs.le
end Crofton

#print axioms Crofton.potential
#print axioms Crofton.potential_eq_mul_tail
#print axioms Crofton.potential_eq_min_kernel
#print axioms Crofton.potential_tendsto_zero
#print axioms Crofton.actual_mass_bootstrap_at_radius
#print axioms Crofton.actual_mass_local_quadratic
