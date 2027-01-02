import Preserve

namespace TreeGraphBridge
open TreeProfile TreeAllocation TreeFirstLevel TreeNormalized Matrix Finset
noncomputable section
attribute [local instance] Classical.propDecidable
universe u

theorem graphProfileEq_refl (L:Type*) [Fintype L] {V:Type*} [Fintype V] (M:ℕ) (g:RootedGraph V) :
    GraphProfileEq L M g g := by intro J h z; rfl

theorem parityGraphProfileEq (L:Type*) [Fintype L] (M:ℕ) :
    GraphProfileEq L M (parityGraph M true) (parityGraph M false) := by
  intro J hJ z
  exact actual_graph_deletion_counts M J hJ z

def graftTypes (W:Type u) (V:ℕ→Type u) : ℕ→Type u
  | 0=>W
  | i+1=>V i

instance graftFintype (W:Type u) (V:ℕ→Type u) [Fintype W] [∀i,Fintype (V i)] (i:ℕ) :
    Fintype (graftTypes W V i) := by
  cases i with
  | zero=>exact inferInstanceAs (Fintype W)
  | succ i=>exact inferInstanceAs (Fintype (V i))

def graftChildren {W:Type u} {V:ℕ→Type u} (g:RootedGraph W) (h:∀i,RootedGraph (V i)) :
    ∀i,RootedGraph (graftTypes W V i)
  | 0=>g
  | i+1=>h i

def graftVertex (W:Type u) (V:ℕ→Type u) (n:ℕ) : Type u :=
  PUnit.{1}⊕vertexUnion (graftTypes W V) (n+1)

instance graftVertexFintype (W:Type u) (V:ℕ→Type u) [Fintype W] [∀i,Fintype (V i)] (n:ℕ) :
    Fintype (graftVertex W V n) := by unfold graftVertex; infer_instance

def graftGraph {W:Type u} {V:ℕ→Type u} (g:RootedGraph W) (h:∀i,RootedGraph (V i)) (n:ℕ) :
    RootedGraph (graftVertex W V n) := forestRooted (graftChildren g h) (n+1)

theorem graft_preserves {L:Type*} [Fintype L] {U W:Type u} [Fintype U] [Fintype W]
    {V:ℕ→Type u} [∀i,Fintype (V i)] (g:RootedGraph U) (g':RootedGraph W)
    (h:∀i,RootedGraph (V i)) (M n:ℕ) (he:GraphProfileEq L M g g') :
    GraphProfileEq L M (graftGraph g h n) (graftGraph g' h n) := by
  unfold graftGraph
  apply graphForest_preserves
  intro i hi
  cases i with
  | zero=>exact he
  | succ i=>exact graphProfileEq_refl L M (h i)

inductive RootContext : Type (u+1)
  | hole
  | parent (V:ℕ→Type u) (inst:∀i,Fintype (V i)) (g:∀i,RootedGraph (V i)) (n:ℕ) (c:RootContext)

def RootContext.vertices (c:RootContext.{u}) (W:Type u) : Type u :=
  match c with
  | .hole=>W
  | .parent V _ _ n c=>graftVertex (c.vertices W) V n

instance RootContext.vertexFintype (c:RootContext.{u}) (W:Type u) [Fintype W] :
    Fintype (c.vertices W) := by
  induction c with
  | hole=>exact ‹Fintype W›
  | parent V inst g n c ih=>
    letI:=inst
    letI:=ih
    exact graftVertexFintype (c.vertices W) V n

def RootContext.fill (c:RootContext.{u}) {W:Type u} (g:RootedGraph W) : RootedGraph (c.vertices W) :=
  match c with
  | .hole=>g
  | .parent _ _ h n c=>graftGraph (c.fill g) h n

theorem arbitrary_root_context_preserves {L:Type*} [Fintype L] {U W:Type u} [Fintype U] [Fintype W]
    (c:RootContext.{u}) (M:ℕ) (g:RootedGraph U) (h:RootedGraph W)
    (he:GraphProfileEq L M g h) :
    GraphProfileEq L M (c.fill g) (c.fill h) := by
  induction c with
  | hole=>exact he
  | parent V inst gs n c ih=>
    letI:=inst
    exact graft_preserves (c.fill g) (c.fill h) gs M n ih

theorem arbitrary_context_parity_counts {L:Type*} [Fintype L] (c:RootContext.{0}) (M:ℕ) :
    GraphProfileEq L M (c.fill (parityGraph M true)) (c.fill (parityGraph M false)) :=
  arbitrary_root_context_preserves c M _ _ (parityGraphProfileEq L M)

theorem graphProfileEq_poly {L V W:Type*} [Fintype L] [Fintype V] [Fintype W]
    {M:ℕ} {g:RootedGraph V} {h:RootedGraph W} (he:GraphProfileEq L M g h)
    (J:Finset L) (hJ:J.card<M) (z:ℤ×DegreePoly×DegreePoly×DegreePoly) :
    Hist (graphPolyOutput g) J z=Hist (graphPolyOutput h) J z := by
  have h0:Hist (graphPolyOutput g) J z=Hist (graphOutput g) J (embedOutput z) := by
    unfold Hist
    congr 1
    apply Finset.filter_congr
    intro f hf
    rw [graphOutput_embed,embedOutput_injective.eq_iff]
  have h1:Hist (graphPolyOutput h) J z=Hist (graphOutput h) J (embedOutput z) := by
    unfold Hist
    congr 1
    apply Finset.filter_congr
    intro f hf
    rw [graphOutput_embed,embedOutput_injective.eq_iff]
  exact h0.trans ((he J hJ _).trans h1.symm)

theorem arbitrary_context_parity_polynomial_counts {L:Type*} [Fintype L] (c:RootContext.{0}) (M:ℕ)
    (J:Finset L) (hJ:J.card<M) (z:ℤ×DegreePoly×DegreePoly×DegreePoly) :
    Hist (graphPolyOutput (c.fill (parityGraph M true))) J z =
      Hist (graphPolyOutput (c.fill (parityGraph M false))) J z :=
  graphProfileEq_poly (arbitrary_context_parity_counts c M) J hJ z

#print axioms graphProfileEq_refl
#print axioms parityGraphProfileEq
#print axioms graft_preserves
#print axioms arbitrary_root_context_preserves
#print axioms arbitrary_context_parity_counts
#print axioms graphProfileEq_poly
#print axioms arbitrary_context_parity_polynomial_counts

end
end TreeGraphBridge
