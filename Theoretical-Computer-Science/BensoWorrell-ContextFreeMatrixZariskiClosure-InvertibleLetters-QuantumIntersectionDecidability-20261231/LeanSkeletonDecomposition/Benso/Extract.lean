import Benso.Contexts
namespace Benso
universe u v
variable {V : Type u} {T : Type v}
theorem labels_child (A : V) (ts : List (Tree V T)) {t : Tree V T} (ht : t ∈ ts) :
    ∀ B ∈ labels t, B ∈ labels (Tree.node A ts) := by
  intro B hB
  simp only [labels_node,List.mem_cons,List.mem_flatMap]
  exact Or.inr ⟨t,ht,hB⟩
theorem find_deep (P : Grammar V T) (A : V) (t : Tree V T) (ht : valid P t) (hA : A ∈ labels t) :
    ∃ (c : Context V T) (ts : List (Tree V T)),
      t = plug c (.node A ts) ∧ symbol t = Sum.inl (outer c) ∧ inner c = A ∧
      validContext P c ∧ valid P (.node A ts) ∧
      (∀ s ∈ ts, A ∉ labels s) ∧ sizeOf (Tree.node A ts) ≤ sizeOf t ∧
      (∀ B ∈ labels (Tree.node A ts), B ∈ labels t) := by
  classical
  cases t with
  | leaf a => simp at hA
  | node B ss =>
    by_cases hc : ∃ s ∈ ss, A ∈ labels s
    · obtain ⟨s,hs,hAs⟩ := hc
      obtain ⟨c,ts,he,hos,hi,hc,hv,hn,hle,hlabels⟩ :=
        find_deep P A s ((valid_node P B ss).1 ht |>.2 s hs) hAs
      obtain ⟨l,r,hr⟩ := List.mem_iff_append.1 hs
      have hvalid := (valid_node P B ss).1 ht
      have hctx : validContext P (.branch B l c r) := by
        simp only [validContext]
        refine ⟨?_,?_,hc,?_⟩
        · simpa [hr,hos] using hvalid.1
        · intro z hz
          exact hvalid.2 z (by simp [hr,hz])
        · intro z hz
          exact hvalid.2 z (by simp [hr,hz])
      refine ⟨.branch B l c r, ts,?_,rfl,hi,hctx,hv,hn,?_,?_⟩
      · simp [plug,hr,← he]
      · exact le_trans hle (subtree_size B ss hs).le
      · intro D hD
        exact labels_child B ss hs D (hlabels D hD)
    · have he : A = B := by
        simpa [labels_node,List.mem_flatMap,hc] using hA
      subst B
      refine ⟨.hole A,ss,rfl,rfl,rfl,trivial,ht,?_,le_rfl,fun _ h => h⟩
      intro s hs h
      exact hc ⟨s,hs,h⟩
termination_by sizeOf t
decreasing_by subst t; exact subtree_size B ss hs
theorem root_cut (P : Grammar V T) (A : V) (ss : List (Tree V T)) (ht : valid P (.node A ss)) :
    ∃ (u v : List T) (ts : List (Tree V T)),
      cycleContext P A u v ∧ valid P (.node A ts) ∧
      yield (.node A ss) = u ++ yield (.node A ts) ++ v ∧
      (∀ s ∈ ts, A ∉ labels s) ∧ sizeOf (Tree.node A ts) ≤ sizeOf (Tree.node A ss) ∧
      (∀ B ∈ labels (Tree.node A ts), B ∈ labels (Tree.node A ss)) := by
  obtain ⟨c,ts,he,ho,hi,hc,hv,hn,hle,hlabels⟩ :=
    find_deep P A (.node A ss) ht (by simp)
  have houter : outer c = A := by simpa [symbol] using ho.symm
  refine ⟨leftYield c,rightYield c,ts,⟨c,hc,houter,hi,rfl,rfl⟩,hv,?_,hn,hle,hlabels⟩
  conv_lhs => rw [he]
  exact plug_yield c (.node A ts)
end Benso

#print axioms Benso.labels_child
#print axioms Benso.find_deep
#print axioms Benso.root_cut
