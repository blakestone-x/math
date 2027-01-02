import TreeContext

namespace TreeGraphBridge
open TreeProfile TreeAllocation TreeFirstLevel TreeNormalized Matrix Finset
noncomputable section
attribute [local instance] Classical.propDecidable

theorem rootIso_pull_eq {V W:Type*} {g:RootedGraph V} {h:RootedGraph W} (E:RootGraphIso g h) :
    g=pullGraph E.e h := by
  have ha:g.adj=(pullGraph E.e h).adj:=by funext u v; exact propext (E.adj_iff u v).symm
  have hr:g.root=(pullGraph E.e h).root:=by
    change g.root=E.e.symm h.root
    rw [←E.root_eq,Equiv.symm_apply_apply]
  cases g
  cases h
  congr

def transportPartialEquiv {L V W:Type*} (e:V≃W) : Partial L V ≃ Partial L W where
  toFun := transportPartial e
  invFun := transportPartial e.symm
  left_inv f:=by
    apply Subtype.ext
    funext l
    change ((f.1 l).map e).map e.symm=f.1 l
    cases f.1 l <;> simp
  right_inv f:=by
    apply Subtype.ext
    funext l
    change ((f.1 l).map e.symm).map e=f.1 l
    cases h:f.1 l <;> simp

theorem transport_support {L V W:Type*} [Fintype L] (e:V≃W) (f:Partial L V) :
    TreeAllocation.support (transportPartial e f)=TreeAllocation.support f := by
  ext l
  rw [mem_support,mem_support]
  unfold active transportPartial
  change ((f.1 l).map e).isSome=true ↔ (f.1 l).isSome=true
  cases f.1 l <;> rfl

theorem graphOutput_iso {L V W:Type*} [Fintype V] [Fintype W]
    {g:RootedGraph V} {h:RootedGraph W} (E:RootGraphIso g h) (f:Partial L V) :
    graphOutput g f=graphOutput h (transportPartial E.e f) := by
  have he:=pullRep E.e h f _ (graphBranchRep h (transportPartial E.e f))
  have h0:=rootRep_output (b:=graphValid h (transportPartial E.e f)) he
  rw [←rootIso_pull_eq E,graphValid_output] at h0
  exact h0.symm

theorem graphProfileEq_iso (L:Type*) [Fintype L] {V W:Type*} [Fintype V] [Fintype W]
    {g:RootedGraph V} {h:RootedGraph W} (E:RootGraphIso g h) (M:ℕ) :
    GraphProfileEq L M g h := by
  intro J hJ z
  unfold Hist
  rw [←Fintype.card_subtype,←Fintype.card_subtype]
  let e:=transportPartialEquiv (L:=L) E.e
  have hs:∀f:Partial L V,TreeAllocation.support (e f)=TreeAllocation.support f:=transport_support E.e
  have ho:∀f:Partial L V,graphOutput h (e f)=graphOutput g f:=fun f=>(graphOutput_iso E f).symm
  exact Fintype.card_congr
    {toFun:=fun f=>⟨e f.1,by rw [hs,ho]; exact f.2⟩,
      invFun:=fun f=>⟨e.symm f.1,by rw [←hs,←ho, e.apply_symm_apply]; exact f.2⟩,
      left_inv:=fun f=>Subtype.ext (e.symm_apply_apply _),
      right_inv:=fun f=>Subtype.ext (e.apply_symm_apply _)}

#print axioms rootIso_pull_eq
#print axioms transportPartialEquiv
#print axioms transport_support
#print axioms graphOutput_iso
#print axioms graphProfileEq_iso
end
end TreeGraphBridge
