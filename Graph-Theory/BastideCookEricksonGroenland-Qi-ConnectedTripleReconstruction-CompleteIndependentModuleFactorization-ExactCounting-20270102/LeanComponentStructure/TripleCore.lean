import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected
import Mathlib.Combinatorics.SimpleGraph.Finite
import Mathlib.Tactic

noncomputable section
namespace ConnectedTriple
open SimpleGraph
variable {V : Type*}

def Triple (G : SimpleGraph V) (a b c : V) : Prop :=
  (G.Adj a b ∧ G.Adj a c) ∨ (G.Adj a b ∧ G.Adj b c) ∨ (G.Adj a c ∧ G.Adj b c)

def SameTriple (G H : SimpleGraph V) : Prop :=
  ∀ a b c : V, a≠b → a≠c → b≠c → (Triple G a b c ↔ Triple H a b c)

def Diff (G H : SimpleGraph V) : SimpleGraph V where
  Adj a b := ¬(G.Adj a b ↔ H.Adj a b)
  symm := by
    intro a b
    change (¬(G.Adj a b ↔ H.Adj a b)) → ¬(G.Adj b a ↔ H.Adj b a)
    rw [G.adj_comm b a,H.adj_comm b a]
    exact id
  loopless := ⟨fun a=>by simp⟩

@[simp] theorem diff_adj (G H : SimpleGraph V) (a b : V) :
    (Diff G H).Adj a b ↔ ¬(G.Adj a b ↔ H.Adj a b) := Iff.rfl

theorem unchanged (G H : SimpleGraph V) {a b : V} (h : ¬(Diff G H).Adj a b) :
    G.Adj a b ↔ H.Adj a b := by
  classical
  simpa [Diff] using h

theorem two_changes_alternate (G H : SimpleGraph V) (h : SameTriple G H) {a b c : V}
    (hab : (Diff G H).Adj a b) (hac : (Diff G H).Adj a c) (hbc : b≠c) :
    (G.Adj a b ↔ ¬G.Adj a c) := by
  classical
  have hh := h a b c hab.ne hac.ne hbc
  unfold Triple at hh
  rw [diff_adj] at hab hac
  tauto

theorem at_most_two (G H : SimpleGraph V) (h : SameTriple G H) {a b c d : V}
    (hab : (Diff G H).Adj a b) (hac : (Diff G H).Adj a c) (had : (Diff G H).Adj a d) :
    b=c ∨ b=d ∨ c=d := by
  classical
  by_contra hh
  push Not at hh
  have hbc := two_changes_alternate G H h hab hac hh.1
  have hbd := two_changes_alternate G H h hab had hh.2.1
  have hcd := two_changes_alternate G H h hac had hh.2.2
  tauto

theorem no_diff_triangle (G H : SimpleGraph V) (h : SameTriple G H) {a b c : V}
    (hab : (Diff G H).Adj a b) (hac : (Diff G H).Adj a c) (hbc : (Diff G H).Adj b c) :
    False := by
  classical
  have ha := two_changes_alternate G H h hab hac hbc.ne
  have hb := two_changes_alternate G H h hab.symm hbc hac.ne
  have hc := two_changes_alternate G H h hac.symm hbc.symm hab.ne
  rw [G.adj_comm b a] at hb
  rw [G.adj_comm c a,G.adj_comm c b] at hc
  tauto

theorem change_uniform (G H : SimpleGraph V) (h : SameTriple G H) {a b z : V}
    (hab : (Diff G H).Adj a b) (hza : ¬(Diff G H).Adj z a) (hzb : ¬(Diff G H).Adj z b)
    (hza' : z≠a) (hzb' : z≠b) :
    G.Adj z a ↔ G.Adj z b := by
  classical
  have hh := h z a b hza' hzb' hab.ne
  unfold Triple at hh
  have ha := unchanged G H hza
  have hb := unchanged G H hzb
  rw [diff_adj] at hab
  tauto

def IsModule (G : SimpleGraph V) (M : Set V) : Prop :=
  ∀ z∉M,∀ a∈M,∀ b∈M,G.Adj z a ↔ G.Adj z b

def component (D : SimpleGraph V) (x : V) : Set V := {y|D.Reachable x y}

theorem component_module (G H : SimpleGraph V) (h : SameTriple G H) (x : V) :
    IsModule G (component (Diff G H) x) := by
  intro z hz a ha b hb
  have hr : (Diff G H).Reachable a b := ha.symm.trans hb
  have hg (u : V) (hu : (Diff G H).Reachable a u) :
      G.Adj z a ↔ G.Adj z u := by
    have ht := (SimpleGraph.reachable_iff_reflTransGen (G:=Diff G H) _ _).mp hu
    induction ht with
    | refl => rfl
    | @tail u v huv had ih =>
      have hu' : (Diff G H).Reachable x u := ha.trans ((SimpleGraph.reachable_iff_reflTransGen (G:=Diff G H) _ _).mpr huv)
      have hv' := hu'.trans had.reachable
      have hzu : ¬(Diff G H).Adj z u := fun hzu=>hz (hu'.trans hzu.symm.reachable)
      have hzv : ¬(Diff G H).Adj z v := fun hzv=>hz (hv'.trans hzv.symm.reachable)
      have hzne : z≠u := fun he=>hz (he ▸ hu')
      have hzvne : z≠v := fun he=>hz (he ▸ hv')
      exact (ih ((SimpleGraph.reachable_iff_reflTransGen (G:=Diff G H) _ _).mpr huv)).trans (change_uniform G H h had hzu hzv hzne hzvne)
  exact hg b hr

end ConnectedTriple

#print axioms ConnectedTriple.Triple
#print axioms ConnectedTriple.SameTriple
#print axioms ConnectedTriple.Diff
#print axioms ConnectedTriple.diff_adj
#print axioms ConnectedTriple.unchanged
#print axioms ConnectedTriple.two_changes_alternate
#print axioms ConnectedTriple.at_most_two
#print axioms ConnectedTriple.no_diff_triangle
#print axioms ConnectedTriple.change_uniform
#print axioms ConnectedTriple.IsModule
#print axioms ConnectedTriple.component
#print axioms ConnectedTriple.component_module
