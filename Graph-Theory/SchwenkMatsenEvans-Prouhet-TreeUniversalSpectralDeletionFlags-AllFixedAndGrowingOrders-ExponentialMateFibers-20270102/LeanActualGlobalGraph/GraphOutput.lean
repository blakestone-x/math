import ParityRep

namespace TreeGraphBridge
open TreeProfile TreeAllocation TreeFirstLevel TreeNormalized Matrix Finset
noncomputable section
attribute [local instance] Classical.propDecidable

def graphOutput {L V:Type*} [Fintype V] (g:RootedGraph V) (f:Partial L V) : RawOutput DegreeField :=
  let A:=pencil g.adj g.rootPred degreeFieldVar edgeFieldVar f false
  let B:=pencil g.adj g.rootPred degreeFieldVar edgeFieldVar f true
  (if live f g.root then 1 else 0,A.det,B.det,
    if h:live f g.root then B.adjugate ⟨g.root,h⟩ ⟨g.root,h⟩ else 0)

theorem rootRep_output {L V:Type*} [Fintype V] {g:RootedGraph V} {f:Partial L V}
    {b:Valid DegreeField} (h:RootRep g f b.val) :
    actualOutput b=graphOutput g f := by
  have h0 := congrArg Matrix.det h.absent_eq
  have h1 := congrArg Matrix.det h.present_eq
  rw [Matrix.det_reindex_self] at h0 h1
  unfold actualOutput graphOutput branchF0 branchF1
  dsimp
  rw [h0,h1]
  cases hr:b.val.survivingRoot with
  | none=>
    have hn:¬live f g.root:=by
      intro hl
      let i:=h.e.symm ⟨g.root,hl⟩
      have hi:g.rootPred (h.e i).1:=by simp [RootedGraph.rootPred,i]
      have hh: b.val.survivingRoot=some i := (h.root_eq i).2 hi
      simp [hr] at hh
    simp [hr,hn,branchB]
  | some i=>
    have hi : (h.e i).1=g.root := (h.root_eq i).1 hr
    have hl:live f g.root := hi ▸ (h.e i).2
    have he:h.e i=(⟨g.root,hl⟩:Live f):=Subtype.ext hi
    have hh:=congrArg (fun M:Matrix (Live f) (Live f) DegreeField=>M.adjugate (h.e i) (h.e i)) h.present_eq
    change (Matrix.reindex h.e h.e b.val.present).adjugate (h.e i) (h.e i)=_ at hh
    rw [Matrix.adjugate_reindex,Matrix.reindex_apply,Matrix.submatrix_apply] at hh
    simp only [Equiv.symm_apply_apply] at hh
    rw [he] at hh
    simp [hr,hl,branchB,hh]

def graphCount {L:Type*} [Fintype L] (M:ℕ) (ε:Bool) (J:Finset L) (z:RawOutput DegreeField) : ℕ :=
  ((univ:Finset (Partial L (fullVertexType (Vertex L0) M ε))).filter
    (fun f=>TreeAllocation.support f=J ∧ graphOutput (parityGraph M ε) f=z)).card

theorem graphCount_eq {L:Type*} [Fintype L] (M:ℕ) (ε:Bool) (J:Finset L) (z:RawOutput DegreeField) :
    graphCount M ε J z=determinantCount M ε J z := by
  unfold graphCount determinantCount
  congr 1
  apply Finset.filter_congr
  intro f hf
  rw [rootRep_output (parityRep M ε f)]

theorem actual_graph_deletion_counts {L:Type*} [Fintype L] (M:ℕ) (J:Finset L) (hJ:J.card<M)
    (z:RawOutput DegreeField) :
    graphCount M true J z=graphCount M false J z := by
  rw [graphCount_eq,graphCount_eq]
  exact actual_recursive_determinant_counts M J hJ z


#print axioms rootRep_output
#print axioms graphCount_eq
#print axioms actual_graph_deletion_counts

end
end TreeGraphBridge
