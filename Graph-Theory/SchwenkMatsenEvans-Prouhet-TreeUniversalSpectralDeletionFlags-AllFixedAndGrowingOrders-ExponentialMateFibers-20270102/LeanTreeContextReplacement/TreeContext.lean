import Context
import RootNoniso

namespace TreeGraphBridge
open TreeProfile TreeAllocation TreeFirstLevel TreeNormalized Matrix Finset Relation
open scoped BigOperators
noncomputable section
attribute [local instance] Classical.propDecidable
universe u

def RootTreeSpec {V:Type*} [Fintype V] (g:RootedGraph V) : Prop :=
  GraphWellFormed g ∧ RootConnected g ∧ Fintype.card (Darts g.adj)+2=2*Fintype.card V

def specSimpleGraph {V:Type*} [Fintype V] (g:RootedGraph V) (h:RootTreeSpec g) : SimpleGraph V :=
  ⟨g.adj,h.1.1,⟨h.1.2⟩⟩

theorem specSimpleGraph_connected {V:Type*} [Fintype V] (g:RootedGraph V) (h:RootTreeSpec g) :
    (specSimpleGraph g h).Connected := by
  rw [SimpleGraph.connected_iff_exists_forall_reachable]
  refine ⟨g.root,?_⟩
  intro v
  exact (((specSimpleGraph g h).reachable_iff_reflTransGen v g.root).2 (h.2.1 v)).symm

theorem specSimpleGraph_tree {V:Type*} [Fintype V] (g:RootedGraph V) (h:RootTreeSpec g) :
    (specSimpleGraph g h).IsTree := by
  rw [SimpleGraph.isTree_iff_connected_and_card]
  refine ⟨specSimpleGraph_connected g h,?_⟩
  let G:=specSimpleGraph g h
  let E:G.Dart ≃ Darts g.adj :=
    {toFun:=fun d=>⟨d.toProd,d.adj⟩,invFun:=fun d=>⟨d.1,d.2⟩,
      left_inv:=fun d=>by cases d; rfl,right_inv:=fun d=>by cases d; rfl}
  have hd:=h.2.2
  rw [←Fintype.card_congr E,G.dart_card_eq_twice_card_edges] at hd
  rw [Nat.card_eq_fintype_card,←SimpleGraph.edgeFinset_card,Nat.card_eq_fintype_card]
  change 2*G.edgeFinset.card+2=2*Fintype.card V at hd
  change G.edgeFinset.card+1=Fintype.card V
  omega

theorem parityGraph_spec (M:ℕ) (ε:Bool) : RootTreeSpec (parityGraph M ε) :=
  ⟨parityGraph_wellFormed M ε,parityGraph_connected M ε,darts_parity M ε⟩

theorem graft_spec {W:Type u} [Fintype W] {V:ℕ→Type u} [∀i,Fintype (V i)]
    (g:RootedGraph W) (h:∀i,RootedGraph (V i)) (n:ℕ)
    (hg:RootTreeSpec g) (hh:∀i,RootTreeSpec (h i)) : RootTreeSpec (graftGraph g h n) := by
  have he:∀i,RootTreeSpec (graftChildren g h i) := by
    intro i
    cases i with
    | zero=>exact hg
    | succ i=>exact hh i
  exact ⟨rootedForest_wellFormed _ (fun i=>(he i).1) _,
    rootedForest_connected _ (fun i=>(he i).2.1) _,
    darts_rootedForest _ (fun i=>(he i).2.2) _⟩

def RootContext.treeContext (c:RootContext.{u}) : Prop :=
  match c with
  | .hole=>True
  | .parent _ inst g _ c=>letI:=inst; (∀i,RootTreeSpec (g i)) ∧ c.treeContext

theorem RootContext.fill_spec (c:RootContext.{u}) (hc:c.treeContext) {W:Type u} [Fintype W]
    (g:RootedGraph W) (hg:RootTreeSpec g) : RootTreeSpec (c.fill g) := by
  induction c with
  | hole=>exact hg
  | parent V inst h n c ih=>
    letI:=inst
    change (∀i,RootTreeSpec (h i)) ∧ c.treeContext at hc
    exact graft_spec (c.fill g) h n (ih hc.2) hc.1

