import Lead.IndependentNec
namespace Lead
open MeasureTheory Set
open scoped BigOperators ENNReal
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
variable {J : Type*} [Fintype J] [DecidableEq J]

noncomputable def reflected (ν : Measure ℝ) : Measure ℝ := Measure.map (fun x : ℝ => -x) ν
instance reflected_prob (ν : Measure ℝ) [IsProbabilityMeasure ν] : IsProbabilityMeasure (reflected ν) := by
  unfold reflected
  exact Measure.isProbabilityMeasure_map (measurable_id.neg.aemeasurable)

def bottomAtomic (ν : Measure ℝ) : Prop := ∃ a : ℝ, ν (Iio a)=0 ∧ 0<ν {a}

theorem reflect_tail (ν : Measure ℝ) (a : ℝ) : reflected ν (Ioi a) = ν (Iio (-a)) := by
  rw [reflected,Measure.map_apply (show Measurable (fun x:ℝ => -x) from measurable_id.neg) measurableSet_Ioi]
  congr 1
  ext x; simp only [mem_preimage,mem_Ioi,mem_Iio]; constructor <;> intro h <;> linarith

theorem reflect_atom (ν : Measure ℝ) (a : ℝ) : reflected ν {a} = ν {-a} := by
  rw [reflected,Measure.map_apply (show Measurable (fun x:ℝ => -x) from measurable_id.neg) (measurableSet_singleton a)]
  congr 1
  ext x; simp [neg_eq_iff_eq_neg]

theorem reflect_top_iff (ν : Measure ℝ) : topAtomic (reflected ν) ↔ bottomAtomic ν := by
  simp only [topAtomic,bottomAtomic,reflect_tail,reflect_atom]
  constructor
  · rintro ⟨a,ha,hb⟩; exact ⟨-a,ha,hb⟩
  · rintro ⟨a,ha,hb⟩; exact ⟨-a,by simpa using ha,by simpa using hb⟩

theorem product_reflect (ν : J→Measure ℝ) [∀ j, IsProbabilityMeasure (ν j)] :
    productLaw (fun j => reflected (ν j)) = (productLaw ν).map (fun x j => -x j) := by
  unfold productLaw reflected
  letI (j : J) : IsProbabilityMeasure (Measure.map (fun x : ℝ => -x) (ν j)) := reflected_prob _
  exact (Measure.pi_map_pi (fun _ => measurable_id.neg.aemeasurable)).symm

theorem iid_reflect (ν : J→Measure ℝ) [∀ j, IsProbabilityMeasure (ν j)] (n : ℕ) :
    iid (I:=Fin n) (productLaw (fun j => reflected (ν j))) = (iid (I:=Fin n) (productLaw ν)).map (fun x k j => -x k j) := by
  have h : Measurable (fun x : J→ℝ => fun j => -x j) := measurable_pi_lambda _ (fun j => (measurable_pi_apply j).neg)
  unfold iid
  simp_rw [product_reflect]
  letI (k : Fin n) : IsProbabilityMeasure (Measure.map (fun x : J→ℝ => fun j => -x j) (productLaw ν)) := Measure.isProbabilityMeasure_map h.aemeasurable
  exact (Measure.pi_map_pi (fun _ => h.aemeasurable)).symm

theorem reflected_leader_anti (ν : J→Measure ℝ) [∀ j, IsProbabilityMeasure (ν j)] (n : ℕ) :
    leaderProb (productLaw (fun j => reflected (ν j))) vector n = antiProb (productLaw ν) vector n := by
  have hf : Measurable (fun x : Fin n → (J→ℝ) => fun k j => -x k j) := by fun_prop
  unfold leaderProb antiProb
  rw [measureReal_def,measureReal_def,iid_reflect,Measure.map_apply hf (measurable_leader vector (fun j => measurable_pi_apply j))]
  have he : (fun x : Fin n → (J→ℝ) => fun k j => -x k j) ⁻¹' leader vector = antileader vector := by
    ext x; simp [leader,antileader,vector]
  rw [he]

theorem independent_antileader_iff (ν : J→Measure ℝ) [∀ j, IsProbabilityMeasure (ν j)] :
    antiProperty (productLaw ν) vector ↔ (∀ i j, ¬bottomAtomic (ν i) → ¬bottomAtomic (ν j) → i=j) := by
  simpa [leaderProperty,antiProperty,reflected_leader_anti,reflect_top_iff] using (independent_leader_iff (fun j => reflected (ν j)))

theorem independent_extremes_iff (ν : J→Measure ℝ) [∀ j, IsProbabilityMeasure (ν j)] :
    bothProperty (productLaw ν) vector ↔
    (∀ i j, ¬topAtomic (ν i) → ¬topAtomic (ν j) → i=j) ∧ (∀ i j, ¬bottomAtomic (ν i) → ¬bottomAtomic (ν j) → i=j) := by
  rw [extremes_iff (productLaw ν) (vector (J:=J)) (fun j => measurable_pi_apply j),independent_leader_iff,independent_antileader_iff]

end Lead

#print axioms Lead.reflected
#print axioms Lead.reflected_prob
#print axioms Lead.bottomAtomic
#print axioms Lead.reflect_tail
#print axioms Lead.reflect_atom
#print axioms Lead.reflect_top_iff
#print axioms Lead.product_reflect
#print axioms Lead.iid_reflect
#print axioms Lead.reflected_leader_anti
#print axioms Lead.independent_antileader_iff
#print axioms Lead.independent_extremes_iff
