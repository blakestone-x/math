import ExplicitFamily
import SetFlags

namespace TreeGraphBridge
open TreeProfile TreeAllocation TreeFirstLevel TreeNormalized Matrix Finset
noncomputable section
attribute [local instance] Classical.propDecidable

theorem mateGraph_actual_deletion_flags (k n:ℕ) (b c:Fin n→Bool)
    (j:ℕ) (hj:j≤k) (z:DegreePoly) :
    graphSetDetHist (mateGraph (k+1) (by omega) n b) j z =
      graphSetDetHist (mateGraph (k+1) (by omega) n c) j z := by
  apply graphSetDetHist_preserves
  intro w
  have he:=graphProfileEq_set (mateGraph_sameProfile (Fin j) (k+1) (by omega) n b c)
    (univ:Finset (Fin j)) (by simpa using Nat.lt_succ_of_le hj) w
  simpa using he

theorem explicit_rooted_exponential_family (k n:ℕ) :
    Fintype.card (Fin n→Bool)=2^n ∧
    Fintype.card (mateVertex (k+1) n)=(n+1)*(2+2^k*(1+33*(k+1))) ∧
    (∀b:Fin n→Bool,RootTreeSpec (mateGraph (k+1) (by omega) n b)) ∧
    (∀b c:Fin n→Bool,b≠c→
      ¬Nonempty (RootGraphIso (mateGraph (k+1) (by omega) n b) (mateGraph (k+1) (by omega) n c))) ∧
    ∀b c:Fin n→Bool,∀j≤k,∀z:DegreePoly,
      graphSetDetHist (mateGraph (k+1) (by omega) n b) j z=
        graphSetDetHist (mateGraph (k+1) (by omega) n c) j z := by
  refine ⟨mate_label_count n,?_,?_,?_,?_⟩
  · rw [mateVertex_card]
    change (n+1)*(1+Fintype.card (fullVertexType (Vertex L0) (k+1) true))=_
    rw [actual_two_level_order (k+1) (by omega) true]
    change (n+1)*(1+(1+2^k*(1+(k+1)*33)))=(n+1)*(2+2^k*(1+33*(k+1)))
    ring
  · exact mateGraph_spec (k+1) (by omega) n
  · intro b c hn
    exact mate_pairwise_root_noniso (k+1) (by omega) n hn
  · intro b c j hj z
    exact mateGraph_actual_deletion_flags k n b c j hj z

#print axioms mateGraph_actual_deletion_flags
#print axioms explicit_rooted_exponential_family
end
end TreeGraphBridge
