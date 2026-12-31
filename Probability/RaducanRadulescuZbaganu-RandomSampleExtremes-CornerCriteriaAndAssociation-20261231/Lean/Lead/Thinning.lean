import Lead.Tags
namespace Lead
open MeasureTheory Set
open scoped BigOperators ENNReal
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
variable {Ω I J M : Type*} [MeasurableSpace Ω] [Fintype I] [Fintype J] [DecidableEq I]

noncomputable def coin (r : ℝ≥0∞) : Measure Bool := r • Measure.dirac true + (1-r) • Measure.dirac false

theorem coin_probability (r : ℝ≥0∞) (hr : r≤1) : IsProbabilityMeasure (coin r) := by
  constructor
  simp [coin,Measure.add_apply,Measure.smul_apply,smul_eq_mul,add_tsub_cancel_of_le hr]

theorem coin_true (r : ℝ≥0∞) : coin r {true} = r := by
  simp [coin,Measure.add_apply,Measure.smul_apply,smul_eq_mul,Measure.dirac_apply' _ (measurableSet_singleton true)]

theorem ratio_le (c a : ℝ≥0∞) (hc : c ≠ 0) (hca : c≤a) (ha : a ≠ ⊤) : c/a≤1 := by
  have ha0 : a ≠ 0 := by intro h; subst a; exact hc (le_antisymm hca bot_le)
  exact (ENNReal.div_le_iff ha0 ha).mpr (by simpa using hca)

theorem ratio_exact (c a : ℝ≥0∞) (hc : c ≠ 0) (hca : c≤a) (ha : a ≠ ⊤) : a*(c/a)=c := by
  have ha0 : a ≠ 0 := by intro h; subst a; exact hc (le_antisymm hca bot_le)
  exact ENNReal.mul_div_cancel ha0 ha

theorem iid_forget (μ : Measure Ω) [IsProbabilityMeasure μ] [MeasurableSpace M] (ν : Measure M) [IsProbabilityMeasure ν]
    (E : Set (I → Ω)) (hE : MeasurableSet E) :
    iid (μ.prod ν) ((fun x : I → Ω×M => fun i => (x i).1) ⁻¹' E) = iid μ E := by
  let f : (I → Ω×M) → (I → Ω) := fun x i => (x i).1
  have hf : Measurable f := measurable_pi_lambda _ (fun i => measurable_fst.comp (measurable_pi_apply i))
  have hm : Measure.map f (iid (I:=I) (μ.prod ν)) = iid μ := by
    unfold iid f
    have hp : Measure.map (Prod.fst : Ω×M → Ω) (μ.prod ν) = μ := by simp
    letI : IsProbabilityMeasure (Measure.map (Prod.fst : Ω×M → Ω) (μ.prod ν)) := by rw [hp]; infer_instance
    rw [Measure.pi_map_pi (fun _ => measurable_fst.aemeasurable)]
    simp [hp]
  rw [← hm,Measure.map_apply hf hE]

theorem measure_real_lower_from_compl (μ : Measure Ω) [IsProbabilityMeasure μ] (E : Set Ω) (hE : MeasurableSet E)
    (b : ℝ≥0∞) (hb : μ Eᶜ ≤ b) : 1-b ≤ μ E := by
  have h := tsub_le_tsub_left hb (1:ℝ≥0∞)
  have hcomp := measure_compl (μ:=μ) hE.compl (measure_ne_top μ Eᶜ)
  rw [compl_compl,measure_univ] at hcomp
  rw [← hcomp] at h
  exact h

theorem upper_bad_bound (μ : Measure Ω) [IsProbabilityMeasure μ] (z : Ω → J → ℝ) (u : J → ℝ) (t : ℝ≥0∞)
    (ht : ∀ j, μ {x | u j < z x j} ≤ t) : μ (lower z u)ᶜ ≤ (Fintype.card J : ℝ≥0∞)*t := by
  have h : (lower z u)ᶜ = ⋃ j, {x | u j < z x j} := by ext x; simp [lower,not_le,not_forall]
  rw [h]
  calc
    _ ≤ ∑ j : J, μ {x | u j < z x j} := by simpa [tsum_fintype] using measure_iUnion_le (μ:=μ) (fun j => {x | u j < z x j})
    _ ≤ ∑ _j : J,t := Finset.sum_le_sum (fun j _ => ht j)
    _ = _ := by simp [nsmul_eq_mul]

theorem lower_bad_bound (μ : Measure Ω) [IsProbabilityMeasure μ] (z : Ω → J → ℝ) (l : J → ℝ) (t : ℝ≥0∞)
    (ht : ∀ j, μ {x | z x j < l j} ≤ t) : μ (upper z l)ᶜ ≤ (Fintype.card J : ℝ≥0∞)*t := by
  have h : (upper z l)ᶜ = ⋃ j, {x | z x j < l j} := by ext x; simp [upper,not_le,not_forall]
  rw [h]
  calc
    _ ≤ ∑ j : J, μ {x | z x j < l j} := by simpa [tsum_fintype] using measure_iUnion_le (μ:=μ) (fun j => {x | z x j < l j})
    _ ≤ ∑ _j : J,t := Finset.sum_le_sum (fun j _ => ht j)
    _ = _ := by simp [nsmul_eq_mul]

end Lead

#print axioms Lead.coin
#print axioms Lead.coin_probability
#print axioms Lead.coin_true
#print axioms Lead.ratio_le
#print axioms Lead.ratio_exact
#print axioms Lead.iid_forget
#print axioms Lead.measure_real_lower_from_compl
#print axioms Lead.upper_bad_bound
#print axioms Lead.lower_bad_bound
