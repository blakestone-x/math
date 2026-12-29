import GeneralMeasure
import Mathlib.MeasureTheory.Measure.Prod
namespace Conformal
open MeasureTheory Finset Set
open scoped BigOperators
variable {I Ω A:Type*} [DecidableEq I] [MeasurableSpace Ω] [MeasurableSpace A]

theorem general_iid_subset_deficit (μ:Measure Ω) [IsProbabilityMeasure μ]
    (ν:Measure A) (Z:Ω→I→A) (P:A→LossPath) (s:Finset I) (d:ℝ)
    (hd:0<d) (hd1:d<1) (hK:3≤s.card)
    (hpair:∀ i j:I,i≠j→MeasurePreserving (fun ω=>(Z ω i,Z ω j)) μ (ν.prod ν))
    (hker:Integrable (fun q:A×A=>pairDelta (P q.1) (P q.2) d) (ν.prod ν))
    (hD:Integrable (fun ω=>deficit (P∘Z ω) s d) μ):
    (∫ ω,deficit (P∘Z ω) s d ∂μ)/(1-d)+
      ((s.card.choose 2:ℕ):ℝ)*(∫ q:A×A,pairDelta (P q.1) (P q.2) d ∂(ν.prod ν))/(((s.card:ℝ)-2)*d)≥1:=by
  apply general_expected_subset_deficit μ (fun ω=>P∘Z ω) s d _ hd hd1 hK hD
  · intro T hT
    obtain ⟨i,j,hij,he⟩:=Finset.card_eq_two.mp (mem_powersetCard.mp hT).2
    subst T
    have hh:=hpair i j hij
    have hi:=hh.integrable_comp_of_integrable hker
    have hf:(fun ω=>deficit (P∘Z ω) {i,j} d)=(fun q:A×A=>pairDelta (P q.1) (P q.2) d)∘(fun ω=>(Z ω i,Z ω j)):=by
      funext ω
      rw [pair_deficit_eq _ i j hij]
      rfl
    rw [hf]
    exact hi
  · intro T hT
    obtain ⟨i,j,hij,he⟩:=Finset.card_eq_two.mp (mem_powersetCard.mp hT).2
    subst T
    have hh:=hpair i j hij
    have hf:(fun ω=>deficit (P∘Z ω) {i,j} d)=(fun q:A×A=>pairDelta (P q.1) (P q.2) d)∘(fun ω=>(Z ω i,Z ω j)):=by
      funext ω
      rw [pair_deficit_eq _ i j hij]
      rfl
    have hm:AEStronglyMeasurable (fun q:A×A=>pairDelta (P q.1) (P q.2) d)
      (Measure.map (fun ω=>(Z ω i,Z ω j)) μ):=by rw [hh.map_eq]; exact hker.aestronglyMeasurable
    have he:=integral_map hh.measurable.aemeasurable hm
    rw [hh.map_eq] at he
    rw [hf]
    exact he.symm

end Conformal

#print axioms Conformal.general_iid_subset_deficit
