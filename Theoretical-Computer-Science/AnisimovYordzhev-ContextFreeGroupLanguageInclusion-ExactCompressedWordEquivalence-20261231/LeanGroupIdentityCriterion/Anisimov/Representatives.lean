import Benso.Derivations
open Benso
namespace Anisimov
universe u v
variable {V : Type u} {T : Type v}
noncomputable section
def productive (P : Grammar V T) (A : V) : Prop :=
  ∃ t : Tree V T, symbol t = Sum.inl A ∧ valid P t
def useful (P : Grammar V T) (S A : V) : Prop :=
  productive P A ∧ ∃ c : Context V T, validContext P c ∧ outer c = S ∧ inner c = A
def representative (P : Grammar V T) (A : V) : Tree V T := by
  classical
  exact if h : productive P A then Classical.choose h else .node A []
theorem representative_symbol (P : Grammar V T) (A : V) : symbol (representative P A) = Sum.inl A := by
  classical
  unfold representative
  split
  · exact (Classical.choose_spec ‹productive P A›).1
  · rfl
theorem representative_valid (P : Grammar V T) (A : V) (h : productive P A) :
    valid P (representative P A) := by
  classical
  unfold representative
  rw [dif_pos h]
  exact (Classical.choose_spec h).2
def repWord (P : Grammar V T) (A : V) : List T := yield (representative P A)
def repSymbol (P : Grammar V T) : V ⊕ T → Tree V T
  | .inl A => representative P A
  | .inr a => .leaf a
theorem repSymbol_symbol (P : Grammar V T) (b : V ⊕ T) : symbol (repSymbol P b) = b := by
  cases b with
  | inl A => exact representative_symbol P A
  | inr a => rfl
def rhsProductive (P : Grammar V T) (rhs : List (V ⊕ T)) : Prop :=
  ∀ A, Sum.inl A ∈ rhs → productive P A
def rhsWord (P : Grammar V T) (rhs : List (V ⊕ T)) : List T :=
  rhs.flatMap (yield ∘ repSymbol P)
theorem rhs_tree (P : Grammar V T) (A : V) (rhs : List (V ⊕ T))
    (hp : P A rhs) (hprod : rhsProductive P rhs) :
    ∃ t : Tree V T, symbol t = Sum.inl A ∧ valid P t ∧ yield t = rhsWord P rhs := by
  refine ⟨.node A (rhs.map (repSymbol P)),rfl,?_,?_⟩
  · apply (valid_node P A _).2
    refine ⟨?_,?_⟩
    · simpa [List.map_map,Function.comp_def,repSymbol_symbol] using hp
    · intro t ht
      obtain ⟨b,hb,rfl⟩ := List.mem_map.1 ht
      cases b with
      | inl B => exact representative_valid P B (hprod B hb)
      | inr a => exact valid_leaf P a
  · simp [rhsWord,List.flatMap_map,Function.comp_def]
theorem useful_start (P : Grammar V T) (S : V) (h : productive P S) : useful P S S :=
  ⟨h,.hole S,trivial,rfl,rfl⟩
def chosenContext (P : Grammar V T) (S A : V) : Context V T := by
  classical
  exact if h : useful P S A then Classical.choose h.2 else .hole A
theorem chosenContext_spec (P : Grammar V T) (S A : V) (h : useful P S A) :
    validContext P (chosenContext P S A) ∧ outer (chosenContext P S A) = S ∧ inner (chosenContext P S A) = A := by
  classical
  unfold chosenContext
  rw [dif_pos h]
  exact Classical.choose_spec h.2
def wrapWord (P : Grammar V T) (S A : V) (w : List T) : List T :=
  leftYield (chosenContext P S A) ++ w ++ rightYield (chosenContext P S A)
theorem wrapped_accepted (P : Grammar V T) (S A : V) (h : useful P S A)
    (t : Tree V T) (hs : symbol t = Sum.inl A) (ht : valid P t) :
    wrapWord P S A (yield t) ∈ language P S := by
  obtain ⟨hc,ho,hi⟩ := chosenContext_spec P S A h
  let c := chosenContext P S A
  have hs' : symbol t = Sum.inl (inner c) := by simpa [c,hi] using hs
  refine ⟨plug c t,?_,plug_valid P c t ht hs' hc,?_⟩
  · rw [plug_symbol c t hs']; congr 1
  · exact plug_yield c t
theorem child_useful (P : Grammar V T) (S A B : V) (ts : List (Tree V T))
    (h : useful P S A) (hv : valid P (.node A ts)) (t : Tree V T) (ht : t ∈ ts)
    (hs : symbol t = Sum.inl B) : useful P S B := by
  have hvt := (valid_node P A ts).1 hv
  obtain ⟨l,r,hr⟩ := List.mem_iff_append.1 ht
  let d : Context V T := .branch A l (.hole B) r
  have hd : validContext P d := by
    refine ⟨?_,?_,trivial,?_⟩
    · simpa [hr,hs,d,outer] using hvt.1
    · intro x hx; exact hvt.2 x (by simp [hr,hx])
    · intro x hx; exact hvt.2 x (by simp [hr,hx])
  obtain ⟨hc,ho,hi⟩ := chosenContext_spec P S A h
  let c := chosenContext P S A
  have he : inner c = outer d := hi
  refine ⟨⟨t,hs,hvt.2 t ht⟩,compose c d, compose_valid P c d he hc hd,?_,?_⟩
  · exact (compose_outer c d he).trans ho
  · exact compose_inner c d
theorem productive_rhs_of_tree (P : Grammar V T) (A : V) (ts : List (Tree V T))
    (hv : valid P (.node A ts)) : rhsProductive P (ts.map symbol) := by
  intro B hB
  obtain ⟨t,ht,hs⟩ := List.mem_map.1 hB
  exact ⟨t,hs,(valid_node P A ts).1 hv |>.2 t ht⟩
end
end Anisimov

#print axioms Anisimov.productive
#print axioms Anisimov.useful
#print axioms Anisimov.representative
#print axioms Anisimov.representative_symbol
#print axioms Anisimov.representative_valid
#print axioms Anisimov.repWord
#print axioms Anisimov.repSymbol
#print axioms Anisimov.repSymbol_symbol
#print axioms Anisimov.rhsProductive
#print axioms Anisimov.rhsWord
#print axioms Anisimov.rhs_tree
#print axioms Anisimov.useful_start
#print axioms Anisimov.chosenContext
#print axioms Anisimov.chosenContext_spec
#print axioms Anisimov.wrapWord
#print axioms Anisimov.wrapped_accepted
#print axioms Anisimov.child_useful
#print axioms Anisimov.productive_rhs_of_tree
