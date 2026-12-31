import Mathlib.MeasureTheory.Constructions.Pi
import Mathlib.MeasureTheory.Measure.Typeclasses.Probability
import Mathlib.Tactic
namespace Lead
open MeasureTheory Set
open scoped BigOperators ENNReal
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
variable {Ω I J : Type*} [MeasurableSpace Ω] [Fintype I] [Fintype J] [DecidableEq I]

noncomputable def iid (μ : Measure Ω) : Measure (I → Ω) := Measure.pi (fun _ : I => μ)

def upper (z : Ω → J → ℝ) (u : J → ℝ) : Set Ω := {x | ∀ j, u j ≤ z x j}
def lower (z : Ω → J → ℝ) (l : J → ℝ) : Set Ω := {x | ∀ j, z x j ≤ l j}
def leader (z : Ω → J → ℝ) : Set (I → Ω) := {x | ∃ i : I, ∀ k : I, ∀ j, z (x k) j ≤ z (x i) j}
def antileader (z : Ω → J → ℝ) : Set (I → Ω) := {x | ∃ i : I, ∀ k : I, ∀ j, z (x i) j ≤ z (x k) j}
def extremes (z : Ω → J → ℝ) : Set (I → Ω) := leader z ∩ antileader z

theorem measurable_upper (z : Ω → J → ℝ) (u : J → ℝ) (hz : ∀ j, Measurable (fun x => z x j)) : MeasurableSet (upper z u) := by
  rw [show upper z u = ⋂ j, {x | u j ≤ z x j} by ext x; simp [upper]]
  exact MeasurableSet.iInter (fun j => measurableSet_le measurable_const (hz j))

theorem measurable_lower (z : Ω → J → ℝ) (l : J → ℝ) (hz : ∀ j, Measurable (fun x => z x j)) : MeasurableSet (lower z l) := by
  rw [show lower z l = ⋂ j, {x | z x j ≤ l j} by ext x; simp [lower]]
  exact MeasurableSet.iInter (fun j => measurableSet_le (hz j) measurable_const)

theorem measurable_leader (z : Ω → J → ℝ) (hz : ∀ j, Measurable (fun x => z x j)) : MeasurableSet (leader (I:=I) z) := by
  rw [show leader (I:=I) z = ⋃ i : I, ⋂ k : I, ⋂ j : J, {x : I → Ω | z (x k) j ≤ z (x i) j} by ext x; simp [leader]]
  exact MeasurableSet.iUnion (fun i => MeasurableSet.iInter (fun k => MeasurableSet.iInter (fun j => measurableSet_le ((hz j).comp (measurable_pi_apply k)) ((hz j).comp (measurable_pi_apply i)))))

theorem all_measure (μ : Measure Ω) [IsProbabilityMeasure μ] (A : Set Ω) :
    iid (I:=I) μ {x | ∀ i, x i ∈ A} = μ A ^ Fintype.card I := by
  rw [show {x : I → Ω | ∀ i, x i ∈ A} = Set.univ.pi (fun _ => A) by ext x; simp]
  unfold iid
  rw [Measure.pi_pi]; simp

theorem single_measure (μ : Measure Ω) [IsProbabilityMeasure μ] (A : Set Ω) (i : I) :
    iid μ {x : I → Ω | x i ∈ A} = μ A := by
  have h : {x : I → Ω | x i ∈ A} = (↑({i} : Finset I) : Set I).pi (fun _ => A) := by ext x; simp
  rw [h]; unfold iid; rw [Measure.pi_pi_finset]; simp

theorem upper_cover (z : Ω → J → ℝ) (u : J → ℝ) :
    leader (I:=I) z ⊆ (⋃ j : J, {x | ∀ i : I, z (x i) j < u j}) ∪ ⋃ i : I, {x | x i ∈ upper z u} := by
  intro x hx
  obtain ⟨i,hi⟩ := hx
  by_cases h : x i ∈ upper z u
  · exact Or.inr (mem_iUnion.mpr ⟨i,h⟩)
  · simp only [upper,mem_setOf_eq,not_forall,not_le] at h
    obtain ⟨j,hj⟩ := h
    exact Or.inl (mem_iUnion.mpr ⟨j,fun k => lt_of_le_of_lt (hi k j) hj⟩)

theorem upper_bound (μ : Measure Ω) [IsProbabilityMeasure μ] (z : Ω → J → ℝ) (u : J → ℝ) (t : ℝ≥0∞)
    (hquant : ∀ j, μ {x | z x j < u j} ≤ 1-t) :
    iid (I:=I) μ (leader z) ≤ (Fintype.card J : ℝ≥0∞)*(1-t)^Fintype.card I + (Fintype.card I : ℝ≥0∞)*μ (upper z u) := by
  calc
    _ ≤ iid μ ((⋃ j : J, {x | ∀ i : I, z (x i) j < u j}) ∪ ⋃ i : I, {x | x i ∈ upper z u}) := measure_mono (upper_cover z u)
    _ ≤ iid μ (⋃ j : J, {x | ∀ i : I, z (x i) j < u j}) + iid μ (⋃ i : I, {x | x i ∈ upper z u}) := measure_union_le _ _
    _ ≤ (∑ j : J, iid μ {x | ∀ i : I, z (x i) j < u j}) + ∑ i : I, iid μ {x | x i ∈ upper z u} := by
      apply add_le_add
      · simpa [tsum_fintype] using (measure_iUnion_le (μ:=iid (I:=I) μ) (fun j : J => {x : I → Ω | ∀ i : I, z (x i) j < u j}))
      · simpa [tsum_fintype] using (measure_iUnion_le (μ:=iid (I:=I) μ) (fun i : I => {x : I → Ω | x i ∈ upper z u}))
    _ ≤ _ := by
      have he (j : J) : iid (I:=I) μ {x | ∀ i : I, z (x i) j < u j} = μ {x | z x j < u j} ^ Fintype.card I := all_measure (I:=I) μ {x | z x j < u j}
      simp only [he,single_measure]
      apply add_le_add
      · calc
          _ ≤ ∑ _j : J, (1-t)^Fintype.card I := Finset.sum_le_sum (fun j _ => pow_le_pow_left' (hquant j) _)
          _ = _ := by simp [nsmul_eq_mul]
      · simp [nsmul_eq_mul]

end Lead

#print axioms Lead.iid
#print axioms Lead.upper
#print axioms Lead.lower
#print axioms Lead.leader
#print axioms Lead.antileader
#print axioms Lead.extremes
#print axioms Lead.measurable_upper
#print axioms Lead.measurable_lower
#print axioms Lead.measurable_leader
#print axioms Lead.all_measure
#print axioms Lead.single_measure
#print axioms Lead.upper_cover
#print axioms Lead.upper_bound
