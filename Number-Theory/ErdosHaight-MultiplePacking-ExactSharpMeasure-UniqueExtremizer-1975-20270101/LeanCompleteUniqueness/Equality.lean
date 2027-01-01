import EqualityCert
import Mathlib.MeasureTheory.Integral.Lebesgue.Markov
noncomputable section
namespace Haight
open Set MeasureTheory ENNReal
theorem equality_cell_subset {k:Fin 208} {s:ℝ} (hl:(cellLo k:ℝ)<72*s) (hu:72*s<(cellHi k:ℝ)) (hc:equalityCell k) :
    s∈equalityInterval := by
  unfold equalityInterval
  simp only [Set.mem_union,Set.mem_Ioo]
  rcases hc with H|H|H|H
  · left; left; left; constructor <;> nlinarith [show (120:ℝ)≤cellLo k by exact_mod_cast H.1,show (cellHi k:ℝ)≤160 by exact_mod_cast H.2]
  · left; left; right; constructor <;> nlinarith [show (180:ℝ)≤cellLo k by exact_mod_cast H.1,show (cellHi k:ℝ)≤216 by exact_mod_cast H.2]
  · left; right; constructor <;> nlinarith [show (324:ℝ)≤cellLo k by exact_mod_cast H.1,show (cellHi k:ℝ)≤360 by exact_mod_cast H.2]
  · right; constructor <;> nlinarith [show (480:ℝ)≤cellLo k by exact_mod_cast H.1,show (cellHi k:ℝ)≤486 by exact_mod_cast H.2]
theorem profile_eq_one_cell {s:ℝ} {k:Fin 208} (hl:(cellLo k:ℝ)<72*s)
    (hu:72*s<(cellHi k:ℝ)) (heq:profile s=1) : equalityCell k := by
  apply (exact_equality_certificate k).mp
  apply le_antisymm _ (finite_cover_certificate k)
  have H := profile_lower_partial s 60
  rw [heq,← ENNReal.ofReal_one] at H
  have H' := (ENNReal.ofReal_le_ofReal_iff (by norm_num : (0:ℝ)≤1)).mp H
  have hnum : (profileNumerator (cellLo k) (cellHi k):ℝ)=
      (60:ℝ)*(Nat.factorial 60:ℝ)*(∑ n∈Finset.range 60, ∑ j:Fin 6,termR n j s) := by
    unfold profileNumerator
    push_cast
    simp only [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro n hn
    apply Finset.sum_congr rfl
    intro j hj
    exact term_cell_numerator k n (Finset.mem_range.mp hn) j hl hu
  have hpos : (0:ℝ)≤60*(Nat.factorial 60:ℝ):=by positivity
  have hn : (profileNumerator (cellLo k) (cellHi k):ℝ)≤60*(Nat.factorial 60:ℝ) := by
    rw [hnum]
    simpa using mul_le_mul_of_nonneg_left H' hpos
  exact_mod_cast hn
theorem ae_equality_locus : ∀ᵐ s ∂(volume:Measure ℝ), 1<s → profile s=1 → s∈equalityInterval := by
  filter_upwards [ae_good,ae_finite_avoid] with s hg hf hs he
  by_cases h:s<60
  · obtain ⟨k,hl,hu⟩:=open_cell_cover hs h hf
    exact equality_cell_subset hl hu (profile_eq_one_cell hl hu he)
  · have H := tail_cover (by linarith) hg
    rw [he] at H
    exact (lt_irrefl _ H).elim
theorem profile_measurable : Measurable profile := by
  unfold profile
  exact Finset.measurable_sum _ (fun j hj=>Measurable.ennreal_tsum fun n=>term_measurable n j)
theorem ae_support_of_eq {S:Set ℝ} (hm:MeasurableSet S) (hS:Admissible S) (hsub:S⊆Ioi 1)
    (he:volume S=ENNReal.ofReal (1141/720:ℝ)) :
    ∀ᵐ x ∂(volume:Measure ℝ), x∈S → x∈equalityInterval := by
  have hbound := (ae_restrict_iff' hm).mpr (ae_cover.mono fun x hx hxS=>hx (hsub hxS))
  have hc : (∫⁻ _ in S,(1:ℝ≥0∞))=ENNReal.ofReal (1141/720:ℝ) := by
    rw [lintegral_one,Measure.restrict_apply_univ,he]
  have hle : ∫⁻ s in S, profile s ≤ ∫⁻ _ in S,(1:ℝ≥0∞) := by
    rw [hc]
    exact (dual_integral_bound hm hS).trans_eq exact_dual_constant
  have H := ae_eq_of_ae_le_of_lintegral_le hbound (by rw [hc];exact ENNReal.ofReal_ne_top) profile_measurable.aemeasurable hle
  have H' := (ae_restrict_iff' hm).mp H
  filter_upwards [H',ae_equality_locus] with x hx hx'
  intro h
  exact hx' (hsub h) (hx h).symm
end Haight

#print axioms Haight.equality_cell_subset
#print axioms Haight.profile_eq_one_cell
#print axioms Haight.ae_equality_locus
#print axioms Haight.profile_measurable
#print axioms Haight.ae_support_of_eq
