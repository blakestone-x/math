import CentralColor

namespace BergeWing
theorem two_color_triangle_free (s : Finset V) (h : triFree s) : ∃ c : V → Bool, proper s c := by
  have H : ∃ k : Fin 3, ∀ a ∈ s, a.val < 5 → permitted k a := by
    by_cases h1 : (1 : V) ∈ s
    · by_cases h2 : (2 : V) ∈ s
      · refine ⟨2, ?_⟩
        intro a ha _
        simp [permitted]
        constructor
        · intro he; subst a; exact h 0 ha 1 h1 2 h2 (by decide)
        · intro he; subst a; exact h 1 h1 2 h2 3 ha (by decide)
      · exact ⟨1, fun a ha _ => by simpa [permitted] using fun he : a = 2 => h2 (he ▸ ha)⟩
    · exact ⟨0, fun a ha _ => by simpa [permitted] using fun he : a = 1 => h1 (he ▸ ha)⟩
  obtain ⟨k,hk⟩ := H
  refine ⟨colored s k,?_⟩
  intro a ha b hb hab
  by_cases ha5 : a.val < 5
  · by_cases hb5 : b.val < 5
    · simpa [colored,ha5,hb5] using central_color_good k a b ha5 hb5 (hk a ha ha5) (hk b hb hb5) hab
    · exact Ne.symm (wing_color_good s k b a h hb ha (by omega) ha5 (adj_symm _ _ hab))
  · have hb5 : b.val < 5 := by unfold adj at hab; omega
    exact wing_color_good s k a b h ha hb (by omega) hb5 hab
theorem triangle_free_of_proper (s : Finset V) (c : V → Bool) (hc : proper s c) : triFree s := by
  intro a ha b hb d hd h
  have h1 := hc a ha b hb h.1
  have h2 := hc b hb d hd h.2.1
  have h3 := hc d hd a ha h.2.2
  cases ea : c a <;> cases eb : c b <;> cases ed : c d <;> simp_all
def IsClique (s : Finset V) : Prop := ∀ a∈s, ∀ b∈s, a ≠ b → adj a b
def cliqueBounded (s : Finset V) (k : Nat) : Prop := ∀ t ⊆ s, IsClique t → t.card ≤ k
theorem three_color_clique_bound (s : Finset V) : cliqueBounded s 3 := by
  intro t ht hcl
  have inj : Set.InjOn c3 ↑t := by
    intro a ha b hb he
    by_contra hne
    exact (c3_proper a (Finset.mem_univ a) b (Finset.mem_univ b) (hcl a ha b hb hne)) he
  have hr := Finset.card_le_card_of_injOn c3 (s := t) (t := Finset.univ) (fun a _ => Finset.mem_univ _) inj
  simpa using hr
end BergeWing

#print axioms BergeWing.two_color_triangle_free
#print axioms BergeWing.triangle_free_of_proper
#print axioms BergeWing.IsClique
#print axioms BergeWing.cliqueBounded
#print axioms BergeWing.three_color_clique_bound
