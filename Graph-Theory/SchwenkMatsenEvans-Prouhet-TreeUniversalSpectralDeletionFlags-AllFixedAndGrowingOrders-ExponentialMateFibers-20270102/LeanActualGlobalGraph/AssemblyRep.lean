import ForestRep

namespace TreeGraphBridge
open TreeProfile TreeAllocation TreeFirstLevel TreeNormalized Matrix Finset
noncomputable section
attribute [local instance] Classical.propDecidable

theorem reindex_trans {R I J K:Type*} (e:I≃J) (f:J≃K) (A:Matrix I I R) :
    Matrix.reindex f f (Matrix.reindex e e A)=Matrix.reindex (e.trans f) (e.trans f) A := rfl

theorem reindex_inverse {R I J:Type*} (e:I≃J) (A:Matrix I I R) :
    Matrix.reindex e.symm e.symm (Matrix.reindex e e A)=A := by
  ext i j
  simp [Matrix.reindex_apply]

def attachListRep {L:Type*} {V:ℕ→Type*} [∀i,Fintype (V i)]
    (g:∀i,RootedGraph (V i)) (b:∀i,Partial L (V i)→Valid DegreeField)
    (hb:∀i f,RootRep (g i) f (b i f).val) (n:ℕ) (f:Partial L (vertexUnion V n)) :
      ForestRep g n f (((branchList b n f).map Subtype.val).map (branchAttached edgeFieldVar)) true := by
  rw [List.map_map]
  simpa only [Function.comp_apply,chosenChild_true] using forestRepList g b hb n f true

def detachListRep {L:Type*} {V:ℕ→Type*} [∀i,Fintype (V i)]
    (g:∀i,RootedGraph (V i)) (b:∀i,Partial L (V i)→Valid DegreeField)
    (hb:∀i f,RootRep (g i) f (b i f).val) (n:ℕ) (f:Partial L (vertexUnion V n)) :
      ForestRep g n f (((branchList b n f).map Subtype.val).map branchDetached) false := by
  rw [List.map_map]
  simpa only [Function.comp_apply,chosenChild_false] using forestRepList g b hb n f false

def aliveBranchEquiv {L:Type*} {V:ℕ→Type*} [∀i,Fintype (V i)]
    (g:∀i,RootedGraph (V i)) (n:ℕ) (f:Partial L (PUnit.{1}⊕vertexUnion V n))
    (bs:List (Branch DegreeField))
    (h:live f (.inl PUnit.unit))
    (hf:ForestRep g n (right f) (bs.map (branchAttached edgeFieldVar)) true) :
    Fin (assembledAliveBranch degreeFieldVar edgeFieldVar bs).n ≃ Live f :=
  ((Fintype.equivFin (Unit⊕ForestIndex (bs.map (branchAttached edgeFieldVar)))).symm.trans
    (Equiv.sumCongr (Equiv.refl Unit) hf.e)).trans (aliveEquiv f h).symm

theorem aliveBranchPencil {L:Type*} {V:ℕ→Type*} [∀i,Fintype (V i)]
    (g:∀i,RootedGraph (V i)) (n:ℕ) (f:Partial L (PUnit.{1}⊕vertexUnion V n))
    (bs:List (Branch DegreeField)) (h:live f (.inl PUnit.unit))
    (hf:ForestRep g n (right f) (bs.map (branchAttached edgeFieldVar)) true)
    (hc:survivingCount bs=rootCount (forestRoots g n) (right f)) (p:Bool) :
    Matrix.reindex (aliveBranchEquiv g n f bs h hf) (aliveBranchEquiv g n f bs h hf)
      (if p then (assembledAliveBranch degreeFieldVar edgeFieldVar bs).present
       else (assembledAliveBranch degreeFieldVar edgeFieldVar bs).absent)=
      pencil (forestRooted g n).adj (forestRooted g n).rootPred degreeFieldVar edgeFieldVar f p := by
  rw [forestRooted_rootPred]
  let F := Equiv.sumCongr (Equiv.refl Unit) hf.e
  let E := Fintype.equivFin (Unit⊕ForestIndex (bs.map (branchAttached edgeFieldVar)))
  have hh := pencil_root_alive (forestAdj g n) (forestRoots g n) degreeFieldVar edgeFieldVar f h p
  change Matrix.reindex (aliveEquiv f h) (aliveEquiv f h)
    (pencil (forestRooted g n).adj rootPred degreeFieldVar edgeFieldVar f p)=_ at hh
  have hm : Matrix.reindex F F (assembledMatrix degreeFieldVar edgeFieldVar (if p then 1 else 0) bs)=
    Matrix.fromBlocks (fun _ _=>degreeFieldVar (rootDegree (forestRoots g n) f+(if p then 1 else 0)))
      (rootRow (forestRoots g n) edgeFieldVar f) (rootRow (forestRoots g n) edgeFieldVar f)ᵀ
      (pencil (forestAdj g n) (forestRoots g n) degreeFieldVar edgeFieldVar (right f) true) := by
    ext i j
    cases i <;> cases j
    · change degreeFieldVar (survivingCount bs+(if p then 1 else 0))=_
      rw [hc]
      rfl
    · rename_i u v
      exact hf.row_eq rfl v
    · rename_i u v
      exact hf.row_eq rfl u
    · rename_i u v
      exact congrArg (fun A:Matrix (Live (right f)) (Live (right f)) DegreeField=>A u v) hf.mat_eq
  rw [←hh] at hm
  have he : (if p then (assembledAliveBranch degreeFieldVar edgeFieldVar bs).present
       else (assembledAliveBranch degreeFieldVar edgeFieldVar bs).absent)=
      Matrix.reindex E E (assembledMatrix degreeFieldVar edgeFieldVar (if p then 1 else 0) bs) := by cases p <;> rfl
  rw [he]
  change Matrix.reindex ((E.symm.trans F).trans (aliveEquiv f h).symm)
    ((E.symm.trans F).trans (aliveEquiv f h).symm) (Matrix.reindex E E _)=_
  rw [←reindex_trans,←reindex_trans,reindex_inverse,hm,reindex_inverse]

