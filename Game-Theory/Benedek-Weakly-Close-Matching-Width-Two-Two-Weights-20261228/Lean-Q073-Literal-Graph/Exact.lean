import Preprocess
import Dummy

namespace Kidney
open Finset
open scoped BigOperators
variable {X J : Type*} [Fintype X] [Fintype J]

theorem source_exact_width_two (F : RawFormula X J) :
    (∃ a, F.sat a) ↔
      ∃ M : ExtendedMatching (transform F),
        M.maximal (transform F) ∧ M.fair (transform F) :=
  (preprocessing_iff F).trans (exact_width_two_reduction (transform F))

theorem target_sum (F : Formula X J) :
    ∑ c : Country F, target c = maxWelfare F + dummyMax F := by
  classical
  rw [Fintype.sum_sum_type]
  have h1 : ∑ p : J × Fin 3, target (F:=F) (Sum.inl p) = 99*(3*Fintype.card J) := by
    simp [target,Fintype.card_prod,Nat.mul_comm]
  rw [h1]
  have h2 : ∑ s : Singleton F, target (F:=F) (Sum.inr s) =
      155*(∑ x, F.r x) + 150*Fintype.card J + 48*Fintype.card (Singleton F) := by
    simp only [target,sum_add_distrib]
    rw [Fintype.sum_sum_type]
    have hV : ∑ p : Occ F × Fin 3, singletonTarget (F:=F) (Sum.inl p) =
        155*(∑ x, F.r x) := by
      rw [Fintype.sum_prod_type]
      simp [singletonTarget,Fin.sum_univ_three,Nat.mul_comm,Fintype.card_sigma]
    have hC : ∑ p : J × Fin 3, singletonTarget (F:=F) (Sum.inr p) =
        150*Fintype.card J := by
      rw [Fintype.sum_prod_type]
      simp [singletonTarget,Fin.sum_univ_three,Nat.mul_comm]
    rw [hV,hC]
    simp [Nat.mul_comm]
  rw [h2]
  have ho := occurrence_count F
  have hh := exact_width_two_efficient_target F
  omega

-- The actual edge list, with each undirected edge represented once; all
-- welfare and endpoint utilities use the common symmetric reciprocal weight.
abbrev Edge (F : Formula X J) :=
  ((Occ F × Fin 4) ⊕ (J × Fin 7)) ⊕ Fin (6*Fintype.card J)

def prevOcc (F : Formula X J) (x : Occ F) : Occ F :=
  ⟨x.1,(finRotate (F.r x.1)).symm x.2⟩

def cycleEdge (F : Formula X J) (x : Occ F) : Fin 4 → Vertex F × Vertex F
| ⟨0,_⟩ => (varVertex F (prevOcc F x) 3,varVertex F x 0)
| ⟨1,_⟩ => (varVertex F x 0,varVertex F x 1)
| ⟨2,_⟩ => (varVertex F x 1,varVertex F x 2)
| ⟨3,_⟩ => (varVertex F x 2,varVertex F x 3)

def clauseEdge (F : Formula X J) (j : J) : Fin 7 → Vertex F × Vertex F
| ⟨0,_⟩ => (oldClauseVertex F j (.inr 0),oldClauseVertex F j (.inl 0))
| ⟨1,_⟩ => (oldClauseVertex F j (.inr 0),oldClauseVertex F j (.inl 1))
| ⟨2,_⟩ => (oldClauseVertex F j (.inr 0),oldClauseVertex F j (.inl 2))
| ⟨3,_⟩ => (oldClauseVertex F j (.inr 1),oldClauseVertex F j (.inl 0))
| ⟨4,_⟩ => (oldClauseVertex F j (.inr 1),oldClauseVertex F j (.inl 1))
| ⟨5,_⟩ => (oldClauseVertex F j (.inr 2),oldClauseVertex F j (.inl 1))
| ⟨6,_⟩ => (oldClauseVertex F j (.inr 2),oldClauseVertex F j (.inl 2))

noncomputable def edgeEnds (F : Formula X J) : Edge F → Vertex F × Vertex F
| .inl (.inl (x,i)) => cycleEdge F x i
| .inl (.inr (j,i)) => clauseEdge F j i
| .inr d => (dummyVertex F d false,dummyVertex F d true)

def weight (F : Formula X J) : Edge F → ℕ
| .inl (.inl (x,i)) => if i = 0 ∨ i = 3 then highLow (F.sign x.1 x.2) else lowHigh (F.sign x.1 x.2)
| .inl (.inr (_,i)) => if i.val < 3 then 54 else 48
| .inr _ => 48

omit [Fintype X] in
theorem only_two_weights (F : Formula X J) (e : Edge F) : weight F e = 48 ∨ weight F e = 54 := by
  rcases e with (⟨x,i⟩|⟨j,i⟩)|d
  · simp only [weight]
    split
    · exact highLow_two _
    · exact lowHigh_two _
  · simp only [weight]
    split <;> simp
  · exact Or.inl rfl

theorem edge_count (F : Formula X J) : Fintype.card (Edge F) = 25*Fintype.card J := by
  have h := occurrence_count F
  simp [Edge,Occ,Fintype.card_sum,Fintype.card_prod,Fintype.card_sigma,h]
  omega

theorem edge_no_loops (F : Formula X J) (e : Edge F) :
    (edgeEnds F e).1 ≠ (edgeEnds F e).2 := by
  rcases e with (⟨x,i⟩|⟨j,i⟩)|d
  · fin_cases i <;> simp [edgeEnds,cycleEdge,varVertex]
  · fin_cases i <;> simp [edgeEnds,clauseEdge,oldClauseVertex]
  · intro h
    have he := dummy_inj F (a₁:=(d,false)) (a₂:=(d,true)) h
    simp at he

#print axioms source_exact_width_two
#print axioms target_sum
#print axioms Edge
#print axioms prevOcc
#print axioms cycleEdge
#print axioms clauseEdge
#print axioms edgeEnds
#print axioms weight
#print axioms only_two_weights
#print axioms edge_count
#print axioms edge_no_loops

end Kidney
