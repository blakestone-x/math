import Primal
import TailProfile
import FiniteBridge
import Mathlib.MeasureTheory.Measure.Typeclasses.NoAtoms
noncomputable section
namespace Haight
open Set MeasureTheory ENNReal
open scoped BigOperators
theorem ae_avoid_mul_eq (r:ℝ) : ∀ᵐ x ∂(volume:Measure ℝ),72*x≠r := by
  filter_upwards [(volume:Measure ℝ).ae_ne (r/72)] with x hx
  intro H
  exact hx (by linarith)
theorem ae_good : ∀ᵐ s ∂(volume:Measure ℝ), Good s := by
  unfold Good
  simp_rw [ae_all_iff]
  exact fun n j => ae_avoid_mul_eq ((n+1:ℕ)*(bps j:ℝ))
theorem ae_finite_avoid : ∀ᵐ s ∂(volume:Measure ℝ), ∀ i:Fin 209,72*s≠(breakpoints i:ℝ) := by
  rw [ae_all_iff]
  exact fun i=>ae_avoid_mul_eq _
theorem ae_cover : ∀ᵐ s ∂(volume:Measure ℝ), 1<s → 1≤profile s := by
  filter_upwards [ae_good,ae_finite_avoid] with s hg hf hs
  by_cases h:s<60
  · exact finite_cover hs h hf
  · exact (tail_cover (by linarith) hg).le
theorem term_measurable (n:ℕ) (j:Fin 6) : Measurable (fun s=>ENNReal.ofReal (termR n j s)) := by
  classical
  have H : (fun s=>ENNReal.ofReal (termR n j s))=(scaledDualInterval n j).indicator (fun _:ℝ=>ENNReal.ofReal (coeffR n j)) := by
    funext s
    unfold termR
    by_cases h:s∈scaledDualInterval n j <;> simp [h]
  rw [H]
  exact measurable_const.indicator measurableSet_Ioo
def pullbackInterval (S:Set ℝ) (n:ℕ) (j:Fin 6) : Set ℝ :=
    dualInterval j ∩ (fun x:ℝ=>((n+1:ℕ):ℝ)*x)⁻¹' S
theorem pullback_measurable {S:Set ℝ} (hS:MeasurableSet S) (n:ℕ) (j:Fin 6) :
    MeasurableSet (pullbackInterval S n j) :=
  measurableSet_Ioo.inter (hS.preimage (measurable_const.mul measurable_id))
theorem pullback_disjoint {S:Set ℝ} (hS:Admissible S) (j:Fin 6) :
    Pairwise (fun m n:ℕ => Disjoint (pullbackInterval S m j) (pullbackInterval S n j)) := by
  intro m n hmn
  apply Set.disjoint_left.mpr
  intro x hm hn
  have hb := (bps_bounds j.castSucc).1
  have h1 : (1:ℝ)≤(bps j.castSucc:ℝ)/72 := by
    apply (le_div_iff₀ (by norm_num : (0:ℝ)<72)).mpr
    exact_mod_cast (show 1*72≤bps j.castSucc by omega)
  have hx : 1<x := h1.trans_lt hm.1.1
  have H := hS x hx (m+1) (n+1) (by omega) (by omega) hm.2 hn.2
  omega
theorem pullback_scaled_volume (S:Set ℝ) (n:ℕ) (j:Fin 6) :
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
theorem term_lintegral_restrict (S:Set ℝ) (_hS:MeasurableSet S) (n:ℕ) (j:Fin 6) :
    ∫⁻ s in S, ENNReal.ofReal (termR n j s) =
      ENNReal.ofReal ((weights j:ℝ)/60)*volume (pullbackInterval S n j) := by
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
    ∫⁻ s in S, profile s ≤ ∑ j:Fin 6, ENNReal.ofReal ((weights j:ℝ)/60)*volume (dualInterval j) := by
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
    (∑ j:Fin 6, ENNReal.ofReal ((weights j:ℝ)/60)*volume (dualInterval j))=ENNReal.ofReal (1141/720:ℝ) := by
  have H (j:Fin 6) : ENNReal.ofReal ((weights j:ℝ)/60)*volume (dualInterval j)=
      ENNReal.ofReal (((weights j:ℝ)/60)*((bps j.succ:ℝ)/72-(bps j.castSucc:ℝ)/72)) := by
    rw [dualInterval,Real.volume_Ioo,ENNReal.ofReal_mul (by positivity)]
  simp_rw [H]
  rw [← ENNReal.ofReal_sum_of_nonneg (fun j hj=>by
    apply mul_nonneg (by positivity)
    have H : ∀ j:Fin 6,bps j.castSucc≤bps j.succ := by unfold bps; decide
    have h := H j
    have h' : (bps j.castSucc:ℝ)≤bps j.succ := by exact_mod_cast h
    linarith)]
  rw [Fin.sum_univ_succ,Fin.sum_univ_succ,Fin.sum_univ_succ,Fin.sum_univ_succ,Fin.sum_univ_succ,Fin.sum_univ_succ,Fin.sum_univ_zero]
  change ENNReal.ofReal ((120:ℝ)/60*(80/72-72/72)+
      (126/60*(81/72-80/72)+(140/60*(90/72-81/72)+
      (120/60*(108/72-90/72)+(75/60*(120/72-108/72)+(60/60*(144/72-120/72)+0))))))=_
  norm_num
theorem sharp_upper {S:Set ℝ} (hm:MeasurableSet S) (hS:Admissible S) (hsub:S⊆Ioi 1) :
    volume S≤ENNReal.ofReal (1141/720:ℝ) := by
  have hbound := (ae_restrict_iff' hm).mpr (ae_cover.mono fun x hx hxS=>hx (hsub hxS))
  calc
    volume S = ∫⁻ _ in S, (1:ℝ≥0∞) := by rw [lintegral_one,Measure.restrict_apply_univ]
    _ ≤ ∫⁻ s in S, profile s := lintegral_mono_ae hbound
    _ ≤ _ := (dual_integral_bound hm hS).trans_eq exact_dual_constant
theorem sharp_measure :
    (∀ S:Set ℝ, MeasurableSet S → Admissible S → S⊆Ioi 1 → volume S≤ENNReal.ofReal (1141/720:ℝ)) ∧
    MeasurableSet extremizer ∧ Admissible extremizer ∧ extremizer⊆Ioi 1 ∧ volume extremizer=ENNReal.ofReal (1141/720:ℝ) := by
  exact ⟨fun _ hm hS hsub=>sharp_upper hm hS hsub,extremizer_measurable,extremizer_admissible,
    fun x hx=>(extremizer_subset hx).1,extremizer_volume⟩
end Haight

#print axioms Haight.ae_avoid_mul_eq
#print axioms Haight.ae_good
#print axioms Haight.ae_finite_avoid
#print axioms Haight.ae_cover
#print axioms Haight.term_measurable
#print axioms Haight.pullbackInterval
#print axioms Haight.pullback_measurable
#print axioms Haight.pullback_disjoint
#print axioms Haight.pullback_scaled_volume
#print axioms Haight.term_lintegral_restrict
#print axioms Haight.dual_integral_bound
#print axioms Haight.exact_dual_constant
#print axioms Haight.sharp_upper
#print axioms Haight.sharp_measure
