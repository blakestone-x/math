import Equality
noncomputable section
namespace Haight
open Set MeasureTheory ENNReal
theorem ae_mul_preserve {P:ℝ→Prop} (h:∀ᵐ x ∂(volume:Measure ℝ), P x)
    {a:ℝ} (ha:a≠0) : ∀ᵐ x ∂(volume:Measure ℝ), P (a*x) := by
  rw [ae_iff] at h ⊢
  change volume ((a * ·) ⁻¹' {x | ¬P x})=0
  rw [Real.volume_preimage_mul_left ha,h,mul_zero]
theorem pullback_union_subset (S:Set ℝ) (j:Fin 6) : (⋃ n:ℕ,pullbackInterval S n j) ⊆dualInterval j := by
  intro x hx
  obtain ⟨n,hn⟩:=mem_iUnion.mp hx
  exact hn.1
theorem weighted_integral_exact {S:Set ℝ} (hm:MeasurableSet S) (hS:Admissible S) :
    ∫⁻ x in S, profile x =
      ∑ j:Fin 6, ENNReal.ofReal ((weights j:ℝ)/60)*volume (⋃ n:ℕ,pullbackInterval S n j) := by
  unfold profile
  rw [lintegral_finset_sum]
  · apply Finset.sum_congr rfl
    intro j hj
    rw [lintegral_tsum (fun n=>(term_measurable n j).aemeasurable)]
    simp_rw [term_lintegral_restrict S hm]
    rw [ENNReal.tsum_mul_left,← measure_iUnion (pullback_disjoint hS j) (fun n=>pullback_measurable hm n j)]
  · intro j hj
    exact Measurable.ennreal_tsum fun n=>term_measurable n j
theorem ae_saturation_interval {S:Set ℝ} (hm:MeasurableSet S) (hS:Admissible S) (hsub:S⊆Ioi 1)
    (he:volume S=ENNReal.ofReal (1141/720:ℝ)) (j:Fin 6) :
    ∀ᵐ x ∂(volume:Measure ℝ),x∈dualInterval j → ∃ n:ℕ,((n+1:ℕ):ℝ)*x∈S := by
  have hbound := (ae_restrict_iff' hm).mpr (ae_cover.mono fun x hx hxS=>hx (hsub hxS))
  have hl := lintegral_mono_ae hbound
  rw [lintegral_one,Measure.restrict_apply_univ,he,weighted_integral_exact hm hS] at hl
  have hsum : (∑ j:Fin 6, ENNReal.ofReal ((weights j:ℝ)/60)*volume (⋃ n:ℕ,pullbackInterval S n j)) =
       ∑ j:Fin 6, ENNReal.ofReal ((weights j:ℝ)/60)*volume (dualInterval j) := by
    apply le_antisymm
    · exact Finset.sum_le_sum (fun i hi=>mul_le_mul_right (measure_mono (pullback_union_subset S i)) _)
    · rw [exact_dual_constant]
      exact hl
  have hweights (i:Fin 6) : ENNReal.ofReal ((weights i:ℝ)/60)≠0 := by
    apply ne_of_gt
    apply ENNReal.ofReal_pos.mpr
    have H: (0:ℝ)<weights i := by exact_mod_cast weights_nonneg i
    positivity
  have hvol : volume (⋃ n:ℕ,pullbackInterval S n j)=volume (dualInterval j) := by
    apply le_antisymm (measure_mono (pullback_union_subset S j))
    by_contra! H
    let f (i:Fin 6):ℝ≥0∞ := ENNReal.ofReal ((weights i:ℝ)/60)*volume (⋃ n:ℕ,pullbackInterval S n i)
    let g (i:Fin 6):ℝ≥0∞ := ENNReal.ofReal ((weights i:ℝ)/60)*volume (dualInterval i)
    have hle (i:Fin 6) : f i≤g i := mul_le_mul_right (measure_mono (pullback_union_subset S i)) _
    have hstrict : f j<g j := ENNReal.mul_lt_mul_right (hweights j) ENNReal.ofReal_ne_top H
    have hre : (∑ i∈Finset.univ.erase j,f i)≤∑ i∈Finset.univ.erase j,g i := Finset.sum_le_sum fun i hi=>hle i
    have hfin : (∑ i∈Finset.univ.erase j,g i)≠∞ := by
      apply ne_of_lt
      have hb : (∑ i∈Finset.univ.erase j,g i)≤∑ i,g i :=
        Finset.sum_le_sum_of_subset (Finset.erase_subset _ _)
      have he: (∑ i,g i)=ENNReal.ofReal (1141/720:ℝ) := exact_dual_constant
      exact hb.trans_lt (he ▸ ENNReal.ofReal_lt_top)
    have hlt := (add_le_add hre (le_refl (f j))).trans_lt (ENNReal.add_lt_add_left hfin hstrict)
    rw [Finset.sum_erase_add _ _ (Finset.mem_univ j),Finset.sum_erase_add _ _ (Finset.mem_univ j)] at hlt
    change (∑ i,f i)=∑ i,g i at hsum
    rw [hsum] at hlt
    exact (lt_irrefl _ hlt).elim
  have hfin : volume (⋃ n:ℕ,pullbackInterval S n j)≠∞ := by
    rw [hvol,dualInterval,Real.volume_Ioo]
    exact ENNReal.ofReal_ne_top
  have hdiff : volume (dualInterval j \ ⋃ n:ℕ,pullbackInterval S n j)=0 := by
    rw [measure_diff (pullback_union_subset S j) (MeasurableSet.iUnion (fun n=>pullback_measurable hm n j)).nullMeasurableSet hfin,hvol,tsub_self]
  have hae := (ae_le_set.mpr hdiff : dualInterval j ≤ᵐ[(volume:Measure ℝ)] (⋃ n:ℕ,pullbackInterval S n j))
  filter_upwards [hae] with x hx hI
  obtain ⟨n,hn⟩:=mem_iUnion.mp (hx hI)
  exact ⟨n,hn.2⟩
theorem ae_cover_in_E {S:Set ℝ} (hm:MeasurableSet S) (hS:Admissible S) (hsub:S⊆Ioi 1)
    (he:volume S=ENNReal.ofReal (1141/720:ℝ)) :
    ∀ᵐ x ∂(volume:Measure ℝ), (∀ n:ℕ,((n+1:ℕ):ℝ)*x∈S → ((n+1:ℕ):ℝ)*x∈equalityInterval) ∧
        (∀ j:Fin 6, x∈dualInterval j → ∃ n:ℕ,((n+1:ℕ):ℝ)*x∈S) := by
  apply Filter.Eventually.and
  · rw [ae_all_iff]
    intro n
    exact ae_mul_preserve (ae_support_of_eq hm hS hsub he) (by positivity : ((n+1:ℕ):ℝ)≠0)
  · rw [ae_all_iff]
    exact fun j=>ae_saturation_interval hm hS hsub he j
end Haight

#print axioms Haight.ae_mul_preserve
#print axioms Haight.pullback_union_subset
#print axioms Haight.weighted_integral_exact
#print axioms Haight.ae_saturation_interval
#print axioms Haight.ae_cover_in_E
