import Assoc.PoissonFinite
import Mathlib.MeasureTheory.Constructions.Pi
import Mathlib.MeasureTheory.Measure.Typeclasses.Probability
namespace Assoc
open MeasureTheory Set
open scoped BigOperators ENNReal
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
variable {J : Type*} [Fintype J]

def occupied (k : ℕ) : Bool := if k=0 then false else true

noncomputable def occupiedLaw (ν : Measure ℕ) : Measure Bool := Measure.map occupied ν
instance occupiedLaw_prob (ν : Measure ℕ) [IsProbabilityMeasure ν] : IsProbabilityMeasure (occupiedLaw ν) :=
  Measure.isProbabilityMeasure_map (measurable_of_countable occupied).aemeasurable

theorem occupied_false (ν : Measure ℕ) : occupiedLaw ν {false}=ν {0} := by
  rw [occupiedLaw,Measure.map_apply (measurable_of_countable occupied) (measurableSet_singleton false)]
  congr 1; ext k; by_cases h : k=0 <;> simp [occupied,h]

theorem occupied_coin (ν : Measure ℕ) [IsProbabilityMeasure ν] (p : ℝ) (hp : ν.real {0}=1-p) (b : Bool) :
    (occupiedLaw ν).real {b} = coinWeight p b := by
  have hf : (occupiedLaw ν).real {false}=1-p := (congrArg ENNReal.toReal (occupied_false ν)).trans hp
  cases b
  · simpa [coinWeight] using hf
  · have he : ({true} : Set Bool) = ({false} : Set Bool)ᶜ := by ext x; cases x <;> simp
    rw [he,measureReal_compl (measurableSet_singleton false),probReal_univ]
    rw [hf]; simp [coinWeight]

noncomputable def countProduct (ν : Fin n→Measure ℕ) : Measure (Fin n→ℕ) := Measure.pi ν

noncomputable def occProduct (ν : Fin n→Measure ℕ) : Measure (Fin n→Bool) := Measure.pi (fun i => occupiedLaw (ν i))

theorem product_occupancy (ν : Fin n→Measure ℕ) [∀ i, IsProbabilityMeasure (ν i)] :
    Measure.map (fun x : Fin n→ℕ => fun i => occupied (x i)) (countProduct ν) = occProduct ν := by
  unfold countProduct occProduct occupiedLaw
  exact Measure.pi_map_pi (fun _ => (measurable_of_countable occupied).aemeasurable)

theorem occupancy_point (ν : Fin n→Measure ℕ) [∀ i, IsProbabilityMeasure (ν i)] (p : Fin n→ℝ)
    (hp : ∀ i, (ν i).real {0}=1-p i) (x : Fin n→Bool) : (occProduct ν).real {x} = weight p x := by
  have he : ({x} : Set (Fin n→Bool)) = Set.univ.pi (fun i => {x i}) := by
    ext y
    simp only [mem_singleton_iff,mem_univ_pi]
    exact ⟨fun h => h ▸ fun _ => rfl,fun h => funext h⟩
  rw [he,measureReal_def,occProduct,Measure.pi_pi,ENNReal.toReal_prod]
  exact Finset.prod_congr rfl (fun i _ => occupied_coin (ν i) (p i) (hp i) (x i))

theorem occupancy_event (ν : Fin n→Measure ℕ) [∀ i, IsProbabilityMeasure (ν i)] (p : Fin n→ℝ)
    (hp : ∀ i, (ν i).real {0}=1-p i) (P : (Fin n→Bool)→Prop) :
    (countProduct ν).real {x | P (fun i => occupied (x i))} = expect p (fun x => indicator (P x)) := by
  classical
  let E : Set (Fin n→Bool) := {x | P x}
  have hm : Measurable (fun x : Fin n→ℕ => fun i => occupied (x i)) := measurable_pi_lambda _ (fun i => (measurable_of_countable occupied).comp (measurable_pi_apply i))
  have hE : MeasurableSet E := MeasurableSet.of_discrete
  have H := congrArg (fun μ : Measure (Fin n→Bool) => μ.real E) (product_occupancy ν)
  simp only [measureReal_def,Measure.map_apply hm hE] at H
  change (countProduct ν).real {x | P (fun i => occupied (x i))} = (occProduct ν).real E at H
  rw [H]
  let S := (Finset.univ : Finset (Fin n→Bool)).filter P
  have he : E = ⋃ x ∈ S, ({x} : Set (Fin n→Bool)) := by ext x; simp [E,S]
  have hd : (↑S : Set (Fin n→Bool)).PairwiseDisjoint (fun x => ({x} : Set (Fin n→Bool))) := by
    intro x hx y hy hxy
    exact Set.disjoint_left.mpr (fun a ha hb => hxy ((mem_singleton_iff.mp ha).symm.trans (mem_singleton_iff.mp hb)))
  letI : IsProbabilityMeasure (occProduct ν) := by unfold occProduct; infer_instance
  rw [he,measureReal_biUnion_finset hd (fun x _ => measurableSet_singleton x) (fun x _ => measure_ne_top _ _)]
  simp_rw [occupancy_point ν p hp]
  unfold expect
  rw [show S = Finset.univ.filter P by rfl,Finset.sum_filter]
  apply Finset.sum_congr rfl
  intro x _
  by_cases hx : P x <;> simp [indicator,hx]

theorem independent_count_association [Nonempty J] (z : Fin n→J→ℝ) (l u : J→ℝ) (h : ∀ j,l j<u j)
    (ν : Fin n→Measure ℕ) [∀ i, IsProbabilityMeasure (ν i)] (rate : Fin n→ℝ) (hrate : ∀ i,0≤rate i)
    (hzero : ∀ i, (ν i).real {0}=Real.exp (-rate i)) (κ : ℝ)
    (hU : ∀ j, κ≤∑ i∈upSites z u j, rate i) (hL : ∀ j, κ≤∑ i∈lowSites z l j, rate i) :
    (countProduct ν).real {x | trueLeader z (fun i => occupied (x i))}*
    (countProduct ν).real {x | trueAnti z (fun i => occupied (x i))} - 2*(Fintype.card J : ℝ)*Real.exp (-κ) ≤
    (countProduct ν).real {x | trueLeader z (fun i => occupied (x i)) ∧ trueAnti z (fun i => occupied (x i))} := by
  have hp : ∀ i, (ν i).real {0}=1-poissonOccupancy rate i := by intro i; rw [hzero,poissonOccupancy]; ring
  rw [occupancy_event ν (poissonOccupancy rate) hp (trueLeader z),occupancy_event ν (poissonOccupancy rate) hp (trueAnti z),
      occupancy_event ν (poissonOccupancy rate) hp (fun x => trueLeader z x ∧ trueAnti z x)]
  exact poisson_finite_uniform_error z l u h rate hrate κ hU hL

end Assoc

#print axioms Assoc.occupied
#print axioms Assoc.occupiedLaw
#print axioms Assoc.occupiedLaw_prob
#print axioms Assoc.occupied_false
#print axioms Assoc.occupied_coin
#print axioms Assoc.countProduct
#print axioms Assoc.occProduct
#print axioms Assoc.product_occupancy
#print axioms Assoc.occupancy_point
#print axioms Assoc.occupancy_event
#print axioms Assoc.independent_count_association
