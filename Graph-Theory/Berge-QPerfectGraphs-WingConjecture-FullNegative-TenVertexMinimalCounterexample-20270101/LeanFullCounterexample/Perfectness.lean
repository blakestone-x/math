import TriangleFree

namespace BergeWing
def finitePerfect : Prop := ∀ s : Finset V, s.Nonempty →
  ∃ k : Nat, (∃ c : V → Fin k, proper s c) ∧ ∃ t ⊆ s, IsClique t ∧ t.card = k
theorem pair_clique (a b : V) (h : adj a b) : IsClique {a,b} := by
  intro x hx y hy hne
  simp only [Finset.mem_insert,Finset.mem_singleton] at hx hy
  rcases hx with rfl|rfl <;> rcases hy with rfl|rfl
  · exact (hne rfl).elim
  · exact h
  · exact adj_symm _ _ h
  · exact (hne rfl).elim
theorem triangle_clique (a b c : V) (h : triangle a b c) : IsClique {a,b,c} := by
  intro x hx y hy hn
  simp only [Finset.mem_insert,Finset.mem_singleton] at hx hy
  rcases hx with rfl|rfl|rfl <;> rcases hy with rfl|rfl|rfl
  all_goals first | exact (hn rfl).elim | exact h.1 | exact h.2.1 | exact h.2.2 | exact adj_symm _ _ h.1 | exact adj_symm _ _ h.2.1 | exact adj_symm _ _ h.2.2
theorem graph_perfect : finitePerfect := by
  intro s hs
  by_cases htf : triFree s
  · by_cases he : ∃ a∈s, ∃ b∈s, adj a b
    · obtain ⟨a,ha,b,hb,hab⟩ := he
      obtain ⟨c,hc⟩ := two_color_triangle_free s htf
      let d : V → Fin 2 := fun x => if c x then 1 else 0
      refine ⟨2,⟨d,?_⟩,{a,b},?_,pair_clique a b hab,?_⟩
      · intro x hx y hy hxy
        have hn := hc x hx y hy hxy
        unfold d
        cases h1 : c x <;> cases h2 : c y <;> simp_all
      · simp [Finset.insert_subset_iff,ha,hb]
      · have hne : a ≠ b := fun e => adj_irrefl a (e ▸ hab)
        simp [hne]
    · obtain ⟨a,ha⟩ := hs
      refine ⟨1,⟨fun _ => 0,?_⟩,{a},by simpa,?_,by simp⟩
      · intro x hx y hy hxy; exact (he ⟨x,hx,y,hy,hxy⟩).elim
      · intro x hx y hy hne
        simp only [Finset.mem_singleton] at hx hy
        exact (hne (hx.trans hy.symm)).elim
  · have h : ∃ a∈s, ∃ b∈s, ∃ c∈s, triangle a b c := by
      unfold triFree at htf
      push Not at htf
      exact htf
    obtain ⟨a,ha,b,hb,c,hc,ht⟩ := h
    refine ⟨3,⟨c3,fun a _ b _ hab => c3_proper a (Finset.mem_univ a) b (Finset.mem_univ b) hab⟩,
      {a,b,c},?_,triangle_clique a b c ht,?_⟩
    · simp [Finset.insert_subset_iff,ha,hb,hc]
    · have hab : a ≠ b := fun e => adj_irrefl a (e ▸ ht.1)
      have hbc : b ≠ c := fun e => adj_irrefl b (e ▸ ht.2.1)
      have hca : c ≠ a := fun e => adj_irrefl c (e ▸ ht.2.2)
      simp [hab,hbc,hca.symm]
end BergeWing

#print axioms BergeWing.finitePerfect
#print axioms BergeWing.pair_clique
#print axioms BergeWing.triangle_clique
#print axioms BergeWing.graph_perfect