def aliveBranchRep {L:Type*} {V:ℕ→Type*} [∀i,Fintype (V i)]
    (g:∀i,RootedGraph (V i)) (n:ℕ) (f:Partial L (PUnit.{1}⊕vertexUnion V n))
    (bs:List (Branch DegreeField)) (h:live f (.inl PUnit.unit))
    (hf:ForestRep g n (right f) (bs.map (branchAttached edgeFieldVar)) true)
    (hc:survivingCount bs=rootCount (forestRoots g n) (right f)) :
    RootRep (forestRooted g n) f (assembledAliveBranch degreeFieldVar edgeFieldVar bs) where
  e:=aliveBranchEquiv g n f bs h hf
  absent_eq:=aliveBranchPencil g n f bs h hf hc false
  present_eq:=aliveBranchPencil g n f bs h hf hc true
  root_eq:=by
    intro i
    let E:=Fintype.equivFin (Unit⊕ForestIndex (bs.map (branchAttached edgeFieldVar)))
    change some (E (.inl ()))=some i ↔ (forestRooted g n).rootPred (aliveBranchEquiv g n f bs h hf i).1
    rw [forestRooted_rootPred]
    have hi : some (E (.inl ()))=some i ↔ E.symm i=.inl () := by
      constructor
      · intro hi; rw [←Option.some.inj hi,Equiv.symm_apply_apply]
      · intro hi; exact congrArg some (by rw [←hi,Equiv.apply_symm_apply])
    rw [hi]
    change E.symm i=.inl () ↔ rootPred ((aliveEquiv f h).symm ((Equiv.sumCongr (Equiv.refl Unit) hf.e) (E.symm i))).1
    cases he:E.symm i with
    | inl u=>cases u; exact iff_of_true rfl trivial
    | inr v=>exact iff_of_false (by simp) (by exact id)

def deadBranchRep {L:Type*} {V:ℕ→Type*} [∀i,Fintype (V i)]
    (g:∀i,RootedGraph (V i)) (n:ℕ) (f:Partial L (PUnit.{1}⊕vertexUnion V n))
    (bs:List (Branch DegreeField)) (h:¬live f (.inl PUnit.unit))
    (hf:ForestRep g n (right f) (bs.map branchDetached) false) :
    RootRep (forestRooted g n) f (assembledDeletedBranch bs) where
  e:=((Fintype.equivFin (ForestIndex (bs.map branchDetached))).symm.trans hf.e).trans (deadEquiv f h).symm
  absent_eq:=by
    have hh:=pencil_root_dead (forestAdj g n) (forestRoots g n) degreeFieldVar edgeFieldVar f h false
    rw [forestRooted_rootPred]
    change Matrix.reindex (((Fintype.equivFin _).symm.trans hf.e).trans (deadEquiv f h).symm)
      (((Fintype.equivFin _).symm.trans hf.e).trans (deadEquiv f h).symm)
      (Matrix.reindex (Fintype.equivFin _) (Fintype.equivFin _) (forestMatrix (bs.map branchDetached)))=_
    rw [←reindex_trans,←reindex_trans,reindex_inverse,hf.mat_eq,←hh,reindex_inverse]
    rfl
  present_eq:=by
    have hh:=pencil_root_dead (forestAdj g n) (forestRoots g n) degreeFieldVar edgeFieldVar f h true
    rw [forestRooted_rootPred]
    change Matrix.reindex (((Fintype.equivFin _).symm.trans hf.e).trans (deadEquiv f h).symm)
      (((Fintype.equivFin _).symm.trans hf.e).trans (deadEquiv f h).symm)
      (Matrix.reindex (Fintype.equivFin _) (Fintype.equivFin _) (forestMatrix (bs.map branchDetached)))=_
    rw [←reindex_trans,←reindex_trans,reindex_inverse,hf.mat_eq,←hh,reindex_inverse]
    rfl
  root_eq:=by
    intro i
    rw [forestRooted_rootPred]
    change none=some i ↔ rootPred ((deadEquiv f h).symm (hf.e ((Fintype.equivFin _).symm i))).1
    exact iff_of_false (by simp) (by exact id)

def assembleMarkedRep {L:Type*} [Fintype L] {V:ℕ→Type*} [∀i,Fintype (V i)]
    (g:∀i,RootedGraph (V i)) (b:∀i,Partial L (V i)→Valid DegreeField)
    (hb:∀i f,RootRep (g i) f (b i f).val)
    (hreg:∀i f,Regular (raw (b i f))) (n:ℕ) (f:Partial L (PUnit.{1}⊕vertexUnion V n)) :
    RootRep (forestRooted g n) f (assembleMarked b hreg n f).val := by
  unfold assembleMarked
  dsimp
  split
  · rename_i h
    exact aliveBranchRep g n f _ ((root_survives_iff f).2 h)
      (attachListRep g b hb n (right f)) (survivingCount_graph g b hb n (right f))
  · rename_i h
    exact deadBranchRep g n f _ (fun hl=>h ((root_survives_iff f).1 hl)) (detachListRep g b hb n (right f))

#print axioms reindex_trans
#print axioms reindex_inverse
#print axioms attachListRep
#print axioms detachListRep
#print axioms aliveBranchEquiv
#print axioms aliveBranchPencil
#print axioms aliveBranchRep
#print axioms deadBranchRep
#print axioms assembleMarkedRep

end
end TreeGraphBridge
