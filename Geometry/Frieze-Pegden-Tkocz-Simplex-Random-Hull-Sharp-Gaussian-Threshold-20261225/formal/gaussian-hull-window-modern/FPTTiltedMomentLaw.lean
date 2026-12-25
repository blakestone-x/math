module

public import FPTExpMoments
public import FPTIndependentMoments
public import Mathlib.Analysis.SpecialFunctions.Pow.Real
public import Mathlib.Data.Real.Sqrt

@[expose] public section

open MeasureTheory ProbabilityTheory
open Finset
open scoped BigOperators

namespace FPT

/-- Exact moment transport and independence for arbitrary independently
distributed positive-rate exponential variables. This matches the centered
tilted linear form used in the simplex depth lower bound. -/
theorem tilted_exponential_sum_moments {Ω : Type*} [MeasurableSpace Ω]
    (μ : Measure Ω) [IsProbabilityMeasure μ] {m : ℕ}
    (E : Fin m → Ω → ℝ) (r : Fin m → ℝ)
    (hr : ∀ i, 0 < r i) (hE : ∀ i, Measurable (E i))
    (hIndep : iIndepFun E μ)
    (hLaw : ∀ i, Measure.map (E i) μ = expMeasure (r i))
    (hcenter : ∑ i, ((r i)⁻¹-1) = 0) :
    let Z : Ω → ℝ := fun z => ∑ i, (1-r i)*E i z
    let V : ℝ := ∑ i, ((r i)⁻¹-1)^2
    Measurable Z ∧ (∀ k ≤ 4, Integrable (fun z => Z z^k) μ) ∧
      (∫ z, Z z ∂μ)=0 ∧ (∫ z, Z z^2 ∂μ)=V ∧
      (∫ z, Z z^4 ∂μ) ≤ 9*V^2 := by
  dsimp only
  let c : Fin m → ℝ := fun i => (r i)⁻¹-1
  let g : Fin m → ℝ → ℝ := fun i x => c i*(r i*x-1)
  let X : Fin m → Ω → ℝ := fun i z => g i (E i z)
  have hg (i : Fin m) : Measurable (g i) := by unfold g; fun_prop
  have hX (i : Fin m) : Measurable (X i) := (hg i).comp (hE i)
  have hIX : iIndepFun X μ := hIndep.comp g hg
  have hInt (i : Fin m) (k : ℕ) : Integrable (fun z => X i z^k) μ := by
    have h := (centered_exp_pow_integrable (r i) (hr i) k).const_mul ((c i)^k)
    have hi : Integrable (fun x => (g i x)^k) (expMeasure (r i)) := by
      unfold g
      simpa only [mul_pow] using h
    rw [← hLaw i] at hi
    exact (integrable_map_measure ((hg i).pow_const k).aemeasurable.aestronglyMeasurable
      (hE i).aemeasurable).mp hi
  have hMom (i : Fin m) (k : ℕ) :
      rawMoment μ (X i) k = (c i)^k * ∫ x, (r i*x-1)^k ∂expMeasure (r i) := by
    unfold rawMoment
    have hm := integral_map (μ := μ) (hE i).aemeasurable
      ((hg i).pow_const k).aemeasurable.aestronglyMeasurable
    change (∫ x, (g i x)^k ∂Measure.map (E i) μ) = ∫ z, X i z^k ∂μ at hm
    rw [hLaw i] at hm
    rw [← hm]
    unfold g
    simp only [mul_pow, integral_const_mul]
  have hM1 (i : Fin m) : rawMoment μ (X i) 1 = 0 := by
    rw [hMom]
    simp only [pow_one, (centered_exp_moments (r i) (hr i)).1, mul_zero]
  have hM2 (i : Fin m) : rawMoment μ (X i) 2 = (c i)^2 := by
    rw [hMom, (centered_exp_moments (r i) (hr i)).2.1, mul_one]
  have hM4 (i : Fin m) : rawMoment μ (X i) 4 = 9*(c i)^4 := by
    rw [hMom, (centered_exp_moments (r i) (hr i)).2.2]
    ring
  have hK (i : Fin m) : rawMoment μ (X i) 4 ≤ 9*(rawMoment μ (X i) 2)^2 := by
    rw [hM2, hM4]
    ring_nf
    exact le_rfl
  have hsum := independent_sum_centered_kurtosis μ X hX hIX 9 (by norm_num)
    (fun i k _ => hInt i k) hM1 hK Finset.univ
  have heq (z : Ω) : (∑ i, X i z) = ∑ i, (1-r i)*E i z := by
    calc
      (∑ i, X i z) = ∑ i, ((1-r i)*E i z-c i) := by
        apply Finset.sum_congr rfl
        intro i hi
        unfold X g c
        field_simp [ne_of_gt (hr i)]
      _ = _ := by
        rw [Finset.sum_sub_distrib, show (∑ i, c i)=0 from hcenter, sub_zero]
  have heqf : (fun z => ∑ i, X i z) = fun z => ∑ i, (1-r i)*E i z :=
    funext heq
  have hMeasZ : Measurable (fun z => ∑ i, (1-r i)*E i z) := by
    rw [← heqf]
    exact Finset.measurable_sum Finset.univ (fun i _ => hX i)
  rw [heqf] at hsum
  have hv : (∑ i, rawMoment μ (X i) 2) = ∑ i, ((r i)⁻¹ - 1)^2 := by
    apply Finset.sum_congr rfl
    intro i hi
    exact hM2 i
  obtain ⟨hint,hm,hv',hk⟩ := hsum
  rw [hv] at hv'
  rw [hv'] at hk
  unfold rawMoment at hm hv' hk
  simp only [pow_one] at hm
  simp_rw [heq] at hint
  exact ⟨hMeasZ, hint, hm, hv', hk⟩

#print axioms FPT.tilted_exponential_sum_moments
end FPT
