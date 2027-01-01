import StabilityTail
import StabilityBridge
import DualMeasure
import Primal
import Mathlib.MeasureTheory.Measure.Typeclasses.NoAtoms
noncomputable section
namespace HaightStability
open Set MeasureTheory ENNReal
open Haight (Admissible)
open scoped BigOperators
theorem term_measurable (n:ℕ) (j:Fin 9) : Measurable (fun s=>ENNReal.ofReal (termR n j s)) := by
  classical
  have H : (fun s=>ENNReal.ofReal (termR n j s))=(scaledDualInterval n j).indicator (fun _:ℝ=>ENNReal.ofReal (coeffR n j)) := by
    funext s
    unfold termR
    by_cases h:s∈scaledDualInterval n j <;> simp [h]
  rw [H]
  exact measurable_const.indicator measurableSet_Ioo
def pullbackInterval (S:Set ℝ) (n:ℕ) (j:Fin 9) : Set ℝ :=
    dualInterval j ∩ (fun x:ℝ=>((n+1:ℕ):ℝ)*x)⁻¹' S
theorem pullback_measurable {S:Set ℝ} (hS:MeasurableSet S) (n:ℕ) (j:Fin 9) :
    MeasurableSet (pullbackInterval S n j) :=
  measurableSet_Ioo.inter (hS.preimage (measurable_const.mul measurable_id))
theorem pullback_disjoint {S:Set ℝ} (hS:Admissible S) (j:Fin 9) :
    Pairwise (fun m n:ℕ => Disjoint (pullbackInterval S m j) (pullbackInterval S n j)) := by
  intro m n hmn
  apply Set.disjoint_left.mpr
  intro x hm hn
  have hb := (bps_bounds j.castSucc).1
  have h1 : (1:ℝ)≤(bps j.castSucc:ℝ)/720 := by
    apply (le_div_iff₀ (by norm_num : (0:ℝ)<720)).mpr
    exact_mod_cast (show 1*720≤bps j.castSucc by omega)
  have hx : 1<x := h1.trans_lt hm.1.1
  have H := hS x hx (m+1) (n+1) (by omega) (by omega) hm.2 hn.2
  omega
