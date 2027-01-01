import StabilityEquality
import StabilityCert
noncomputable section
namespace HaightStability
open Set MeasureTheory ENNReal
open Haight (Admissible extremizer)
theorem complete_stability (S:Set ℝ) (hm:MeasurableSet S) (hS:Admissible S) (hsub:S⊆Ioi 1) :
    (volume (symmDiff S extremizer)).toReal ≤ 119*(1141/720-(volume S).toReal) ∧
    ((volume (symmDiff S extremizer)).toReal = 119*(1141/720-(volume S).toReal) ↔
      ∃ T:Set ℝ, MeasurableSet T ∧ T⊆swapInterval ∧ S=ᵐ[(volume:Measure ℝ)] exchange T) := by
  refine ⟨sharp_stability_119 certified hm hS hsub,?_⟩
  constructor
  · intro he
    exact ⟨swapInterval\S,measurableSet_Ioo.diff hm,diff_subset,equality_exchange certified hm hS hsub he⟩
  · rintro ⟨T,hmT,hT,hAE⟩
    have he := (exchange_sharp hT hmT).2
    have hv : volume S=volume (exchange T) := measure_congr hAE
    have hd : volume (symmDiff S extremizer)=volume (symmDiff (exchange T) extremizer) := by
      apply measure_congr
      filter_upwards [hAE] with x hx
      apply propext
      rw [symmDiff_def,symmDiff_def]
      change (x∈S ∧ x∉extremizer ∨ x∈extremizer ∧ x∉S) ↔
        (x∈exchange T ∧ x∉extremizer ∨ x∈extremizer ∧ x∉exchange T)
      rw [show x∈S ↔ x∈exchange T from Iff.of_eq hx]
    rw [hv,hd]
    exact he
theorem swapInterval_volume : volume swapInterval=ENNReal.ofReal (1/12:ℝ) := by
  rw [swapInterval,Real.volume_Ioo]
  norm_num
theorem equality_deficit_range (δ:ℝ) :
    (∃ S:Set ℝ, MeasurableSet S ∧ Admissible S ∧ S⊆Ioi 1 ∧
       1141/720-(volume S).toReal=δ ∧ (volume (symmDiff S extremizer)).toReal=119*δ) ↔
       0≤δ ∧ δ≤1/720 := by
  constructor
  · rintro ⟨S,hm,hS,hsub,hδ,he⟩
    obtain ⟨T,hmT,hT,hAE⟩:=(complete_stability S hm hS hsub).2.mp (by rwa [hδ])
    have hv:=measure_congr hAE
    have H := (exchange_sharp hT hmT).1
    rw [hv,H] at hδ
    have hbound:=ENNReal.toReal_mono ENNReal.ofReal_ne_top
      ((measure_mono hT).trans_eq swapInterval_volume)
    rw [ENNReal.toReal_ofReal (by norm_num : (0:ℝ)≤1/12)] at hbound
    constructor <;> linarith [ENNReal.toReal_nonneg (a:=volume T)]
  · rintro ⟨hδ,hδ'⟩
    let T : Set ℝ := Ioo (20/3) (20/3+60*δ)
    have hmT : MeasurableSet T := measurableSet_Ioo
    have hT : T⊆swapInterval := by
      intro x hx
      exact ⟨hx.1,by linarith [hx.2]⟩
    have hvol : volume T=ENNReal.ofReal (60*δ) := by
      change volume (Ioo (20/3:ℝ) (20/3+60*δ)) = _
      rw [Real.volume_Ioo]
      congr 1
      ring
    have ht' : (volume T).toReal=60*δ := by rw [hvol,ENNReal.toReal_ofReal (by positivity)]
    have H:=exchange_sharp hT hmT
    rw [ht'] at H
    have hdf:1141/720-(volume (exchange T)).toReal=δ := by linarith [H.1]
    exact ⟨exchange T,exchange_measurable hmT,exchange_admissible hT,exchange_subset hT,hdf,by linarith [H.2]⟩
theorem optimal_constant (C:ℝ) :
    (∀ S:Set ℝ,MeasurableSet S→Admissible S→S⊆Ioi 1 →
      (volume (symmDiff S extremizer)).toReal≤C*(1141/720-(volume S).toReal)) ↔ 119≤C := by
  constructor
  · intro H
    obtain ⟨S,hm,hS,hsub,hδ,he⟩:=(equality_deficit_range (1/720)).mpr (by norm_num)
    have hh:=H S hm hS hsub
    rw [hδ,he] at hh
    linarith
  · intro h S hm hS hsub
    have hdef : 0≤1141/720-(volume S).toReal := by
      have H:=ENNReal.toReal_mono ENNReal.ofReal_ne_top (Haight.sharp_upper hm hS hsub)
      rw [ENNReal.toReal_ofReal (by norm_num : (0:ℝ)≤1141/720)] at H
      linarith
    exact (complete_stability S hm hS hsub).1.trans (mul_le_mul_of_nonneg_right h hdef)
end HaightStability

#print axioms HaightStability.complete_stability
#print axioms HaightStability.swapInterval_volume
#print axioms HaightStability.equality_deficit_range
#print axioms HaightStability.optimal_constant
