import BExt.Finite
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
namespace BExt
noncomputable section
open Classical MeasureTheory Set
variable {I : Type*} [Fintype I]
theorem threshold_true_iff {f : Finset I→Bool} (hf : IsMonotone f)
    {x : I→ℝ} (_hx : Box x) {t : ℝ} (ht : 0<t) (ht' : t≤1) :
    f (threshold x t)=true ↔ t≤extension f x := by
  constructor
  · exact arbitrary_threshold_le_extension ht'
  · intro h
    have hh := (positive_witness (ht.trans_le h)).2
    exact hf _ _ (threshold_antitone x h) hh

theorem threshold_set {f : Finset I→Bool} (hf : IsMonotone f)
    {x : I→ℝ} (hx : Box x) :
    {t : ℝ | t∈Ioc 0 1 ∧ f (threshold x t)=true} = Ioc 0 (extension f x) := by
  ext t
  simp only [mem_setOf_eq,mem_Ioc]
  constructor
  · rintro ⟨⟨ht,ht'⟩,h⟩
    exact ⟨ht,(threshold_true_iff hf hx ht ht').mp h⟩
  · rintro ⟨ht,h⟩
    have ht' := h.trans (extension_bounds f hx).2
    exact ⟨⟨ht,ht'⟩,(threshold_true_iff hf hx ht ht').mpr h⟩
theorem threshold_volume {f : Finset I→Bool} (hf : IsMonotone f)
    {x : I→ℝ} (hx : Box x) :
    volume {t : ℝ | t∈Ioc 0 1 ∧ f (threshold x t)=true} = ENNReal.ofReal (extension f x) := by
  rw [threshold_set hf hx,Real.volume_Ioc,sub_zero]
theorem threshold_integral {f : Finset I→Bool} (hf : IsMonotone f)
    {x : I→ℝ} (hx : Box x) :
    (∫ t in (0:ℝ)..1, (if f (threshold x t) then (1:ℝ) else 0)) = extension f x := by
  have hb := extension_bounds f hx
  calc
    _ = ∫ t in (0:ℝ)..1, (Iic (extension f x)).indicator (fun _=> (1:ℝ)) t := by
      apply intervalIntegral.integral_congr_ae'
      · exact Filter.Eventually.of_forall (fun t ht=>by
          simp [Set.indicator,threshold_true_iff hf hx ht.1 ht.2])
      · exact Filter.Eventually.of_forall (fun t ht=>by exfalso; linarith [ht.1,ht.2])
    _ = ∫ _ in (0:ℝ)..extension f x, (1:ℝ) :=
      intervalIntegral.integral_indicator (show extension f x∈Icc 0 1 from hb)
    _ = _ := by simp [intervalIntegral.integral_const]
end
end BExt

#print axioms BExt.threshold_true_iff
#print axioms BExt.threshold_set
#print axioms BExt.threshold_volume
#print axioms BExt.threshold_integral
