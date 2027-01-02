import TripleGlue

noncomputable section

namespace ConnectedTriple
open SimpleGraph
variable {V : Type*} (G H : SimpleGraph V)

theorem matching_iff_no_triples (S : Set V) :
    MatchingOn G S ↔ ∀ a∈S,∀ b∈S,∀ c∈S,a≠b → a≠c → b≠c → ¬Triple G a b c := by
  classical
  constructor
  · intro hm a ha b hb c hc hab hac hbc
    rintro (⟨h1,h2⟩|⟨h1,h2⟩|⟨h1,h2⟩)
    · exact hbc (hm a ha b hb c hc h1 h2)
    · exact hac (hm b hb a ha c hc h1.symm h2)
    · exact hab (hm c hc a ha b hb h1.symm h2.symm)
  · intro hn a ha b hb c hc hab hac
    by_contra hbc
    exact hn a ha b hb c hc hab.ne hac.ne hbc (Or.inl ⟨hab,hac⟩)

theorem anti_iff_all_triples (S : Set V) :
    AntiMatchingOn G S ↔ ∀ a∈S,∀ b∈S,∀ c∈S,a≠b → a≠c → b≠c → Triple G a b c := by
  classical
  constructor
  · intro hm a ha b hb c hc hab hac hbc
    by_contra h
    unfold Triple at h
    by_cases h1 : G.Adj a b
    · have h2 : ¬G.Adj a c := by tauto
      have h3 : ¬G.Adj b c := by tauto
      exact hab (hm c hc a ha b hb hac.symm hbc.symm (fun hh=>h2 hh.symm) (fun hh=>h3 hh.symm))
    · by_cases h2 : G.Adj a c
      · have h3 : ¬G.Adj b c := by tauto
        exact hac (hm b hb a ha c hc hab.symm hbc (fun hh=>h1 hh.symm) h3)
      · exact hbc (hm a ha b hb c hc hab hac h1 h2)
  · intro hn a ha b hb c hc hab hac h1 h2
    by_contra hbc
    have ht := hn a ha b hb c hc hab hac hbc
    unfold Triple at ht
    tauto

theorem local_matching_iff (S : Set V) (hg : MatchingOn G S) :
    (∀ a∈S,∀ b∈S,∀ c∈S,a≠b → a≠c → b≠c → (Triple G a b c ↔ Triple H a b c)) ↔ MatchingOn H S := by
  rw [matching_iff_no_triples] at hg ⊢
  constructor
  · intro h a ha b hb c hc hab hac hbc ht
    exact hg a ha b hb c hc hab hac hbc ((h a ha b hb c hc hab hac hbc).mpr ht)
  · intro h a ha b hb c hc hab hac hbc
    exact iff_of_false (hg a ha b hb c hc hab hac hbc) (h a ha b hb c hc hab hac hbc)

theorem local_anti_iff (S : Set V) (hg : AntiMatchingOn G S) :
    (∀ a∈S,∀ b∈S,∀ c∈S,a≠b → a≠c → b≠c → (Triple G a b c ↔ Triple H a b c)) ↔ AntiMatchingOn H S := by
  rw [anti_iff_all_triples] at hg ⊢
  constructor
  · intro h a ha b hb c hc hab hac hbc
    exact (h a ha b hb c hc hab hac hbc).mp (hg a ha b hb c hc hab hac hbc)
  · intro h a ha b hb c hc hab hac hbc
    exact iff_of_true (hg a ha b hb c hc hab hac hbc) (h a ha b hb c hc hab hac hbc)

set_option maxHeartbeats 800000 in
theorem path_local_bits {a b c d : V}
    (hab : a≠b) (hac : a≠c) (had : a≠d) (hbc : b≠c) (hbd : b≠d) (hcd : c≠d)
    (h1 : G.Adj a b) (h2 : G.Adj b c) (h3 : G.Adj c d)
    (h4 : ¬G.Adj a c) (h5 : ¬G.Adj a d) (h6 : ¬G.Adj b d)
    (hh : ∀ x∈({a,b,c,d}:Set V),∀ y∈({a,b,c,d}:Set V),∀ z∈({a,b,c,d}:Set V),
      x≠y → x≠z → y≠z → (Triple G x y z ↔ Triple H x y z)) :
    (H.Adj a b ∧ H.Adj b c ∧ H.Adj c d ∧ ¬H.Adj a c ∧ ¬H.Adj a d ∧ ¬H.Adj b d) ∨
    (H.Adj a c ∧ H.Adj b c ∧ H.Adj b d ∧ ¬H.Adj a b ∧ ¬H.Adj a d ∧ ¬H.Adj c d) := by
  classical
  have h123 := hh a (by simp) b (by simp) c (by simp) hab hac hbc
  have h234 := hh b (by simp) c (by simp) d (by simp) hbc hbd hcd
  have h124 := hh a (by simp) b (by simp) d (by simp) hab had hbd
  have h134 := hh a (by simp) c (by simp) d (by simp) hac had hcd
  have t123 : Triple H a b c := h123.mp (Or.inr (Or.inl ⟨h1,h2⟩))
  have t234 : Triple H b c d := h234.mp (Or.inr (Or.inl ⟨h2,h3⟩))
  have t124 : ¬Triple H a b d := by
    intro ht
    have hg := h124.mpr ht
    unfold Triple at hg
    tauto
  have t134 : ¬Triple H a c d := by
    intro ht
    have hg := h134.mpr ht
    unfold Triple at hg
    tauto
  clear hh h123 h234 h124 h134 hab hac had hbc hbd hcd h1 h2 h3 h4 h5 h6
  unfold Triple at t123 t234 t124 t134
  tauto

end ConnectedTriple

#print axioms ConnectedTriple.matching_iff_no_triples
#print axioms ConnectedTriple.anti_iff_all_triples
#print axioms ConnectedTriple.local_matching_iff
#print axioms ConnectedTriple.local_anti_iff
#print axioms ConnectedTriple.path_local_bits
