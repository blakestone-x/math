import TripleWedge

noncomputable section

namespace ConnectedTriple
open SimpleGraph
variable {V : Type*} (G H : SimpleGraph V)
local notation "D" => Diff G H

def MatchingOn (S : Set V) : Prop :=
  ∀ x∈S,∀ y∈S,∀ z∈S,G.Adj x y → G.Adj x z → y=z

def AntiMatchingOn (S : Set V) : Prop :=
  ∀ x∈S,∀ y∈S,∀ z∈S,x≠y → x≠z → ¬G.Adj x y → ¬G.Adj x z → y=z

def PathFourOn (S : Set V) : Prop :=
  ∃ a b c d : V, a≠b ∧ a≠c ∧ a≠d ∧ b≠c ∧ b≠d ∧ c≠d ∧
    S={a,b,c,d} ∧ G.Adj a b ∧ G.Adj b c ∧ G.Adj c d ∧
    ¬G.Adj a c ∧ ¬G.Adj a d ∧ ¬G.Adj b d

def Admissible (S : Set V) : Prop :=
  IsModule G S ∧ (∃ a∈S,∃ b∈S,a≠b) ∧
    (MatchingOn G S ∨ AntiMatchingOn G S ∨ PathFourOn G S)

theorem unchanged_const (h : SameTriple G H) {x a b c : V}
    (ha : a∈component D x) (hw : Wedge G H a b c)
    (hn : NoFour G H (component D x)) {u v : V} (hu : u∈component D x)
    (hv : v∈component D x) (hne : u≠v) (huv : ¬(Diff G H).Adj u v) :
    G.Adj u v ↔ G.Adj a c := by
  obtain ⟨w⟩ := hu.symm.trans hv
  obtain ⟨r,s,hw',hr,he⟩ := unchanged_to_wedge G H h w hne huv
  have hr' : r∈component D x := hu.trans hr
  exact he.trans ((edgeLabel_wedge_left G H h hr' hw' hn).symm.trans
    (component_edgeLabel_const G H h ha hw hn hr' hw'.1))

theorem nofour_matching_or_anti (h : SameTriple G H) (x : V)
    (hn : NoFour G H (component D x)) :
    MatchingOn G (component D x) ∨ AntiMatchingOn G (component D x) := by
  classical
  by_cases he : ∃ a∈component D x,∃ b c, Wedge G H a b c
  · obtain ⟨a,ha,b,c,hw⟩ := he
    by_cases hb : G.Adj a c
    · right
      intro u hu v hv w hw' huv huw hg1 hg2
      by_contra hne
      have hD1 : (Diff G H).Adj u v := by
        by_contra hd
        exact hg1 ((unchanged_const G H h ha hw hn hu hv huv hd).mpr hb)
      have hD2 : (Diff G H).Adj u w := by
        by_contra hd
        exact hg2 ((unchanged_const G H h ha hw hn hu hw' huw hd).mpr hb)
      have halt := two_changes_alternate G H h hD1 hD2 hne
      tauto
    · left
      intro u hu v hv w hw' hg1 hg2
      by_contra hne
      have hD1 : (Diff G H).Adj u v := by
        by_contra hd
        exact hb ((unchanged_const G H h ha hw hn hu hv hg1.ne hd).mp hg1)
      have hD2 : (Diff G H).Adj u w := by
        by_contra hd
        exact hb ((unchanged_const G H h ha hw hn hu hw' hg2.ne hd).mp hg2)
      have halt := two_changes_alternate G H h hD1 hD2 hne
      tauto
  · left
    intro u hu v hv w hw hg1 hg2
    by_contra hne
    have hD1 : (Diff G H).Adj u v := by
      by_contra hd
      obtain ⟨w'⟩ := hu.symm.trans hv
      obtain ⟨r,s,hwr,hr,_⟩ := unchanged_to_wedge G H h w' hg1.ne hd
      exact he ⟨r,hu.trans hr,s,v,hwr⟩
    have hD2 : (Diff G H).Adj u w := by
      by_contra hd
      obtain ⟨w'⟩ := hu.symm.trans hw
      obtain ⟨r,s,hwr,hr,_⟩ := unchanged_to_wedge G H h w' hg2.ne hd
      exact he ⟨r,hu.trans hr,s,w,hwr⟩
    exact he ⟨v,hv,u,w,⟨hD1.symm,hD2,hne⟩⟩

theorem four_component_set (h : SameTriple G H) {x a b c d : V}
    (ha : a∈component D x) (hw : FourCycle G H a b c d) :
    component D x={a,b,c,d} := by
  rcases hw with ⟨hab,hbc,hcd,hda,hac,hbd⟩
  have hb : b∈component D x := ha.trans hab.reachable
  have hc : c∈component D x := hb.trans hbc.reachable
  have hd : d∈component D x := hc.trans hcd.reachable
  have hclosed (u v : V) (hu : u∈({a,b,c,d}:Set V)) (huv : (Diff G H).Adj u v) :
      v∈({a,b,c,d}:Set V) := by
    simp only [Set.mem_insert_iff,Set.mem_singleton_iff] at hu ⊢
    rcases hu with rfl|rfl|rfl|rfl
    · rcases at_most_two G H h hab hda.symm huv with h|h|h
      · exact (hbd h).elim
      · exact Or.inr (Or.inl h.symm)
      · exact Or.inr (Or.inr (Or.inr h.symm))
    · rcases at_most_two G H h hab.symm hbc huv with h|h|h
      · exact (hac h).elim
      · exact Or.inl h.symm
      · exact Or.inr (Or.inr (Or.inl h.symm))
    · rcases at_most_two G H h hbc.symm hcd huv with h|h|h
      · exact (hbd h).elim
      · exact Or.inr (Or.inl h.symm)
      · exact Or.inr (Or.inr (Or.inr h.symm))
    · rcases at_most_two G H h hcd.symm hda huv with h|h|h
      · exact (hac h.symm).elim
      · exact Or.inr (Or.inr (Or.inl h.symm))
      · exact Or.inl h.symm
  apply Set.Subset.antisymm
  · intro v hv
    have hr := (SimpleGraph.reachable_iff_reflTransGen (G:=D) a v).mp (ha.symm.trans hv)
    clear hv
    induction hr with
    | refl => simp
    | tail _ hp ih => exact hclosed _ _ ih hp
  · intro v hv
    simp only [Set.mem_insert_iff,Set.mem_singleton_iff] at hv
    rcases hv with rfl|rfl|rfl|rfl
    · exact ha
    · exact hb
    · exact hc
    · exact hd

end ConnectedTriple

#print axioms ConnectedTriple.MatchingOn
#print axioms ConnectedTriple.AntiMatchingOn
#print axioms ConnectedTriple.PathFourOn
#print axioms ConnectedTriple.Admissible
#print axioms ConnectedTriple.unchanged_const
#print axioms ConnectedTriple.nofour_matching_or_anti
#print axioms ConnectedTriple.four_component_set
