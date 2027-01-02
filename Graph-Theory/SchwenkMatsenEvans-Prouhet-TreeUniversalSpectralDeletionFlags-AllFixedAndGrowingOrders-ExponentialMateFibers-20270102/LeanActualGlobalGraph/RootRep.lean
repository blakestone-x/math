import ActualCounts
import GraphPencil
import ForestReindex

namespace TreeGraphBridge
open TreeProfile TreeAllocation TreeFirstLevel TreeNormalized Matrix Finset
noncomputable section
attribute [local instance] Classical.propDecidable

structure RootRep {L V:Type*} [Fintype V] (g:RootedGraph V) (f:Partial L V) (b:Branch DegreeField) where
  e : Fin b.n ≃ Live f
  absent_eq : Matrix.reindex e e b.absent = pencil g.adj g.rootPred degreeFieldVar edgeFieldVar f false
  present_eq : Matrix.reindex e e b.present = pencil g.adj g.rootPred degreeFieldVar edgeFieldVar f true
  root_eq : ∀ i, b.survivingRoot=some i ↔ g.rootPred (e i).1

def shapeGraph (t:Shape) : RootedGraph (Vertex t) := ⟨Adj t,root t⟩

theorem shapeDegree {L:Type*} {t:Shape} (f:Partial L (Vertex t)) (v:Live f) :
    degree (Adj t) f v = deletedDegree f v := by
  unfold degree deletedDegree
  exact Fintype.card_subtype _

theorem shapePencil {L:Type*} {t:Shape} (f:Partial L (Vertex t)) (p:Bool) :
    pencil (shapeGraph t).adj (shapeGraph t).rootPred degreeFieldVar edgeFieldVar f p =
      deletedPencil degreeFieldVar edgeFieldVar f p := by
  ext i j
  unfold pencil deletedPencil shapeGraph RootedGraph.rootPred
  rw [shapeDegree]
  by_cases hi:i=j
  · subst j
    by_cases hr:i.1=root t <;> cases p <;> simp [hr]
  · have hne : (show Survivors f from i) ≠ (show Survivors f from j) := hi
    simp only [if_neg hi,if_neg hne]

def deletedBranchRep {L:Type*} {t:Shape} (f:Partial L (Vertex t)) :
    RootRep (shapeGraph t) f (deletedBranch f) where
  e := (Fintype.equivFin (Survivors f)).symm
  absent_eq := by
    rw [shapePencil]
    change Matrix.reindex (Fintype.equivFin (Survivors f)).symm
      (Fintype.equivFin (Survivors f)).symm
      (Matrix.reindex (Fintype.equivFin (Survivors f)) (Fintype.equivFin (Survivors f))
        (deletedPencil degreeFieldVar edgeFieldVar f false))=_
    ext i j
    simp [Matrix.reindex_apply]
  present_eq := by
    rw [shapePencil]
    change Matrix.reindex (Fintype.equivFin (Survivors f)).symm
      (Fintype.equivFin (Survivors f)).symm
      (Matrix.reindex (Fintype.equivFin (Survivors f)) (Fintype.equivFin (Survivors f))
        (deletedPencil degreeFieldVar edgeFieldVar f true))=_
    ext i j
    simp [Matrix.reindex_apply]
  root_eq := by
    intro i
    unfold deletedBranch
    dsimp
    split
    · rename_i h
      change some ((Fintype.equivFin (Survivors f)) ⟨root t,h⟩)=some i ↔
        ((Fintype.equivFin (Survivors f)).symm i).1=root t
      constructor
      · intro hi
        have he:=Option.some.inj hi
        rw [←he,Equiv.symm_apply_apply]
      · intro hi
        apply congrArg some
        apply (Fintype.equivFin (Survivors f)).symm.injective
        rw [Equiv.symm_apply_apply]
        exact Subtype.ext hi.symm
    · rename_i h
      change none=some i ↔ ((Fintype.equivFin (Survivors f)).symm i).1=root t
      simp only [reduceCtorEq,false_iff]
      intro hi
      exact h (hi ▸ ((Fintype.equivFin (Survivors f)).symm i).2)


#print axioms shapeDegree
#print axioms shapePencil
#print axioms deletedBranchRep

end
end TreeGraphBridge
