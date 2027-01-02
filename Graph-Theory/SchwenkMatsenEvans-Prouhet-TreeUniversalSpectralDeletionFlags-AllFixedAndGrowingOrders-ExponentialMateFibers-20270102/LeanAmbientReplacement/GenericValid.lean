import PolyOutput

namespace TreeGraphBridge
open TreeProfile TreeAllocation TreeFirstLevel TreeNormalized Matrix Finset
noncomputable section
attribute [local instance] Classical.propDecidable

theorem graphPencil_identity {L V:Type*} [Fintype V] (g:RootedGraph V) (f:Partial L V) (p:Bool) :
    (pencil g.adj g.rootPred degreeVar edgeVar f p).map allDiagEval=1 := by
  ext i j
  change allDiagEval (pencil g.adj g.rootPred degreeVar edgeVar f p i j)=_
  unfold pencil
  by_cases h:i=j
  · subst j; rw [if_pos rfl,allDiagEval_degree,Matrix.one_apply_eq]
  · rw [if_neg h,Matrix.one_apply_ne h]
    split <;> simp [allDiagEval_edge]

theorem graphPencil_specializes {L V:Type*} [Fintype V] (g:RootedGraph V) (f:Partial L V) (p:Bool) :
    specializes (pencil g.adj g.rootPred degreeFieldVar edgeFieldVar f p).det 1 := by
  let A:=pencil g.adj g.rootPred degreeVar edgeVar f p
  have hmap:A.map (algebraMap DegreePoly DegreeField)=pencil g.adj g.rootPred degreeFieldVar edgeFieldVar f p :=
    pencil_map _ _ _ _ _ _ _
  have he:allDiagEval A.det=1 := by
    rw [RingHom.map_det]
    change (A.map allDiagEval).det=1
    rw [graphPencil_identity,Matrix.det_one]
  rw [←hmap]
  change specializes ((algebraMap DegreePoly DegreeField).mapMatrix A).det 1
  rw [←RingHom.map_det,←he]
  exact specializes_poly _

def graphBranch {L V:Type*} [Fintype V] (g:RootedGraph V) (f:Partial L V) : Branch DegreeField :=
  let e:=Fintype.equivFin (Live f)
  {n:=Fintype.card (Live f),
   absent:=Matrix.reindex e e (pencil g.adj g.rootPred degreeFieldVar edgeFieldVar f false),
   present:=Matrix.reindex e e (pencil g.adj g.rootPred degreeFieldVar edgeFieldVar f true),
   survivingRoot:=if h:live f g.root then some (e ⟨g.root,h⟩) else none}

def graphValid {L V:Type*} [Fintype V] (g:RootedGraph V) (f:Partial L V) : Valid DegreeField :=
  ⟨graphBranch g f,by
    unfold branchF0 graphBranch
    rw [Matrix.det_reindex_self]
    exact specializes_nonzero (graphPencil_specializes g f false) one_ne_zero,
    by
    unfold branchF1 graphBranch
    rw [Matrix.det_reindex_self]
    exact specializes_nonzero (graphPencil_specializes g f true) one_ne_zero⟩

def graphBranchRep {L V:Type*} [Fintype V] (g:RootedGraph V) (f:Partial L V) :
    RootRep g f (graphBranch g f) where
  e:=(Fintype.equivFin (Live f)).symm
  absent_eq:=by exact reindex_inverse _ _
  present_eq:=by exact reindex_inverse _ _
  root_eq:=by
    intro i
    unfold graphBranch
    dsimp
    split
    · rename_i h
      constructor
      · intro hi
        have he:=Option.some.inj hi
        change ((Fintype.equivFin (Live f)).symm i).1=g.root
        rw [←he,Equiv.symm_apply_apply]
      · intro hi
        apply congrArg some
        apply (Fintype.equivFin (Live f)).symm.injective
        rw [Equiv.symm_apply_apply]
        exact Subtype.ext hi.symm
    · rename_i h
      constructor
      · intro hi; cases hi
      · intro hi
        exact False.elim (h (hi ▸ ((Fintype.equivFin (Live f)).symm i).2))

theorem graphValid_output {L V:Type*} [Fintype V] (g:RootedGraph V) (f:Partial L V) :
    actualOutput (graphValid g f)=graphOutput g f := rootRep_output (graphBranchRep g f)

theorem graphOutput_regular {L V:Type*} [Fintype V] (g:RootedGraph V) (f:Partial L V) :
    Regular (rawOfOutput (graphOutput g f)) := by
  have hB:∃r,specializes (graphOutput g f).2.2.2 r := by
    rw [graphOutput_embed]
    exact ⟨allDiagEval (graphPolyOutput g f).2.2.2,specializes_poly _⟩
  exact (rawOfOutput_regular _ (graphPencil_specializes g f false) (graphPencil_specializes g f true) hB).1

theorem graphValid_regular {L V:Type*} [Fintype V] (g:RootedGraph V) (f:Partial L V) :
    Regular (raw (graphValid g f)) := by
  have h:=graphOutput_regular g f
  rw [←graphValid_output,rawOfOutput_valid] at h
  exact h

def graphRaw {L V:Type*} [Fintype V] (g:RootedGraph V) (f:Partial L V) : TreeNormalized.Group DegreeField :=
  raw (graphValid g f)

theorem graphRaw_output {L V:Type*} [Fintype V] (g:RootedGraph V) (f:Partial L V) :
    graphRaw g f=rawOfOutput (graphOutput g f) := by
  exact (rawOfOutput_valid (graphValid g f)).symm.trans (congrArg rawOfOutput (graphValid_output g f))

theorem graphForestOutput {L:Type*} [Fintype L] {V:ℕ→Type*} [∀i,Fintype (V i)]
    (g:∀i,RootedGraph (V i)) (n:ℕ) (f:Partial L (PUnit.{1}⊕vertexUnion V n)) :
    graphOutput (forestRooted g n) f =
      rootedProfile (rootReadAlive degreeFieldVar edgeFieldVar 1 n) (rootReadDeleted 1 n)
        (profileProduct (fun i a=>graphRaw (g i) a) n) f := by
  let b:=fun i (a:Partial L (V i))=>graphValid (g i) a
  have hr:∀i a,Regular (raw (b i a)):=fun i a=>graphValid_regular (g i) a
  have hb:∀i a,RootRep (g i) a (b i a).val:=fun i a=>graphBranchRep (g i) a
  rw [←rootRep_output (assembleMarkedRep g b hb hr n f),assembleMarked_output 1 b hr n f]
  simp [normalized,graphRaw,b]

#print axioms graphPencil_identity
#print axioms graphPencil_specializes
#print axioms graphValid
#print axioms graphBranchRep
#print axioms graphValid_output
#print axioms graphOutput_regular
#print axioms graphValid_regular
#print axioms graphRaw_output
#print axioms graphForestOutput

end
end TreeGraphBridge

