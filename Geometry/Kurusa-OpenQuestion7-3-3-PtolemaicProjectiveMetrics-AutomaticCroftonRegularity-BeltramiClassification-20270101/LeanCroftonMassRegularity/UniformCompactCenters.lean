import ActualPotential

namespace Crofton
open MeasureTheory Set Filter intervalIntegral
open scoped Topology
variable {X:Type*} [MetricSpace X] [MeasurableSpace X] [BorelSpace X]
theorem potential_center_continuous (μ:Measure X) [IsFiniteMeasure μ] {r:ℝ} (hr:0<r) :
    Continuous (fun c:X=>potential μ (dist c) r) := by
  apply continuous_iff_continuousAt.mpr
  intro c
  unfold potential
  change Tendsto (fun y:X=>∫ x,r/max r (dist y x) ∂μ) (𝓝 c) (𝓝 (∫ x,r/max r (dist c x) ∂μ))
  apply MeasureTheory.tendsto_integral_filter_of_dominated_convergence (fun _=>1)
  · apply Filter.Eventually.of_forall
    intro y
    exact (measurable_const.div (measurable_const.max (continuous_const.dist continuous_id).measurable)).aestronglyMeasurable
  · apply Filter.Eventually.of_forall
    intro y
    apply ae_of_all
    intro x
    have hmax:=hr.trans_le (le_max_left r (dist y x))
    rw [Real.norm_eq_abs,abs_of_nonneg (div_nonneg hr.le hmax.le)]
    exact (div_le_one hmax).mpr (le_max_left _ _)
  · exact integrable_const _
  · apply ae_of_all
    intro x
    exact (continuousAt_const.div (continuousAt_const.max (continuousAt_id.dist continuousAt_const))
      (hr.trans_le (le_max_left r (dist c x))).ne').tendsto
theorem potential_radius_mono (μ:Measure X) [IsFiniteMeasure μ] (c:X) {r s:ℝ} (hr:0<r) (hrs:r≤s) :
    potential μ (dist c) r≤potential μ (dist c) s := by
  unfold potential
  have hs:=hr.trans_le hrs
  have hInt (u:ℝ) (hu:0<u):Integrable (fun x:X=>u/max u (dist c x)) μ:=by
    apply (integrable_const (1:ℝ)).mono'
    · exact (measurable_const.div (measurable_const.max (continuous_const.dist continuous_id).measurable)).aestronglyMeasurable
    · apply ae_of_all
      intro x
      have hmax:=hu.trans_le (le_max_left u (dist c x))
      rw [Real.norm_eq_abs,abs_of_nonneg (div_nonneg hu.le hmax.le)]
      exact (div_le_one hmax).mpr (le_max_left _ _)
  apply integral_mono (hInt r hr) (hInt s hs)
  intro x
  change r/max r (dist c x)≤s/max s (dist c x)
  by_cases h:dist c x≤s
  · rw [max_eq_left h,div_self hs.ne']
    exact (div_le_one (hr.trans_le (le_max_left _ _))).mpr (le_max_left _ _)
  · have h':s<dist c x:=lt_of_not_ge h
    rw [max_eq_right (hrs.trans h'.le),max_eq_right h'.le]
    exact div_le_div_of_nonneg_right hrs (by positivity)
theorem potential_center_pointwise_zero (μ:Measure X) [IsFiniteMeasure μ] [NoAtoms μ] (c:X) :
    Tendsto (potential μ (dist c)) (𝓝[>] (0:ℝ)) (𝓝 0) := by
  apply potential_tendsto_zero μ (continuous_const.dist continuous_id).measurable (fun _=>dist_nonneg)
  have H:{x:X|dist c x=0}={c}:=by ext x; simp [dist_eq_zero,eq_comm]
  change μ {x:X|dist c x=0}=0
  rw [H,measure_singleton]
noncomputable def radiusSequence (n:ℕ) : ℝ := 1/(n+1:ℝ)
theorem radiusSequence_pos (n:ℕ) : 0<radiusSequence n := by unfold radiusSequence; positivity
theorem radiusSequence_anti : Antitone radiusSequence := by
  intro n m h
  unfold radiusSequence
  apply div_le_div_of_nonneg_left zero_le_one (by positivity)
  exact_mod_cast Nat.succ_le_succ h
theorem radiusSequence_tendsto : Tendsto radiusSequence atTop (𝓝[>] (0:ℝ)) := by
  apply tendsto_nhdsWithin_iff.mpr
  exact ⟨tendsto_one_div_add_atTop_nhds_zero_nat,Eventually.of_forall radiusSequence_pos⟩
theorem potential_uniform_on_compact (μ:Measure X) [IsFiniteMeasure μ] [NoAtoms μ] {T:Set X} (hT:IsCompact T) :
    TendstoUniformlyOn (fun n c=>potential μ (dist c) (radiusSequence n)) (fun _=>0) atTop T := by
  apply Antitone.tendstoUniformlyOn_of_forall_tendsto hT
  · exact fun n=>(potential_center_continuous μ (radiusSequence_pos n)).continuousOn
  · intro c _ n m h
    exact potential_radius_mono μ c (radiusSequence_pos m) (radiusSequence_anti h)
  · exact continuousOn_const
  · intro c _
    exact (potential_center_pointwise_zero μ c).comp radiusSequence_tendsto
theorem metric_ball_mass_uniform_quadratic (μ:Measure X) [IsFiniteMeasure μ] [NoAtoms μ]
    {T:Set X} (hT:IsCompact T) {R C:ℝ} (hR:0<R) (hC:0<C)
    (hineq:∀ c∈T,∀ t∈Ioo 0 R,mass μ (dist c) t≤C*(potential μ (dist c) t)^2) :
    ∃ b>0,b<R∧∀ c∈T,∀ a∈Ioc 0 b, mass μ (dist c) a≤a^2/(C*b^2) := by
  have H:=Metric.tendstoUniformlyOn_iff.mp (potential_uniform_on_compact μ hT) (1/(2*C)) (by positivity)
  have HR:∀ᶠ n:ℕ in atTop,radiusSequence n<R:=(radiusSequence_tendsto.mono_right nhdsWithin_le_nhds).eventually (Iio_mem_nhds hR)
  obtain ⟨n,hn,hnR⟩:=(H.and HR).exists
  let b:=radiusSequence n
  refine ⟨b,radiusSequence_pos n,hnR,?_⟩
  intro c hc a ha
  have Hsmall:potential μ (dist c) b≤1/(2*C):=by
    have Hn:=hn c hc
    simp [Real.dist_eq] at Hn
    refine (le_abs_self _).trans ?_
    change |potential μ (dist c) (radiusSequence n)|≤1/(2*C)
    simpa [div_eq_mul_inv,mul_inv_rev] using Hn.le
  exact actual_mass_bootstrap_at_radius μ (continuous_const.dist continuous_id).measurable ha.1 ha.2 hC
    (fun t ht=>hineq c hc t ⟨ha.1.trans_le ht.1,lt_of_le_of_lt ht.2 hnR⟩) Hsmall
end Crofton

#print axioms Crofton.potential_center_continuous
#print axioms Crofton.potential_radius_mono
#print axioms Crofton.potential_center_pointwise_zero
#print axioms Crofton.radiusSequence
#print axioms Crofton.radiusSequence_pos
#print axioms Crofton.radiusSequence_anti
#print axioms Crofton.radiusSequence_tendsto
#print axioms Crofton.potential_uniform_on_compact
#print axioms Crofton.metric_ball_mass_uniform_quadratic
