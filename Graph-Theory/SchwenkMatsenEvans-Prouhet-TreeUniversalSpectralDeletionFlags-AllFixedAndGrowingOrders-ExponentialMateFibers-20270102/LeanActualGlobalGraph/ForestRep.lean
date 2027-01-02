import RootRep

namespace TreeGraphBridge
open TreeProfile TreeAllocation TreeFirstLevel TreeNormalized Matrix Finset
noncomputable section
attribute [local instance] Classical.propDecidable

def chosenChild (p:Bool) (b:Branch DegreeField) : Child DegreeField :=
  ⟨b.n,if p then b.present else b.absent, fun _ i =>
    if p && decide (b.survivingRoot=some i) then edgeFieldVar else 0⟩

theorem chosenChild_true (b:Branch DegreeField) : chosenChild true b=branchAttached edgeFieldVar b := by
  cases b with
  | mk n absent present sr=>
    cases sr
    · rfl
    · simp [chosenChild,branchAttached,detachedChild,attachedChild,eq_comm]

theorem chosenChild_false (b:Branch DegreeField) : chosenChild false b=branchDetached b := rfl

def chosenEquiv {L V:Type*} [Fintype V] {g:RootedGraph V} {f:Partial L V} {b:Branch DegreeField}
    (h:RootRep g f b) (p:Bool) : Fin (chosenChild p b).n ≃ Live f := h.e

theorem chosenMatrix {L V:Type*} [Fintype V] {g:RootedGraph V} {f:Partial L V} {b:Branch DegreeField}
    (h:RootRep g f b) (p:Bool) :
    Matrix.reindex (chosenEquiv h p) (chosenEquiv h p) (chosenChild p b).mat=
      pencil g.adj g.rootPred degreeFieldVar edgeFieldVar f p := by
  cases p
  · exact h.absent_eq
  · exact h.present_eq

theorem chosenRow {L V:Type*} [Fintype V] {g:RootedGraph V} {f:Partial L V} {b:Branch DegreeField}
    (h:RootRep g f b) (j:Live f) :
    (chosenChild true b).row () ((chosenEquiv h true).symm j)=
      if g.rootPred j.1 then edgeFieldVar else 0 := by
  have he:=h.root_eq (h.e.symm j)
  rw [Equiv.apply_symm_apply] at he
  change (if true && decide (b.survivingRoot=some (h.e.symm j)) then edgeFieldVar else 0)=_
  simp [he]

structure ForestRep {L:Type*} {V:ℕ→Type*} [∀i,Fintype (V i)]
    (g:∀i,RootedGraph (V i)) (n:ℕ) (f:Partial L (vertexUnion V n))
    (cs:List (Child DegreeField)) (p:Bool) where
  e:ForestIndex cs ≃ Live f
  mat_eq:Matrix.reindex e e (forestMatrix cs)=pencil (forestAdj g n) (forestRoots g n) degreeFieldVar edgeFieldVar f p
  row_eq:p=true→∀j, forestRow cs () (e.symm j)=if forestRoots g n j.1 then edgeFieldVar else 0

def forestRepEmpty {L:Type*} {V:ℕ→Type*} [∀i,Fintype (V i)]
    (g:∀i,RootedGraph (V i)) (f:Partial L (vertexUnion V 0)) (p:Bool) :
    ForestRep g 0 f [] p where
  e:={toFun:=PEmpty.elim,invFun:=fun v=>PEmpty.elim v.1,left_inv:=fun v=>PEmpty.elim v,right_inv:=fun v=>PEmpty.elim v.1}
  mat_eq:=by ext i j; exact PEmpty.elim i.1
  row_eq:=by intro _ j; exact PEmpty.elim j.1