theorem graft_branchCount {U W:Type u} [Fintype W] {V:ℕ→Type u} [∀i,Fintype (V i)]
    (g:RootedGraph W) (h:∀i,RootedGraph (V i)) (q:RootedGraph U) (n:ℕ)
    (hg:RootTreeSpec g) (hh:∀i,RootTreeSpec (h i)) :
    branchTypeCount (graftGraph g h n) q =
      (∑i∈range n, if Nonempty (RootGraphIso (h i) q) then 1 else 0) +
        (if Nonempty (RootGraphIso g q) then 1 else 0) := by
  have he:∀i,RootTreeSpec (graftChildren g h i) := by
    intro i
    cases i with
    | zero=>exact hg
    | succ i=>exact hh i
  have h0:=branchTypeCount_forest (graftChildren g h) q (fun i=>(he i).1.1) (fun i=>(he i).2.1) (n+1)
  change branchTypeCount (graftGraph g h n) q = _ at h0
  rw [h0,Finset.sum_range_succ']
  rfl

theorem graft_root_noniso {U W:Type u} [Fintype U] [Fintype W]
    {V:ℕ→Type u} [∀i,Fintype (V i)] (g:RootedGraph U) (g':RootedGraph W)
    (h:∀i,RootedGraph (V i)) (n:ℕ)
    (hg:RootTreeSpec g) (hg':RootTreeSpec g') (hh:∀i,RootTreeSpec (h i))
    (hne:¬Nonempty (RootGraphIso g g')) :
    ¬Nonempty (RootGraphIso (graftGraph g h n) (graftGraph g' h n)) := by
  rintro ⟨E⟩
  have he:=branchTypeCount_invariant (q:=g) E
  rw [graft_branchCount g h g n hg hh,graft_branchCount g' h g n hg' hh] at he
  have h0:Nonempty (RootGraphIso g g):=⟨RootGraphIso.refl g⟩
  have h1:¬Nonempty (RootGraphIso g' g):=by rintro ⟨F⟩; exact hne ⟨F.symm⟩
  simp [h0,h1] at he

theorem RootContext.fill_root_noniso (c:RootContext.{u}) (hc:c.treeContext)
    {U W:Type u} [Fintype U] [Fintype W] (g:RootedGraph U) (g':RootedGraph W)
    (hg:RootTreeSpec g) (hg':RootTreeSpec g') (hne:¬Nonempty (RootGraphIso g g')) :
    ¬Nonempty (RootGraphIso (c.fill g) (c.fill g')) := by
  induction c with
  | hole=>exact hne
  | parent V inst h n c ih=>
    letI:=inst
    change (∀i,RootTreeSpec (h i)) ∧ c.treeContext at hc
    exact graft_root_noniso (c.fill g) (c.fill g') h n
      (c.fill_spec hc.2 g hg) (c.fill_spec hc.2 g' hg') hc.1 (ih hc.2)

theorem graftVertex_card (W:Type u) [Fintype W] (V:ℕ→Type u) [∀i,Fintype (V i)] (n:ℕ) :
    Fintype.card (graftVertex W V n)=1+Fintype.card W+∑i∈range n,Fintype.card (V i) := by
  induction n with
  | zero=>
    change Fintype.card (PUnit.{1}⊕(PEmpty⊕W))=_
    simp [Fintype.card_sum]
  | succ n ih=>
    change Fintype.card (PUnit.{1}⊕(vertexUnion (graftTypes W V) (n+1)⊕V n))=_
    rw [Fintype.card_sum,Fintype.card_sum,Fintype.card_punit,Finset.sum_range_succ]
    change Fintype.card (PUnit.{1}⊕vertexUnion (graftTypes W V) (n+1))=_ at ih
    rw [Fintype.card_sum,Fintype.card_punit] at ih
    omega

theorem RootContext.fill_size_eq (c:RootContext.{u}) {U W:Type u} [Fintype U] [Fintype W]
    (h:Fintype.card U=Fintype.card W) :
    Fintype.card (c.vertices U)=Fintype.card (c.vertices W) := by
  induction c with
  | hole=>exact h
  | parent V inst g n c ih=>
    letI:=inst
    change Fintype.card (graftVertex (c.vertices U) V n)=Fintype.card (graftVertex (c.vertices W) V n)
    rw [graftVertex_card,graftVertex_card,ih]

theorem ambient_context_actual_tree_pair {L:Type*} [Fintype L] (c:RootContext.{0}) (hc:c.treeContext) (M:ℕ) :
    RootTreeSpec (c.fill (parityGraph M true)) ∧
    RootTreeSpec (c.fill (parityGraph M false)) ∧
    (¬Nonempty (RootGraphIso (c.fill (parityGraph M true)) (c.fill (parityGraph M false)))) ∧
    ∀J:Finset L,J.card<M→∀z:ℤ×DegreePoly×DegreePoly×DegreePoly,
      Hist (graphPolyOutput (c.fill (parityGraph M true))) J z=
      Hist (graphPolyOutput (c.fill (parityGraph M false))) J z := by
  exact ⟨c.fill_spec hc _ (parityGraph_spec M true),c.fill_spec hc _ (parityGraph_spec M false),
    c.fill_root_noniso hc _ _ (parityGraph_spec M true) (parityGraph_spec M false) (parity_rooted_noniso M),
    fun J hJ z=>arbitrary_context_parity_polynomial_counts c M J hJ z⟩

theorem ambient_context_parity_size_eq (c:RootContext.{0}) (M:ℕ) (hM:0<M) :
    Fintype.card (c.vertices (fullVertexType (Vertex L0) M true)) =
      Fintype.card (c.vertices (fullVertexType (Vertex L0) M false)) :=
  c.fill_size_eq ((actual_two_level_order M hM true).trans (actual_two_level_order M hM false).symm)

#print axioms graftVertex_card
#print axioms RootContext.fill_size_eq
#print axioms ambient_context_parity_size_eq
#print axioms specSimpleGraph_connected
#print axioms specSimpleGraph_tree
#print axioms parityGraph_spec
#print axioms graft_spec
#print axioms RootContext.fill_spec
#print axioms graft_branchCount
#print axioms graft_root_noniso
#print axioms RootContext.fill_root_noniso
#print axioms ambient_context_actual_tree_pair

end
end TreeGraphBridge
