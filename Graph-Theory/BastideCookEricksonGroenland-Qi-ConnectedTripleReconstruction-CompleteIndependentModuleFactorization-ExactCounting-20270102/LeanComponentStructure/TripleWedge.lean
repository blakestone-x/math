import TripleCore

noncomputable section

namespace ConnectedTriple
open SimpleGraph
variable {V : Type*}
variable (G H : SimpleGraph V)
local notation "D" => Diff G H

def Wedge (a b c : V) : Prop := (Diff G H).Adj a b ∧ (Diff G H).Adj b c ∧ a≠c

def FourCycle (a b c d : V) : Prop :=
  (Diff G H).Adj a b ∧ (Diff G H).Adj b c ∧ (Diff G H).Adj c d ∧ (Diff G H).Adj d a ∧ a≠c ∧ b≠d

def NoFour (C : Set V) : Prop :=
  ∀ a∈C,∀ b∈C,∀ c∈C,∀ d∈C,¬FourCycle G H a b c d

theorem wedge_unchanged (h : SameTriple G H) {a b c : V} (hw : Wedge G H a b c) :
    ¬(Diff G H).Adj a c := fun hac=>no_diff_triangle G H h hw.1 hac hw.2.1

theorem wedge_move (h : SameTriple G H) {a b c d : V}
    (hab : (Diff G H).Adj a b) (hbc : (Diff G H).Adj b c) (hcd : (Diff G H).Adj c d)
    (hac : a≠c) (hbd : b≠d) (hn : ¬FourCycle G H a b c d) :
    G.Adj a c ↔ G.Adj b d := by
  have hadne : a≠d := by
    intro he; subst d
    exact no_diff_triangle G H h hab hcd.symm hbc
  have had : ¬(Diff G H).Adj a d := fun hh=>hn ⟨hab,hbc,hcd,hh.symm,hac,hbd⟩
  have hac' := wedge_unchanged G H h ⟨hab,hbc,hac⟩
  have hbd' := wedge_unchanged G H h ⟨hbc,hcd,hbd⟩
  have hh1 := change_uniform G H h hcd hac' had hac hadne
  have hh2 := change_uniform G H h hab (fun h=>had h.symm) (fun h=>hbd' h.symm) hadne.symm hbd.symm
  rw [G.adj_comm d a,G.adj_comm d b] at hh2
  exact hh1.trans hh2

def EdgeLabel (a b : V) : Prop :=
  (∃ z,(Diff G H).Adj a z ∧ z≠b ∧ G.Adj z b) ∨
  (∃ z,(Diff G H).Adj b z ∧ z≠a ∧ G.Adj a z)

theorem edgeLabel_symm (a b : V) : EdgeLabel G H a b ↔ EdgeLabel G H b a := by
  unfold EdgeLabel
  constructor
  · rintro (⟨z,hz,hne,hG⟩|⟨z,hz,hne,hG⟩)
    · exact Or.inr ⟨z,hz,hne,hG.symm⟩
    · exact Or.inl ⟨z,hz,hne,hG.symm⟩
  · rintro (⟨z,hz,hne,hG⟩|⟨z,hz,hne,hG⟩)
    · exact Or.inr ⟨z,hz,hne,hG.symm⟩
    · exact Or.inl ⟨z,hz,hne,hG.symm⟩

theorem edgeLabel_wedge_left (h : SameTriple G H) {x a b c : V}
    (ha : a∈component D x) (hw : Wedge G H a b c)
    (hn : NoFour G H (component D x)) :
    EdgeLabel G H a b ↔ G.Adj a c := by
  have hb : b∈component D x := ha.trans hw.1.reachable
  have hc : c∈component D x := hb.trans hw.2.1.reachable
  constructor
  · rintro (⟨z,hz,hzne,hG⟩|⟨z,hz,hzne,hG⟩)
    · have hz' : z∈component D x := ha.trans hz.reachable
      exact (wedge_move G H h hz.symm hw.1 hw.2.1 hzne hw.2.2
        (hn z hz' a ha b hb c hc)).mp hG
    · have hs := at_most_two G H h hw.1.symm hw.2.1 hz
      rcases hs with he|he|he
      · exact (hw.2.2 he).elim
      · exact (hzne he.symm).elim
      · simpa [← he] using hG
  · intro hg
    exact Or.inr ⟨c,hw.2.1,hw.2.2.symm,hg⟩

theorem edgeLabel_wedge_right (h : SameTriple G H) {x a b c : V}
    (ha : a∈component D x) (hw : Wedge G H a b c)
    (hn : NoFour G H (component D x)) :
    EdgeLabel G H b c ↔ G.Adj a c := by
  have hc : c∈component D x := ha.trans (hw.1.reachable.trans hw.2.1.reachable)
  rw [edgeLabel_symm G H b c,edgeLabel_wedge_left G H h hc ⟨hw.2.1.symm,hw.1.symm,hw.2.2.symm⟩ hn,G.adj_comm]

theorem component_edgeLabel_const (h : SameTriple G H) {x a b c : V}
    (ha : a∈component D x) (hw : Wedge G H a b c)
    (hn : NoFour G H (component D x)) {v u : V}
    (hv : v∈component D x) (hvu : (Diff G H).Adj v u) :
    EdgeLabel G H v u ↔ G.Adj a c := by
  have hb : b∈component D x := ha.trans hw.1.reachable
  have hbase (z : V) (hz : (Diff G H).Adj b z) : EdgeLabel G H b z ↔ G.Adj a c := by
    have ht := at_most_two G H h hw.1.symm hw.2.1 hz
    rcases ht with hEq|hEq|hEq
    · exact (hw.2.2 hEq).elim
    · subst z
      rw [edgeLabel_symm G H b a]
      exact edgeLabel_wedge_left G H h ha hw hn
    · subst z
      exact edgeLabel_wedge_right G H h ha hw hn
  have hp := (SimpleGraph.reachable_iff_reflTransGen (G:=D) b v).mp (hb.symm.trans hv)
  have hprop : ∀ u,(Diff G H).Adj v u → (EdgeLabel G H v u ↔ G.Adj a c) := by
    clear hv hvu u
    induction hp with
    | refl => exact hbase
    | @tail p q hp hpq ih =>
      have hpC : p∈component D x := hb.trans ((SimpleGraph.reachable_iff_reflTransGen (G:=D) b p).mpr hp)
      intro z hqz
      by_cases hz : z=p
      · subst z; rw [edgeLabel_symm G H q p]; exact ih q hpq
      · have hw' : Wedge G H p q z := ⟨hpq,hqz,fun hh=>hz hh.symm⟩
        exact (edgeLabel_wedge_right G H h hpC hw' hn).trans
          ((edgeLabel_wedge_left G H h hpC hw' hn).symm.trans (ih q hpq))
  exact hprop u hvu

theorem unchanged_to_wedge (h : SameTriple G H) {a c : V}
    (w : (Diff G H).Walk a c) (hne : a≠c) (ha : ¬(Diff G H).Adj a c) :
    ∃ u v, Wedge G H u v c ∧ (Diff G H).Reachable a u ∧ (G.Adj a c ↔ G.Adj u c) := by
  induction w with
  | nil => exact (hne rfl).elim
  | @cons a b c hab w ih =>
    have hbcne : b≠c := fun he=>ha (he ▸ hab)
    by_cases hbc : (Diff G H).Adj b c
    · exact ⟨a,b,⟨hab,hbc,hne⟩,Reachable.rfl,Iff.rfl⟩
    · obtain ⟨u,v,hw,hu,he⟩ := ih hbcne hbc
      have he' := change_uniform G H h hab (fun hh=>ha hh.symm) (fun hh=>hbc hh.symm) hne.symm hbcne.symm
      rw [G.adj_comm c a,G.adj_comm c b] at he'
      exact ⟨u,v,hw,hab.reachable.trans hu,he'.trans he⟩

end ConnectedTriple

#print axioms ConnectedTriple.Wedge
#print axioms ConnectedTriple.FourCycle
#print axioms ConnectedTriple.NoFour
#print axioms ConnectedTriple.wedge_unchanged
#print axioms ConnectedTriple.wedge_move
#print axioms ConnectedTriple.EdgeLabel
#print axioms ConnectedTriple.edgeLabel_symm
#print axioms ConnectedTriple.edgeLabel_wedge_left
#print axioms ConnectedTriple.edgeLabel_wedge_right
#print axioms ConnectedTriple.component_edgeLabel_const
#print axioms ConnectedTriple.unchanged_to_wedge
