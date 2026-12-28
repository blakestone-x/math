import Imputation

namespace X3CGraph
variable {m : ℕ} (elem : Occ m → Fin (3*m))

def inputTriple (i : Fin (3*m)) : Finset (Fin (3*m)) :=
  Finset.univ.image (fun j : Fin 3 => elem (i,j))

def DistinctSlots : Prop := ∀ i : Fin (3*m), Function.Injective (fun j : Fin 3 => elem (i,j))

def DegreeThree : Prop :=
  ∀ e : Fin (3*m), (Finset.univ.filter (fun j : Occ m => elem j=e)).card=3

def StandardExactCover : Prop :=
  ∃ C : Finset (Fin (3*m)), C.card=m ∧
    ∀ e : Fin (3*m), ∃! i : Fin (3*m), i∈C ∧ e∈inputTriple elem i

theorem degreeThree_surj (h : DegreeThree elem) : Function.Surjective elem := by
  intro e
  have he := h e
  have hn : (Finset.univ.filter (fun j : Occ m => elem j=e)).Nonempty :=
    Finset.card_pos.mp (by omega)
  obtain ⟨j,hj⟩ := hn
  exact ⟨j,(Finset.mem_filter.mp hj).2⟩

theorem distinct_triple_card (h : DistinctSlots elem) (i : Fin (3*m)) :
    (inputTriple elem i).card=3 := by
  rw [inputTriple,Finset.card_image_of_injective _ (h i)]
  simp

theorem exactCover_iff_standard (hD : DistinctSlots elem) :
    ExactCover elem ↔ StandardExactCover elem := by
  constructor
  · rintro ⟨C,hC,h⟩
    refine ⟨C,hC,?_⟩
    intro e
    obtain ⟨j,hj,hu⟩ := h e
    refine ⟨j.1,⟨hj.1,Finset.mem_image.mpr ⟨j.2,Finset.mem_univ _,hj.2⟩⟩,?_⟩
    intro i hi
    obtain ⟨k,_,hk⟩ := Finset.mem_image.mp hi.2
    exact congrArg Prod.fst (hu (i,k) ⟨hi.1,hk⟩)
  · rintro ⟨C,hC,h⟩
    refine ⟨C,hC,?_⟩
    intro e
    obtain ⟨i,hi,hu⟩ := h e
    obtain ⟨k,_,hk⟩ := Finset.mem_image.mp hi.2
    refine ⟨(i,k),⟨hi.1,hk⟩,?_⟩
    intro j hj
    have he : j.1∈C ∧ e∈inputTriple elem j.1 :=
      ⟨hj.1,Finset.mem_image.mpr ⟨j.2,Finset.mem_univ _,hj.2⟩⟩
    have hji := hu j.1 he
    apply Prod.ext hji
    apply hD i
    rw [← hji] at hk ⊢
    exact hj.2.trans hk.symm

theorem restricted_X3C_oracle_map (hm : 1≤m) (hD : DistinctSlots elem) (h3 : DegreeThree elem)
    (z : CloneChain.CloneOwner (@literalLen m) → ℚ)
    (hz : FiniteGame.IsImputationNucleolus (expandedValue elem (CloneChain.sourceDen m) literalLen) z) :
    decisionFromPay z=true ↔ StandardExactCover elem := by
  rw [exact_imputation_solver_decides_cover elem hm (degreeThree_surj elem h3) z hz,
    exactCover_iff_standard elem hD]

end X3CGraph

#print axioms X3CGraph.inputTriple
#print axioms X3CGraph.DistinctSlots
#print axioms X3CGraph.DegreeThree
#print axioms X3CGraph.StandardExactCover
#print axioms X3CGraph.degreeThree_surj
#print axioms X3CGraph.distinct_triple_card
#print axioms X3CGraph.exactCover_iff_standard
#print axioms X3CGraph.restricted_X3C_oracle_map
