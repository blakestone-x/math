import Anisimov.Acyclic
open Benso
namespace Anisimov
universe u v
variable {V : Type u} {T : Type v}
noncomputable section
def depEdge (P : Grammar V T) (A B : V) : Prop :=
  ∃ rhs, P A rhs ∧ rhsProductive P rhs ∧ Sum.inl B ∈ rhs
abbrev depReach (P : Grammar V T) := Relation.ReflTransGen (depEdge P)
theorem edge_context (P : Grammar V T) (A B : V) (h : depEdge P A B) :
    ∃ c : Context V T, validContext P c ∧ outer c = A ∧ inner c = B := by
  obtain ⟨rhs,hp,hpr,hm⟩ := h
  obtain ⟨l,r,rfl⟩ := List.mem_iff_append.1 hm
  let ls := l.map (repSymbol P)
  let rs := r.map (repSymbol P)
  have hls : ls.map symbol = l := by simp [ls,List.map_map,Function.comp_def,repSymbol_symbol]
  have hrs : rs.map symbol = r := by simp [rs,List.map_map,Function.comp_def,repSymbol_symbol]
  refine ⟨.branch A ls (.hole B) rs,?_,rfl,rfl⟩
  refine ⟨by simpa [outer,hls,hrs] using hp,?_,trivial,?_⟩
  · intro t ht
    obtain ⟨b,hb,rfl⟩ := List.mem_map.1 ht
    cases b with
    | inl C => exact representative_valid P C (hpr C (by simp [hb]))
    | inr a => exact valid_leaf P a
  · intro t ht
    obtain ⟨b,hb,rfl⟩ := List.mem_map.1 ht
    cases b with
    | inl C => exact representative_valid P C (hpr C (by simp [hb]))
    | inr a => exact valid_leaf P a
theorem reachable_context (P : Grammar V T) (A B : V) (h : depReach P A B) :
    ∃ c : Context V T, validContext P c ∧ outer c = A ∧ inner c = B := by
  induction h with
  | refl => exact ⟨.hole A,trivial,rfl,rfl⟩
  | tail h hstep ih =>
    obtain ⟨c,hc,ho,hi⟩ := ih
    obtain ⟨d,hd,ho',hi'⟩ := edge_context P _ _ hstep
    have he := hi.trans ho'.symm
    exact ⟨compose c d,compose_valid P c d he hc hd,(compose_outer c d he).trans ho,(compose_inner c d).trans hi'⟩
theorem context_reachable (P : Grammar V T) (c : Context V T) (hc : validContext P c)
    (hp : productive P (inner c)) : depReach P (outer c) (inner c) := by
  induction c with
  | hole A => exact Relation.ReflTransGen.refl
  | branch A l c r ih =>
    rcases hc with ⟨hprod,hl,hc,hr⟩
    have hinner : productive P (outer c) := by
      obtain ⟨t,hs,hv⟩ := hp
      exact ⟨plug c t,plug_symbol c t hs,plug_valid P c t hv hs hc⟩
    have hedge : depEdge P A (outer c) := by
      refine ⟨l.map symbol ++ Sum.inl (outer c) :: r.map symbol,hprod,?_,by simp⟩
      intro B hB
      simp only [List.mem_append,List.mem_cons] at hB
      rcases hB with hB | he | hB
      · obtain ⟨t,ht,hs⟩ := List.mem_map.1 hB
        exact ⟨t,hs,hl t ht⟩
      · have he' : B = outer c := Sum.inl.inj he
        exact he' ▸ hinner
      · obtain ⟨t,ht,hs⟩ := List.mem_map.1 hB
        exact ⟨t,hs,hr t ht⟩
    exact (Relation.ReflTransGen.single hedge).trans (ih hc hp)
theorem useful_iff_productive_reachable (P : Grammar V T) (S A : V) :
    useful P S A ↔ productive P A ∧ depReach P S A := by
  constructor
  · rintro ⟨hp,c,hc,ho,hi⟩
    refine ⟨hp,?_⟩
    have hr := context_reachable P c hc (show productive P (inner c) from hi ▸ hp)
    rwa [ho,hi] at hr
  · rintro ⟨hp,hr⟩
    exact ⟨hp,reachable_context P S A hr⟩
end
end Anisimov

#print axioms Anisimov.depEdge
#print axioms Anisimov.depReach
#print axioms Anisimov.edge_context
#print axioms Anisimov.reachable_context
#print axioms Anisimov.context_reachable
#print axioms Anisimov.useful_iff_productive_reachable
