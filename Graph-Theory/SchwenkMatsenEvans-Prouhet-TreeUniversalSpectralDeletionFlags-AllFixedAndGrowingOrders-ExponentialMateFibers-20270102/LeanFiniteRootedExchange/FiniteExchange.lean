import TreeContext
import SetFlags
namespace TreeGraphBridge
open TreeProfile TreeAllocation TreeFirstLevel TreeNormalized Matrix Finset
noncomputable section
attribute [local instance] Classical.propDecidable

theorem finite_rooted_exchange_limb (k:ℕ) :
    RootTreeSpec (parityGraph (k+1) true) ∧
    RootTreeSpec (parityGraph (k+1) false) ∧
    (¬Nonempty (RootGraphIso (parityGraph (k+1) true) (parityGraph (k+1) false))) ∧
    (Fintype.card (fullVertexType (Vertex L0) (k+1) true)=1+2^k*(1+33*(k+1))) ∧
    (Fintype.card (fullVertexType (Vertex L0) (k+1) false)=1+2^k*(1+33*(k+1))) ∧
    ∀(c:RootContext.{0}),c.treeContext→
      RootTreeSpec (c.fill (parityGraph (k+1) true)) ∧
      RootTreeSpec (c.fill (parityGraph (k+1) false)) ∧
      (¬Nonempty (RootGraphIso (c.fill (parityGraph (k+1) true)) (c.fill (parityGraph (k+1) false)))) ∧
      Fintype.card (c.vertices (fullVertexType (Vertex L0) (k+1) true))=
        Fintype.card (c.vertices (fullVertexType (Vertex L0) (k+1) false)) ∧
      ∀j≤k,∀z:DegreePoly,
        graphSetDetHist (c.fill (parityGraph (k+1) true)) j z=
        graphSetDetHist (c.fill (parityGraph (k+1) false)) j z := by
  refine ⟨parityGraph_spec _ _,parityGraph_spec _ _,parity_rooted_noniso _,?_,?_,?_⟩
  · simpa [Nat.mul_comm] using actual_two_level_order (k+1) (by omega) true
  · simpa [Nat.mul_comm] using actual_two_level_order (k+1) (by omega) false
  · intro c hc
    refine ⟨c.fill_spec hc _ (parityGraph_spec _ _),c.fill_spec hc _ (parityGraph_spec _ _),
      c.fill_root_noniso hc _ _ (parityGraph_spec _ _) (parityGraph_spec _ _) (parity_rooted_noniso _),
      ambient_context_parity_size_eq c (k+1) (by omega),?_⟩
    intro j hj z
    exact ambient_context_actual_deletion_flags c (k+1) j (by omega) z

#print axioms finite_rooted_exchange_limb
end
end TreeGraphBridge
