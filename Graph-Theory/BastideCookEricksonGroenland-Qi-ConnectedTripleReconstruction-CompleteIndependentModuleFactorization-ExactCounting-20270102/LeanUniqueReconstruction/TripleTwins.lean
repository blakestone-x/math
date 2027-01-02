import TripleFormula

noncomputable section

namespace ConnectedTriple
open SimpleGraph
variable {V : Type*} (G : SimpleGraph V)

def Twins (a b : V) : Prop := a≠b ∧ ∀ z, z≠a → z≠b → (G.Adj z a ↔ G.Adj z b)

theorem twins_admissible {a b : V} (h : Twins G a b) :
    Admissible G ({a,b}:Set V) := by
  classical
  refine ⟨?_,⟨a,by simp,b,by simp,h.1⟩,Or.inl ?_⟩
  · intro z hz x hx y hy
    have hza : z≠a := fun he=>hz (by simp [he])
    have hzb : z≠b := fun he=>hz (by simp [he])
    have ht := h.2 z hza hzb
    simp only [Set.mem_insert_iff,Set.mem_singleton_iff] at hx hy
    rcases hx with hx|hx <;> subst x <;> rcases hy with hy|hy <;> subst y <;> tauto
  · intro x hx y hy z hz h1 h2
    simp only [Set.mem_insert_iff,Set.mem_singleton_iff] at hx hy hz
    rcases hx with hx|hx <;> subst x <;> rcases hy with hy|hy <;> subst y <;>
      rcases hz with hz|hz <;> subst z <;> simp_all

theorem matching_module_twins {S : Set V} (hm : IsModule G S)
    (hs : ∃ a∈S,∃ b∈S,a≠b) (ha : MatchingOn G S) :
    ∃ a b, Twins G a b := by
  classical
  by_cases hed : ∃ a∈S,∃ b∈S,G.Adj a b
  · obtain ⟨a,hA,b,hB,hab⟩ := hed
    refine ⟨a,b,hab.ne,?_⟩
    intro z hza hzb
    by_cases hz : z∈S
    · have h1 : ¬G.Adj z a := fun h=>hzb (ha a hA z hz b hB h.symm hab)
      have h2 : ¬G.Adj z b := fun h=>hza (ha b hB z hz a hA h.symm hab.symm)
      exact iff_of_false h1 h2
    · exact hm z hz a hA b hB
  · obtain ⟨a,hA,b,hB,hab⟩ := hs
    refine ⟨a,b,hab,?_⟩
    intro z _ _
    by_cases hz : z∈S
    · exact iff_of_false (fun h=>hed ⟨z,hz,a,hA,h⟩) (fun h=>hed ⟨z,hz,b,hB,h⟩)
    · exact hm z hz a hA b hB

theorem anti_module_twins {S : Set V} (hm : IsModule G S)
    (hs : ∃ a∈S,∃ b∈S,a≠b) (ha : AntiMatchingOn G S) :
    ∃ a b, Twins G a b := by
  classical
  by_cases hed : ∃ a∈S,∃ b∈S,a≠b ∧ ¬G.Adj a b
  · obtain ⟨a,hA,b,hB,hab,hAB⟩ := hed
    refine ⟨a,b,hab,?_⟩
    intro z hza hzb
    by_cases hz : z∈S
    · have h1 : G.Adj z a := by
        by_contra h
        exact hzb (ha a hA z hz b hB hza.symm hab (fun hh=>h hh.symm) hAB)
      have h2 : G.Adj z b := by
        by_contra h
        exact hza (ha b hB z hz a hA hzb.symm hab.symm (fun hh=>h hh.symm) (fun hh=>hAB hh.symm))
      exact iff_of_true h1 h2
    · exact hm z hz a hA b hB
  · obtain ⟨a,hA,b,hB,hab⟩ := hs
    refine ⟨a,b,hab,?_⟩
    intro z hza hzb
    by_cases hz : z∈S
    · have h1 : G.Adj z a := by by_contra h; exact hed ⟨z,hz,a,hA,hza,h⟩
      have h2 : G.Adj z b := by by_contra h; exact hed ⟨z,hz,b,hB,hzb,h⟩
      exact iff_of_true h1 h2
    · exact hm z hz a hA b hB

theorem no_blocks_iff [Finite V] :
    IsEmpty (Block G) ↔ (¬∃ a b,Twins G a b) ∧ (¬∃ S,IsModule G S ∧ PathFourOn G S) := by
  classical
  constructor
  · intro he
    constructor
    · rintro ⟨a,b,ht⟩
      obtain ⟨S,hs,_⟩ := exists_maximal_block G (twins_admissible G ht)
      exact he.false ⟨S,hs⟩
    · rintro ⟨S,hm,hp⟩
      obtain ⟨a,b,c,d,hab,hac,had,hbc,hbd,hcd,hset,h1,h2,h3,h4,h5,h6⟩ := hp
      have hsize : ∃ a∈S,∃ b∈S,a≠b := ⟨a,by rw [hset];simp,b,by rw [hset];simp,hab⟩
      obtain ⟨T,ht,_⟩ := exists_maximal_block G ⟨hm,hsize,Or.inr (Or.inr ⟨a,b,c,d,hab,hac,had,hbc,hbd,hcd,hset,h1,h2,h3,h4,h5,h6⟩)⟩
      exact he.false ⟨T,ht⟩
  · rintro ⟨hn,hp⟩
    refine ⟨fun S=>?_⟩
    obtain ⟨hm,hs,hcl⟩ := S.property.1
    rcases hcl with hc|hc|hc
    · exact hn (matching_module_twins G hm hs hc)
    · exact hn (anti_module_twins G hm hs hc)
    · exact hp ⟨S.val,hm,hc⟩

end ConnectedTriple

#print axioms ConnectedTriple.Twins
#print axioms ConnectedTriple.twins_admissible
#print axioms ConnectedTriple.matching_module_twins
#print axioms ConnectedTriple.anti_module_twins
#print axioms ConnectedTriple.no_blocks_iff