theorem pullback_scaled_volume (S:Set ℝ) (n:ℕ) (j:Fin 9) :
    volume (pullbackInterval S n j)=ENNReal.ofReal (((n+1:ℕ):ℝ)⁻¹)*volume (scaledDualInterval n j∩S) := by
  have hn : 0<((n+1:ℕ):ℝ) := by positivity
  have H : pullbackInterval S n j=(fun x:ℝ=>((n+1:ℕ):ℝ)*x)⁻¹'(scaledDualInterval n j∩S) := by
    ext x
    unfold pullbackInterval scaledDualInterval dualInterval
    simp only [Set.mem_inter_iff,Set.mem_preimage,Set.mem_Ioo]
    constructor
    · rintro ⟨⟨hl,hu⟩,hS⟩
      refine ⟨⟨?_,?_⟩,hS⟩
      · rw [mul_div_assoc]
        exact mul_lt_mul_of_pos_left hl hn
      · rw [mul_div_assoc]
        exact mul_lt_mul_of_pos_left hu hn
    · rintro ⟨⟨hl,hu⟩,hS⟩
      rw [mul_div_assoc] at hl hu
      exact ⟨⟨lt_of_mul_lt_mul_left hl hn.le,lt_of_mul_lt_mul_left hu hn.le⟩,hS⟩
  rw [H,Real.volume_preimage_mul_left hn.ne',abs_of_nonneg (inv_nonneg.mpr hn.le)]
theorem term_lintegral_restrict (S:Set ℝ) (_hS:MeasurableSet S) (n:ℕ) (j:Fin 9) :
    ∫⁻ s in S, ENNReal.ofReal (termR n j s) =
      ENNReal.ofReal ((weights j:ℝ)/3540)*volume (pullbackInterval S n j) := by
  classical
  have H : (fun s=>ENNReal.ofReal (termR n j s))=(scaledDualInterval n j).indicator (fun _:ℝ=>ENNReal.ofReal (coeffR n j)) := by
    funext s
    unfold termR
    by_cases h:s∈scaledDualInterval n j <;> simp [h]
  rw [H,lintegral_indicator_const (show MeasurableSet (scaledDualInterval n j) from measurableSet_Ioo),Measure.restrict_apply (show MeasurableSet (scaledDualInterval n j) from measurableSet_Ioo),pullback_scaled_volume]
  rw [← mul_assoc,← ENNReal.ofReal_mul (by positivity)]
  congr 1
  unfold coeffR
  have hn : ((n+1:ℕ):ℝ)≠0 := by positivity
  field_simp
theorem dual_integral_bound {S:Set ℝ} (hm:MeasurableSet S) (hS:Admissible S) :
    ∫⁻ s in S, profile s ≤ ∑ j:Fin 9, ENNReal.ofReal ((weights j:ℝ)/3540)*volume (dualInterval j) := by
  unfold profile
  rw [lintegral_finset_sum]
  · apply Finset.sum_le_sum
    intro j hj
    rw [lintegral_tsum (fun n => (term_measurable n j).aemeasurable)]
    simp_rw [term_lintegral_restrict S hm]
    rw [ENNReal.tsum_mul_left,← measure_iUnion (pullback_disjoint hS j) (fun n=>pullback_measurable hm n j)]
    apply mul_le_mul_right
    apply measure_mono
    intro x hx
    obtain ⟨n,hn⟩ := mem_iUnion.mp hx
    exact hn.1
  · intro j hj
    exact Measurable.ennreal_tsum (fun n=>term_measurable n j)
theorem exact_dual_constant :
    (∑ j:Fin 9, ENNReal.ofReal ((weights j:ℝ)/3540)*volume (dualInterval j))=ENNReal.ofReal (1141/720:ℝ) := by
  have H (j:Fin 9) : ENNReal.ofReal ((weights j:ℝ)/3540)*volume (dualInterval j)=
      ENNReal.ofReal (((weights j:ℝ)/3540)*((bps j.succ:ℝ)/720-(bps j.castSucc:ℝ)/720)) := by
    rw [dualInterval,Real.volume_Ioo,ENNReal.ofReal_mul (by positivity)]
  simp_rw [H]
  rw [← ENNReal.ofReal_sum_of_nonneg (fun j hj=>by
    apply mul_nonneg (by positivity)
    have H : ∀ j:Fin 9,bps j.castSucc≤bps j.succ := by unfold bps; decide
    have h := H j
    have h' : (bps j.castSucc:ℝ)≤bps j.succ := by exact_mod_cast h
    linarith)]
  norm_num [Fin.sum_univ_succ,weights,bps,Matrix.cons_val,Fin.succ,Fin.castSucc,Fin.castAdd]

theorem ae_avoid_mul_eq (r:ℝ) : ∀ᵐ x ∂(volume:Measure ℝ),720*x≠r := by
  filter_upwards [(volume:Measure ℝ).ae_ne (r/720)] with x hx
  intro H
  exact hx (by linarith)
theorem ae_good : ∀ᵐ s ∂(volume:Measure ℝ), Good s := by
  unfold Good
  simp_rw [ae_all_iff]
  exact fun n j => ae_avoid_mul_eq ((n+1:ℕ)*(bps j:ℝ))
theorem ae_finite_avoid : ∀ᵐ s ∂(volume:Measure ℝ), ∀ i:Fin 344,720*s≠(breakpoints i:ℝ) := by
  rw [ae_all_iff]
  exact fun i=>ae_avoid_mul_eq _
theorem ae_cover (cert:Certified) : ∀ᵐ s ∂(volume:Measure ℝ), 1<s →
    1≤profile s ∧ (s∉Haight.extremizer → ENNReal.ofReal (60/59:ℝ)≤profile s) ∧
    (s∉Haight.extremizer → s∉exchangeHoles → ENNReal.ofReal (60/59:ℝ)<profile s) := by
  filter_upwards [ae_good,ae_finite_avoid] with s hg hf hs
  by_cases h:s<72
  · exact finite_profile_bounds cert hs h hf
  · have H := tail_cover (by linarith) hg
    exact ⟨(by norm_num : (1:ℝ≥0∞)≤ENNReal.ofReal (60/59:ℝ)).trans H.le,fun _=>H.le,fun _ _=>H⟩
theorem profile_measurable : Measurable profile := by
  unfold profile
  exact Finset.measurable_sum _ fun j hj=>Measurable.ennreal_tsum (fun n=>term_measurable n j)
theorem refined_integral_bound (cert:Certified) {S:Set ℝ} (hm:MeasurableSet S) (hS:Admissible S) (hsub:S⊆Ioi 1) :
    volume S + ENNReal.ofReal (1/59:ℝ)*volume (S\Haight.extremizer) ≤ ENNReal.ofReal (1141/720:ℝ) := by
  classical
  let f : ℝ→ℝ≥0∞ := (Haight.extremizerᶜ).indicator (fun _=>ENNReal.ofReal (1/59:ℝ))
  have hf : Measurable f := measurable_const.indicator Haight.extremizer_measurable.compl
  have hbound : ∀ᵐ x ∂((volume:Measure ℝ).restrict S), 1+f x≤profile x := by
    apply (ae_restrict_iff' hm).mpr
    filter_upwards [ae_cover cert] with x hx hxS
    obtain ⟨h1,h2,h3⟩:=hx (hsub hxS)
    by_cases h:x∈Haight.extremizer
    · simpa [f,h] using h1
    · have H : (1:ℝ≥0∞)+ENNReal.ofReal (1/59:ℝ)=ENNReal.ofReal (60/59:ℝ) := by
        rw [← ENNReal.ofReal_one,← ENNReal.ofReal_add (by norm_num : (0:ℝ)≤1) (by norm_num : (0:ℝ)≤1/59)]
        norm_num
      have hf' : f x=ENNReal.ofReal (1/59:ℝ) := by simp [f,h]
      rw [hf',H]
      exact h2 h
  have H := lintegral_mono_ae hbound
  rw [lintegral_add_left measurable_const,lintegral_one,Measure.restrict_apply_univ] at H
  have hI : ∫⁻ x in S, f x = ENNReal.ofReal (1/59:ℝ)*volume (S\Haight.extremizer) := by
    change (∫⁻ x in S, Haight.extremizerᶜ.indicator (fun _:ℝ=>ENNReal.ofReal (1/59:ℝ)) x) = _
    rw [lintegral_indicator_const Haight.extremizer_measurable.compl,Measure.restrict_apply Haight.extremizer_measurable.compl]
    rw [inter_comm]
    rfl
  rw [hI] at H
  exact H.trans ((dual_integral_bound hm hS).trans_eq exact_dual_constant)
theorem sharp_stability_119 (cert:Certified) {S:Set ℝ} (hm:MeasurableSet S) (hS:Admissible S) (hsub:S⊆Ioi 1) :
    (volume (symmDiff S Haight.extremizer)).toReal ≤ 119*((1141/720:ℝ)-(volume S).toReal) := by
  have hfin : volume S≠∞ := ne_of_lt ((Haight.sharp_upper hm hS hsub).trans_lt ENNReal.ofReal_lt_top)
  have hEfin : volume Haight.extremizer≠∞ := by rw [Haight.extremizer_volume]; exact ENNReal.ofReal_ne_top
  have hO : volume (S\Haight.extremizer)≠∞ := ne_of_lt ((measure_mono diff_subset).trans_lt hfin.lt_top)
  have hR : volume (Haight.extremizer\S)≠∞ := ne_of_lt ((measure_mono diff_subset).trans_lt hEfin.lt_top)
  have hI := refined_integral_bound cert hm hS hsub
  have hi := ENNReal.toReal_mono ENNReal.ofReal_ne_top hI
  rw [ENNReal.toReal_add hfin (ENNReal.mul_ne_top ENNReal.ofReal_ne_top hO),ENNReal.toReal_mul] at hi
  rw [ENNReal.toReal_ofReal (by norm_num : (0:ℝ)≤1/59),ENNReal.toReal_ofReal (by norm_num : (0:ℝ)≤1141/720)] at hi
  have hs : volume (S\Haight.extremizer)+volume (S∩Haight.extremizer)=volume S := by
    rw [← measure_union (disjoint_left.mpr (fun x h1 h2=>h1.2 h2.2)) (hm.inter Haight.extremizer_measurable)]
    congr 1; ext x; simp
  have he : volume (Haight.extremizer\S)+volume (S∩Haight.extremizer)=volume Haight.extremizer := by
    rw [← measure_union (disjoint_left.mpr (fun x h1 h2=>h1.2 h2.1)) (hm.inter Haight.extremizer_measurable)]
    congr 1; ext x; by_cases h:x∈S <;> simp [h]
  have hifin : volume (S∩Haight.extremizer)≠∞ := ne_of_lt ((measure_mono inter_subset_left).trans_lt hfin.lt_top)
  have hs' := congrArg ENNReal.toReal hs
  have he' := congrArg ENNReal.toReal he
  rw [ENNReal.toReal_add hO hifin] at hs'
  rw [ENNReal.toReal_add hR hifin,Haight.extremizer_volume,ENNReal.toReal_ofReal (by norm_num : (0:ℝ)≤1141/720)] at he'
  rw [symmDiff_def]
  change (volume ((S\Haight.extremizer) ∪ (Haight.extremizer\S))).toReal ≤ _
  rw [measure_union (disjoint_left.mpr (fun x h1 h2=>h1.2 h2.1)) (Haight.extremizer_measurable.diff hm),ENNReal.toReal_add hO hR]
  linarith
end HaightStability

#print axioms HaightStability.term_measurable
#print axioms HaightStability.pullbackInterval
#print axioms HaightStability.pullback_measurable
#print axioms HaightStability.pullback_disjoint
#print axioms HaightStability.pullback_scaled_volume
#print axioms HaightStability.term_lintegral_restrict
#print axioms HaightStability.dual_integral_bound
#print axioms HaightStability.exact_dual_constant
#print axioms HaightStability.ae_avoid_mul_eq
#print axioms HaightStability.ae_good
#print axioms HaightStability.ae_finite_avoid
#print axioms HaightStability.ae_cover
#print axioms HaightStability.profile_measurable
#print axioms HaightStability.refined_integral_bound
#print axioms HaightStability.sharp_stability_119
