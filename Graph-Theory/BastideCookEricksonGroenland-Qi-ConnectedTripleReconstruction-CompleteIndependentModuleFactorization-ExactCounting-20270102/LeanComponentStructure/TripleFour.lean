import TripleClass

noncomputable section

namespace ConnectedTriple
open SimpleGraph
variable {V : Type*} (G H : SimpleGraph V)
local notation "D" => Diff G H

theorem four_class_positive (h : SameTriple G H) {a b c d : V}
    (hw : FourCycle G H a b c d) (habG : G.Adj a b) :
    MatchingOn G {a,b,c,d} ∨ AntiMatchingOn G {a,b,c,d} ∨ PathFourOn G {a,b,c,d} := by
  classical
  rcases hw with ⟨hab,hbc,hcd,hda,hac,hbd⟩
  have hbcG : ¬G.Adj b c := by
    have hh := two_changes_alternate G H h hab.symm hbc hac
    rw [G.adj_comm b a] at hh
    exact hh.mp habG
  have hcdG : G.Adj c d := by
    have hh := two_changes_alternate G H h hbc.symm hcd hbd
    rw [G.adj_comm c b] at hh
    tauto
  have hdaG : ¬G.Adj d a := by
    have hh := two_changes_alternate G H h hcd.symm hda hac.symm
    rw [G.adj_comm d c] at hh
    exact hh.mp hcdG
  by_cases hacG : G.Adj a c <;> by_cases hbdG : G.Adj b d
  · right; left
    intro x hx y hy z hz hxy hxz hG1 hG2
    simp only [Set.mem_insert_iff,Set.mem_singleton_iff] at hx hy hz
    rcases hx with hx|hx|hx|hx <;> subst x <;>
      rcases hy with hy|hy|hy|hy <;> subst y <;>
      rcases hz with hz|hz|hz|hz <;> subst z <;>
      simp_all only [G.adj_comm b a,G.adj_comm c a,G.adj_comm a d,G.adj_comm c b,G.adj_comm d b,G.adj_comm d c]
    all_goals contradiction
  · right; right
    refine ⟨b,a,c,d,hab.ne.symm,hbc.ne,hbd,hac,hda.ne.symm,hcd.ne,?_ ,habG.symm,hacG,hcdG,hbcG,hbdG,(fun hh=>hdaG hh.symm)⟩
    ext x; simp only [Set.mem_insert_iff,Set.mem_singleton_iff]; tauto
  · right; right
    refine ⟨a,b,d,c,hab.ne,hda.ne.symm,hac,hbd,hbc.ne,hcd.ne.symm,?_,habG,hbdG,hcdG.symm,(fun hh=>hdaG hh.symm),hacG,hbcG⟩
    ext x; simp [or_comm]
  · left
    intro x hx y hy z hz hG1 hG2
    simp only [Set.mem_insert_iff,Set.mem_singleton_iff] at hx hy hz
    rcases hx with hx|hx|hx|hx <;> subst x <;>
      rcases hy with hy|hy|hy|hy <;> subst y <;>
      rcases hz with hz|hz|hz|hz <;> subst z <;>
      simp_all [G.adj_comm b a,G.adj_comm c a,G.adj_comm a d,G.adj_comm c b,G.adj_comm d b,G.adj_comm d c]

theorem four_class (h : SameTriple G H) {a b c d : V}
    (hw : FourCycle G H a b c d) :
    MatchingOn G {a,b,c,d} ∨ AntiMatchingOn G {a,b,c,d} ∨ PathFourOn G {a,b,c,d} := by
  classical
  by_cases habG : G.Adj a b
  · exact four_class_positive G H h hw habG
  · have hb : G.Adj b c := by
      have hh := two_changes_alternate G H h hw.1.symm hw.2.1 hw.2.2.2.2.1
      rw [G.adj_comm b a] at hh
      tauto
    have hrot : FourCycle G H b c d a :=
      ⟨hw.2.1,hw.2.2.1,hw.2.2.2.1,hw.1,hw.2.2.2.2.2,hw.2.2.2.2.1.symm⟩
    have hr := four_class_positive G H h hrot hb
    have he : ({b,c,d,a}:Set V)={a,b,c,d} := by ext x; simp only [Set.mem_insert_iff,Set.mem_singleton_iff]; tauto
    rwa [he] at hr

theorem component_classification (h : SameTriple G H) (x : V) :
    MatchingOn G (component D x) ∨ AntiMatchingOn G (component D x) ∨ PathFourOn G (component D x) := by
  classical
  by_cases hn : NoFour G H (component D x)
  · rcases nofour_matching_or_anti G H h x hn with hh|hh
    · exact Or.inl hh
    · exact Or.inr (Or.inl hh)
  · unfold NoFour at hn
    push Not at hn
    obtain ⟨a,ha,b,hb,c,hc,d,hd,hw⟩ := hn
    rw [four_component_set G H h ha hw]
    exact four_class G H h hw

theorem changed_in_admissible (h : SameTriple G H) {u v : V} (huv : (Diff G H).Adj u v) :
    ∃ S : Set V, Admissible G S ∧ u∈S ∧ v∈S := by
  refine ⟨component D u,⟨component_module G H h u,⟨u,Reachable.rfl,v,huv.reachable,huv.ne⟩,component_classification G H h u⟩,Reachable.rfl,huv.reachable⟩

end ConnectedTriple

#print axioms ConnectedTriple.four_class_positive
#print axioms ConnectedTriple.four_class
#print axioms ConnectedTriple.component_classification
#print axioms ConnectedTriple.changed_in_admissible
