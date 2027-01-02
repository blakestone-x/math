import TripleTwins

noncomputable section

namespace ConnectedTriple
open SimpleGraph
variable {V : Type*} (G : SimpleGraph V)

def singleEdge (a b : V) : SimpleGraph V where
  Adj x y := x≠y ∧ pairEdge a b x y
  symm := by
    intro x y
    change (x≠y ∧ _) → (y≠x ∧ _)
    unfold pairEdge
    intro h
    exact ⟨h.1.symm,by tauto⟩
  loopless := ⟨fun _ h=>h.1 rfl⟩

theorem singleEdge_matching (a b : V) : MatchingOn (singleEdge a b) Set.univ := by
  intro x _ y _ z _ h1 h2
  change x≠y ∧ pairEdge a b x y at h1
  change x≠z ∧ pairEdge a b x z at h2
  unfold pairEdge at h1 h2
  rcases h1.2 with h|h <;> rcases h2.2 with hh|hh <;> aesop

theorem matchingGraphs_nontrivial [Nontrivial V] : Nontrivial (MatchingGraphs V) := by
  obtain ⟨a,b,hab⟩ := exists_pair_ne V
  let E : MatchingGraphs V := ⟨⊥,by intro x _ y _ z _ h; exact h.elim⟩
  let F : MatchingGraphs V := ⟨singleEdge a b,singleEdge_matching a b⟩
  refine ⟨⟨E,F,?_⟩⟩
  intro he
  have he' : (⊥ : SimpleGraph V) = singleEdge a b := congrArg Subtype.val he
  have hh : (singleEdge a b).Adj a b := ⟨hab,Or.inl ⟨rfl,rfl⟩⟩
  rw [← he'] at hh
  exact hh.elim

theorem localChoice_nontrivial [Finite V] (S : Block G) : Nontrivial (LocalChoice G S) := by
  classical
  obtain ⟨a,ha,b,hb,hab⟩ := S.property.1.2.1
  letI : Nontrivial S.val := ⟨⟨⟨a,ha⟩,⟨b,hb⟩,fun he=>hab (congrArg Subtype.val he)⟩⟩
  letI := matchingGraphs_nontrivial (V:=S.val)
  rcases S.property.1.2.2 with hm|ha|hp
  · exact (matchingChoiceEquiv G S hm).symm.injective.nontrivial
  · exact ((antiChoiceEquiv G S ha).trans antiMatchingEquiv).symm.injective.nontrivial
  · have hc := path_choice_card G S hp
    exact (Finite.one_lt_card_iff_nontrivial).mp (by rw [hc]; decide)

theorem unique_iff_empty_blocks [Finite V] :
    Subsingleton (Fiber G) ↔ IsEmpty (Block G) := by
  classical
  constructor
  · intro h
    refine ⟨fun S=>?_⟩
    letI := localChoice_nontrivial G S
    obtain ⟨a,b,hab⟩ := exists_pair_ne (LocalChoice G S)
    let base : ∀ T : Block G, LocalChoice G T := restrictBlock G ⟨G,fun _ _ _ _ _ _=>Iff.rfl⟩
    let K := Function.update base S a
    let L := Function.update base S b
    have he := congrArg (fiberEquiv G) (h.elim (glueFiber G K) (glueFiber G L))
    change fiberEquiv G ((fiberEquiv G).symm K) = fiberEquiv G ((fiberEquiv G).symm L) at he
    simp only [Equiv.apply_symm_apply] at he
    exact hab (by simpa [K,L] using congrFun he S)
  · intro h
    letI := h
    exact (fiberEquiv G).injective.subsingleton

theorem unique_reconstruction_iff [Finite V] :
    Subsingleton (Fiber G) ↔ (¬∃ a b,Twins G a b) ∧ (¬∃ S,IsModule G S ∧ PathFourOn G S) :=
  (unique_iff_empty_blocks G).trans (no_blocks_iff G)

end ConnectedTriple

#print axioms ConnectedTriple.singleEdge
#print axioms ConnectedTriple.singleEdge_matching
#print axioms ConnectedTriple.matchingGraphs_nontrivial
#print axioms ConnectedTriple.localChoice_nontrivial
#print axioms ConnectedTriple.unique_iff_empty_blocks
#print axioms ConnectedTriple.unique_reconstruction_iff
