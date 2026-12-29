import ClockMeasure
import Mathlib.MeasureTheory.Constructions.Pi
namespace Conformal
open MeasureTheory Finset Set
open scoped BigOperators
variable {I A:Type*} [Fintype I] [DecidableEq I] [MeasurableSpace A]

theorem product_pair_preserving (ν:Measure A) [IsProbabilityMeasure ν]
    (i j:I) (hij:i≠j):
    MeasurePreserving (fun x:I→A=>(x i,x j)) (Measure.pi (fun _:I=>ν)) (ν.prod ν):=by
  classical
  have hm:Measurable (fun x:I→A=>(x i,x j)):=(measurable_pi_apply i).prodMk (measurable_pi_apply j)
  refine ⟨hm,?_⟩
  apply Measure.ext_prod
  intro s t hs ht
  rw [Measure.map_apply hm (hs.prod ht),Measure.prod_prod]
  let U (k:I):Set A:=if k=i then s else if k=j then t else Set.univ
  have he:(fun x:I→A=>(x i,x j)) ⁻¹' (s ×ˢ t)=Set.univ.pi U:=by
    ext x
    constructor
    · intro h
      rw [Set.mem_preimage,Set.mem_prod] at h
      intro k hk
      by_cases hi:k=i
      · subst k; simp [U,h.1]
      · by_cases hj:k=j
        · subst k; simp [U,Ne.symm hij,h.2]
        · simp [U,hi,hj]
    · intro h
      have h1:=h i (Set.mem_univ _)
      have h2:=h j (Set.mem_univ _)
      simpa [U,hij,Ne.symm hij] using And.intro h1 h2
  rw [he,Measure.pi_pi]
  have hprod:(∏ k:I,ν (U k))=∏ k:I,(if k=i then ν s else 1)*(if k=j then ν t else 1):=by
    apply prod_congr rfl
    intro k hk
    by_cases hi:k=i
    · subst k; simp [U,hij]
    · by_cases hj:k=j
      · subst k; simp [U,Ne.symm hij]
      · simp [U,hi,hj]
  rw [hprod,Finset.prod_mul_distrib]
  simp

theorem product_law_low_upper (ν:Measure A) [IsProbabilityMeasure ν] (P:A→LossPath)
    (hstart:∀ a,(P a).loss 0=1) (p d:ℝ) (hp:0≤p) (hp1:p≤1) (hd:0<d) (hd1:d<1)
    (hN:3≤Fintype.card I)
    (hker:Integrable (fun q:A×A=>pairDelta (P q.1) (P q.2) d) (ν.prod ν))
    (hD:∀ s:Finset I,Integrable (fun x:I→A=>deficit (P∘x) s d) (Measure.pi (fun _ : I=>ν)))
    (hcond:binWeight (Fintype.card I) p 2≥(1-d)/d*
      (∑ K∈Finset.Icc 3 (Fintype.card I),binWeight (Fintype.card I) p K*(K.choose 2:ℝ)/(K-2:ℝ))):
    generalTotal (Measure.pi (fun _ : I=>ν)) (fun x:I→A=>x) P p d≤
      lowValue (Fintype.card I) (binWeight (Fintype.card I) p) d:=
  general_iid_low_upper (Measure.pi (fun _ : I=>ν)) ν (fun x:I→A=>x) P hstart
    (fun i j hij=>product_pair_preserving ν i j hij) p d hp hp1 hd hd1 hN hker hD hcond

end Conformal
#print axioms Conformal.product_pair_preserving
#print axioms Conformal.product_law_low_upper
