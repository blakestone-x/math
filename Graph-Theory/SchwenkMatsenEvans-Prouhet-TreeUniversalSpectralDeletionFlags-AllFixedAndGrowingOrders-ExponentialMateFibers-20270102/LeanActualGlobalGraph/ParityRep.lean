import AssemblyRep

namespace TreeGraphBridge
open TreeProfile TreeAllocation TreeFirstLevel TreeNormalized Matrix Finset
noncomputable section
attribute [local instance] Classical.propDecidable

def pullGraph {V W:Type*} (e:V≃W) (g:RootedGraph W) : RootedGraph V :=
  ⟨fun u v=>g.adj (e u) (e v),e.symm g.root⟩

theorem transport_live {L V W:Type*} (e:V≃W) (f:Partial L V) (v:V) :
    live f v↔live (transportPartial e f) (e v) := by
  unfold live
  apply not_congr
  constructor
  · rintro ⟨l,hl⟩
    exact ⟨l,by change (f.1 l).map e=some (e v); rw [hl]; rfl⟩
  · rintro ⟨l,hl⟩
    change (f.1 l).map e=some (e v) at hl
    cases hf:f.1 l with
    | none=>simp [hf] at hl
    | some u=>
      have hu:e u=e v:=by simpa [hf] using hl
      exact ⟨l,by rw [hf,e.injective hu]⟩

def transportLiveEquiv {L V W:Type*} (e:V≃W) (f:Partial L V) :
    Live f ≃ Live (transportPartial e f) where
  toFun v:=⟨e v.1,(transport_live e f v.1).1 v.2⟩
  invFun v:=⟨e.symm v.1,(transport_live e f (e.symm v.1)).2 (by simpa using v.2)⟩
  left_inv v:=Subtype.ext (e.symm_apply_apply _)
  right_inv v:=Subtype.ext (e.apply_symm_apply _)

theorem pull_degree {L V W:Type*} [Fintype V] [Fintype W] (e:V≃W) (g:RootedGraph W)
    (f:Partial L V) (v:Live f) :
    degree (pullGraph e g).adj f v=degree g.adj (transportPartial e f) (transportLiveEquiv e f v) := by
  unfold degree
  let E:=transportLiveEquiv e f
  exact Fintype.card_congr
    {toFun:=fun w=>⟨E w.1,w.2⟩,
     invFun:=fun w=>⟨E.symm w.1,by simpa [E,transportLiveEquiv,pullGraph] using w.2⟩,
     left_inv:=fun w=>Subtype.ext (E.symm_apply_apply _),
     right_inv:=fun w=>Subtype.ext (E.apply_symm_apply _)}

theorem pull_root {V W:Type*} (e:V≃W) (g:RootedGraph W) (v:V) :
    (pullGraph e g).rootPred v ↔ g.rootPred (e v) := by
  unfold RootedGraph.rootPred pullGraph
  exact e.eq_symm_apply

theorem pull_pencil {L V W:Type*} [Fintype V] [Fintype W] (e:V≃W) (g:RootedGraph W)
    (f:Partial L V) (p:Bool) :
    Matrix.reindex (transportLiveEquiv e f) (transportLiveEquiv e f)
      (pencil (pullGraph e g).adj (pullGraph e g).rootPred degreeFieldVar edgeFieldVar f p) =
      pencil g.adj g.rootPred degreeFieldVar edgeFieldVar (transportPartial e f) p := by
  ext i j
  let E:=transportLiveEquiv e f
  change pencil (pullGraph e g).adj (pullGraph e g).rootPred degreeFieldVar edgeFieldVar f p (E.symm i) (E.symm j)=_
  unfold pencil
  have hh:E.symm i=E.symm j↔i=j:=E.symm.injective.eq_iff
  rw [pull_degree e g, E.apply_symm_apply,hh]
  have hr:(pullGraph e g).rootPred (E.symm i).1 ↔ g.rootPred i.1 := by
    rw [pull_root]
    simp [E,transportLiveEquiv]
  have ha:(pullGraph e g).adj (E.symm i).1 (E.symm j).1 ↔ g.adj i.1 j.1 := by
    simp [pullGraph,E,transportLiveEquiv]
  simp [hr,ha]

def pullRep {L V W:Type*} [Fintype V] [Fintype W] (e:V≃W) (g:RootedGraph W)
    (f:Partial L V) (b:Branch DegreeField)
    (h:RootRep g (transportPartial e f) b) : RootRep (pullGraph e g) f b where
  e:=h.e.trans (transportLiveEquiv e f).symm
  absent_eq:=by
    rw [←reindex_trans,h.absent_eq,←pull_pencil e g f false,reindex_inverse]
  present_eq:=by
    rw [←reindex_trans,h.present_eq,←pull_pencil e g f true,reindex_inverse]
  root_eq:=by
    intro i
    rw [h.root_eq,pull_root]
    simp [transportLiveEquiv]

def mixedGraph (M s i:ℕ) : RootedGraph (Vertex L0) :=
  if i<M-s then shapeGraph L0 else pullGraph baseVertexEquiv (shapeGraph L1)

def mixedRep {L:Type*} (M s i:ℕ) (f:Partial L (Vertex L0)) :
    RootRep (mixedGraph M s i) f (mixedBranch M s i f).val := by
  unfold mixedGraph mixedBranch
  split
  · exact deletedBranchRep f
  · exact pullRep baseVertexEquiv (shapeGraph L1) f _ (deletedBranchRep (transportPartial baseVertexEquiv f))

def firstGraph (M s:ℕ) : RootedGraph (PUnit.{1}⊕vertexUnion (fun _=>Vertex L0) M) :=
  forestRooted (mixedGraph M s) M

def firstRep {L:Type*} [Fintype L] (M s:ℕ)
    (f:Partial L (PUnit.{1}⊕vertexUnion (fun _=>Vertex L0) M)) :
    RootRep (firstGraph M s) f (firstActualBranch M s f).val :=
  assembleMarkedRep (mixedGraph M s) (mixedBranch M s) (mixedRep M s) (mixedBranch_regular M s) M f

def parityGraphChild (M:ℕ) (ε:Bool) (i:ℕ) :
    RootedGraph (parityVertexTypes (fun _=>PUnit.{1}⊕vertexUnion (fun _=>Vertex L0) M) M ε i) :=
  firstGraph M (copyType (paritySet M ε) M i)

def parityGraph (M:ℕ) (ε:Bool) : RootedGraph (fullVertexType (Vertex L0) M ε) :=
  forestRooted (parityGraphChild M ε) (paritySize M ε)

def parityRep {L:Type*} [Fintype L] (M:ℕ) (ε:Bool) (f:Partial L (fullVertexType (Vertex L0) M ε)) :
    RootRep (parityGraph M ε) f (parityActualBranch M ε f).val :=
  assembleMarkedRep (parityGraphChild M ε) (parityActualChild M ε)
    (fun i f=>firstRep M (copyType (paritySet M ε) M i) f)
    (parityActualChild_regular M ε) (paritySize M ε) f

#print axioms transport_live
#print axioms transportLiveEquiv
#print axioms pull_degree
#print axioms pull_root
#print axioms pull_pencil
#print axioms pullRep
#print axioms mixedRep
#print axioms firstRep
#print axioms parityRep

end
end TreeGraphBridge