def forestRepStep {L:Type*} {V:ℕ→Type*} [∀i,Fintype (V i)]
    (g:∀i,RootedGraph (V i)) (n:ℕ) (f:Partial L (vertexUnion V (n+1)))
    (cs:List (Child DegreeField)) (b:Branch DegreeField) (p:Bool)
    (h:ForestRep g n (left f) cs p) (hb:RootRep (g n) (right f) b) :
    ForestRep g (n+1) f (cs++[chosenChild p b]) p where
  e := (appendChildEquiv cs (chosenChild p b) h.e (chosenEquiv hb p)).trans (liveSumEquiv f).symm
  mat_eq := by
    let E := appendChildEquiv cs (chosenChild p b) h.e (chosenEquiv hb p)
    have h0:=forestMatrix_append_child cs (chosenChild p b) h.e (chosenEquiv hb p)
    rw [h.mat_eq,chosenMatrix hb p] at h0
    have h1:=forestPencil_step g degreeFieldVar edgeFieldVar n f p
    rw [←h1] at h0
    ext i j
    have hh:=congrArg (fun A:Matrix (Live (left f)⊕Live (right f)) (Live (left f)⊕Live (right f)) DegreeField =>
      A (liveSumEquiv f i) (liveSumEquiv f j)) h0
    simpa [Matrix.reindex_apply,Equiv.trans_apply] using hh
  row_eq := by
    intro hp
    subst p
    intro j
    let E := appendChildEquiv cs (chosenChild true b) h.e (chosenEquiv hb true)
    change forestRow (cs++[chosenChild true b]) () (E.symm (liveSumEquiv f j)) = _
    rw [forestRow_append_child]
    rcases j with ⟨v,hv⟩
    cases v with
    | inl u=>exact h.row_eq rfl ⟨u,(live_left f u).1 hv⟩
    | inr u=>exact chosenRow hb ⟨u,(live_right f u).1 hv⟩

def forestRepList {L:Type*} {V:ℕ→Type*} [∀i,Fintype (V i)]
    (g:∀i,RootedGraph (V i)) (b:∀i,Partial L (V i)→Valid DegreeField)
    (hb:∀i f,RootRep (g i) f (b i f).val) :
    ∀n (f:Partial L (vertexUnion V n)) (p:Bool),
      ForestRep g n f ((branchList b n f).map (fun a=>chosenChild p a.val)) p
  | 0,f,p=>forestRepEmpty g f p
  | n+1,f,p=>by
    simp only [branchList,List.map_append,List.map_singleton]
    exact forestRepStep g n f _ _ p (forestRepList g b hb n (left f) p) (hb n (right f))

theorem survivingCount_graph {L:Type*} {V:ℕ→Type*} [∀i,Fintype (V i)]
    (g:∀i,RootedGraph (V i)) (b:∀i,Partial L (V i)→Valid DegreeField)
    (hb:∀i f,RootRep (g i) f (b i f).val)
    (n:ℕ) (f:Partial L (vertexUnion V n)) :
    survivingCount ((branchList b n f).map Subtype.val)=rootCount (forestRoots g n) f := by
  induction n with
  | zero=>
    change 0=Fintype.card {v:Live f // forestRoots g 0 v.1}
    haveI:IsEmpty {v:Live f // forestRoots g 0 v.1}:=⟨fun v=>PEmpty.elim v.1.1⟩
    rw [Fintype.card_eq_zero]
  | succ n ih=>
    rw [forestRootCount_step]
    change survivingCount ((branchList b n (left f)++[b n (right f)]).map Subtype.val)=_
    have he : ((branchList b n (left f)++[b n (right f)]).map (fun a:Valid DegreeField=>a.val)) =
        ((branchList b n (left f)).map (fun a:Valid DegreeField=>a.val))++[(b n (right f)).val] := by
      simp only [List.map_append,List.map_singleton]
    change survivingCount ((branchList b n (left f)++[b n (right f)]).map (fun a:Valid DegreeField=>a.val))=_
    rw [he]
    unfold survivingCount
    rw [List.filter_append,List.length_append]
    change survivingCount ((branchList b n (left f)).map Subtype.val)+ _ = _
    rw [ih]
    have h:=hb n (right f)
    cases hr:(b n (right f)).val.survivingRoot with
    | none=>
      have hn:¬live (right f) (g n).root := by
        intro hu
        let j:=h.e.symm ⟨(g n).root,hu⟩
        have hj:(g n).rootPred (h.e j).1 := by simp [j,RootedGraph.rootPred]
        simpa [hr] using (h.root_eq j).2 hj
      simp [hr,hn]
    | some j=>
      have hj:((h.e j).1)=(g n).root := (h.root_eq j).1 hr
      have hu:live (right f) (g n).root := hj ▸ (h.e j).2
      simp [hr,hu]

#print axioms chosenChild_true
#print axioms chosenChild_false
#print axioms chosenMatrix
#print axioms chosenRow
#print axioms forestRepEmpty
#print axioms forestRepStep
#print axioms forestRepList
#print axioms survivingCount_graph

end
end TreeGraphBridge
