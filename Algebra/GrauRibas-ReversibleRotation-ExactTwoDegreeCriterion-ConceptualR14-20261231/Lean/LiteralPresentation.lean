import FreePresentation
noncomputable section
namespace GrauR14
open Set

def freeRel1 : FreeWords := freeWord [false,false,false]+freeWord [false,true,false]+freeWord [false,true,true]+freeWord [true,false,false]+freeWord [true,true,true]
def freeRel2 : FreeWords := freeWord [false,false,true]+freeWord [false,true,true]+freeWord [true,false,false]+freeWord [true,false,true]
def freeRel3 : FreeWords := freeWord [false,false,true]+freeWord [false,true,false]+freeWord [false,true,true]+freeWord [true,true,false]
def freeNormalTerms (L:List (Fin 14)) : FreeWords := (L.map fun i=>freeWord (basisWord i)).sum

def literalRelations : Set FreeWords := {freeRel1,freeRel2,freeRel3} ∪
  {r | ∃ w:List Bool,w.length=4 ∧ r=freeWord w-freeNormalTerms (normalTerms w)} ∪
  {r | ∃ w:List Bool,5≤w.length ∧ r=freeWord w}

lemma freeAlgEquiv_rel1 : freeAlgEquiv freeRel1=rel1 := by simp [freeRel1,rel1,freeAlgEquiv_word]
lemma freeAlgEquiv_rel2 : freeAlgEquiv freeRel2=rel2 := by simp [freeRel2,rel2,freeAlgEquiv_word]
lemma freeAlgEquiv_rel3 : freeAlgEquiv freeRel3=rel3 := by simp [freeRel3,rel3,freeAlgEquiv_word]
lemma freeAlgEquiv_normalTerms (L:List (Fin 14)) : freeAlgEquiv (freeNormalTerms L)=normalAlgTerms L := by
  induction L with
  | nil => simp [freeNormalTerms,normalAlgTerms]
  | cons i L ih =>
    change freeAlgEquiv (freeWord (basisWord i)+freeNormalTerms L)=wordAlg (basisWord i)+normalAlgTerms L
    rw [map_add,freeAlgEquiv_word,ih]

theorem literal_relations_exact : freeSourceRelations=literalRelations := by
  ext r
  constructor
  · intro hr
    change freeAlgEquiv r∈sourceRelations at hr
    rcases hr with (h|h)|h
    · simp only [Set.mem_insert_iff,Set.mem_singleton_iff] at h
      rcases h with h|h|h
      · have e:r=freeRel1 := freeAlgEquiv.injective (h.trans freeAlgEquiv_rel1.symm)
        exact Or.inl (Or.inl (by simp [e]))
      · have e:r=freeRel2 := freeAlgEquiv.injective (h.trans freeAlgEquiv_rel2.symm)
        exact Or.inl (Or.inl (by simp [e]))
      · have e:r=freeRel3 := freeAlgEquiv.injective (h.trans freeAlgEquiv_rel3.symm)
        exact Or.inl (Or.inl (by simp [e]))
    · obtain ⟨w,hw,h⟩:=h
      have e:r=freeWord w-freeNormalTerms (normalTerms w) := by
        apply freeAlgEquiv.injective
        rw [map_sub,freeAlgEquiv_word,freeAlgEquiv_normalTerms]
        exact h
      exact Or.inl (Or.inr ⟨w,hw,e⟩)
    · obtain ⟨w,hw,h⟩:=h
      have e:r=freeWord w := freeAlgEquiv.injective (h.trans (freeAlgEquiv_word _).symm)
      exact Or.inr ⟨w,hw,e⟩
  · intro hr
    change freeAlgEquiv r∈sourceRelations
    rcases hr with (h|h)|h
    · simp only [Set.mem_insert_iff,Set.mem_singleton_iff] at h
      rcases h with rfl|rfl|rfl
      · exact Or.inl (Or.inl (by rw [freeAlgEquiv_rel1]; simp))
      · exact Or.inl (Or.inl (by rw [freeAlgEquiv_rel2]; simp))
      · exact Or.inl (Or.inl (by rw [freeAlgEquiv_rel3]; simp))
    · obtain ⟨w,hw,rfl⟩:=h
      exact Or.inl (Or.inr ⟨w,hw,by rw [map_sub,freeAlgEquiv_word,freeAlgEquiv_normalTerms]⟩)
    · obtain ⟨w,hw,rfl⟩:=h
      exact Or.inr ⟨w,hw,freeAlgEquiv_word _⟩
#print axioms literal_relations_exact

theorem freeSourceI_literal : freeSourceI=TwoSidedIdeal.span literalRelations := by rw [freeSourceI,literal_relations_exact]
#print axioms freeSourceI_literal
end GrauR14
