import TripleCounts

noncomputable section

namespace ConnectedTriple
open SimpleGraph
variable {V : Type*}

def pairEdge (a b x y : V) : Prop := (x=a ∧ y=b) ∨ (x=b ∧ y=a)

def orderedPath (a b c d : V) : SimpleGraph V where
  Adj x y := x≠y ∧ (pairEdge a b x y ∨ pairEdge b c x y ∨ pairEdge c d x y)
  symm := by
    intro x y
    change (x≠y ∧ _) → (y≠x ∧ _)
    unfold pairEdge
    intro h
    exact ⟨h.1.symm,by tauto⟩
  loopless := ⟨fun _ h=>h.1 rfl⟩

theorem path_bits_graph {a b c d : V} (G : SimpleGraph V)
    (hall : ∀ x : V, x=a ∨ x=b ∨ x=c ∨ x=d)
    (hab : a≠b) (hac : a≠c) (had : a≠d) (hbc : b≠c) (hbd : b≠d) (hcd : c≠d)
    (h1 : G.Adj a b) (h2 : G.Adj b c) (h3 : G.Adj c d)
    (h4 : ¬G.Adj a c) (h5 : ¬G.Adj a d) (h6 : ¬G.Adj b d) :
    G = orderedPath a b c d := by
  ext x y
  have hx := hall x
  have hy := hall y
  change G.Adj x y ↔ x≠y ∧ (pairEdge a b x y ∨ pairEdge b c x y ∨ pairEdge c d x y)
  have h1r := h1.symm
  have h2r := h2.symm
  have h3r := h3.symm
  have h4r : ¬G.Adj c a := fun h=>h4 h.symm
  have h5r : ¬G.Adj d a := fun h=>h5 h.symm
  have h6r : ¬G.Adj d b := fun h=>h6 h.symm
  have hbar := hab.symm
  have hcar := hac.symm
  have hdar := had.symm
  have hcbr := hbc.symm
  have hdbr := hbd.symm
  have hdcr := hcd.symm
  rcases hx with hx|hx|hx|hx <;> subst x <;> rcases hy with hy|hy|hy|hy <;> subst y <;>
    simp_all [pairEdge]

theorem path_swap_same {a b c d : V}
    (hall : ∀ x : V, x=a ∨ x=b ∨ x=c ∨ x=d)
    (hab : a≠b) (hac : a≠c) (had : a≠d) (hbc : b≠c) (hbd : b≠d) (hcd : c≠d) :
    SameTriple (orderedPath a b c d) (orderedPath a c b d) := by
  intro x y z hxy hxz hyz
  have hx := hall x
  have hy := hall y
  have hz := hall z
  rcases hx with rfl|rfl|rfl|rfl <;> rcases hy with rfl|rfl|rfl|rfl <;> rcases hz with rfl|rfl|rfl|rfl <;>
    simp_all [Triple,orderedPath,pairEdge,Ne.symm hab,Ne.symm hac,Ne.symm had,Ne.symm hbc,Ne.symm hbd,Ne.symm hcd]

end ConnectedTriple

#print axioms ConnectedTriple.pairEdge
#print axioms ConnectedTriple.orderedPath
#print axioms ConnectedTriple.path_bits_graph
#print axioms ConnectedTriple.path_swap_same
