import Support
namespace PivotSupport
variable {A : Type*} [LinearOrder A]

def Neighbors (N : A → Finset A) (I : Finset A) : Finset A := I.biUnion N

def Frontier (N : A → Finset A) (R I X : Finset A) : Finset A :=
  (R∪Neighbors N I)\(I∪X)

def Pick (S : Finset A) : Option A :=
  if h : S.Nonempty then some (S.min' h) else none

theorem pick_some_mem {S : Finset A} {a : A} (h : Pick S=some a) : a∈S := by
  unfold Pick at h
  split at h
  · rename_i hs
    have hh := Finset.min'_mem S hs
    injection h with he
    rwa [he] at hh
  · cases h

theorem pick_none_empty {S : Finset A} (h : Pick S=none) : S=∅ := by
  unfold Pick at h
  split at h
  · cases h
  · rename_i hs
    exact Finset.not_nonempty_iff_eq_empty.mp hs

theorem neighbors_insert (N : A → Finset A) (I : Finset A) (a : A) :
    Neighbors N (insert a I)=N a∪Neighbors N I := by simp [Neighbors]

theorem mem_frontier {N : A → Finset A} {R I X : Finset A} {a : A} :
    a∈Frontier N R I X ↔ (a∈R ∨ ∃ u∈I,a∈N u) ∧ a∉I ∧ a∉X := by
  simp [Frontier,Neighbors,Finset.mem_biUnion,not_or]

theorem frontier_exclude (N : A → Finset A) (R I X : Finset A) (a : A) :
    Frontier N R I (insert a X)=(Frontier N R I X).erase a := by
  ext v
  simp [mem_frontier]
  tauto

theorem frontier_include_subset (N : A → Finset A) (R I X : Finset A) (a : A) :
    Frontier N R (insert a I) X ⊆ (Frontier N R I X).erase a∪N a := by
  intro v hv
  simp only [Frontier,neighbors_insert,Finset.mem_sdiff,Finset.mem_union,Finset.mem_insert] at hv
  simp only [Finset.mem_union,Finset.mem_erase,Frontier,Finset.mem_sdiff,Finset.mem_union]
  tauto

def Enumerate (N : A → Finset A) (R : Finset A) (d : ℕ) :
    ℕ → Finset A → Finset A → List (Finset A)
  | 0,I,_ => [I]
  | fuel+1,I,X =>
    if I.card≥d then [I]
    else match Pick (Frontier N R I X) with
      | none => [I]
      | some a => Enumerate N R d fuel (insert a I) X ++ Enumerate N R d fuel I (insert a X)

theorem frontier_empty_completes {N : A → Finset A} {R S I X : Finset A}
    (hS : Rooted N R S) (hex : Disjoint S X) (hf : Frontier N R I X=∅) : S⊆I := by
  intro a ha
  have h := hS a ha
  induction h with
  | root hs hr =>
    rename_i v
    by_contra hi
    have hx : v∉X := fun hx => Finset.disjoint_left.mp hex hs hx
    have hf' : v∈Frontier N R I X := mem_frontier.mpr ⟨Or.inl hr,hi,hx⟩
    rw [hf] at hf'
    simp at hf'
  | step hu hv hedge ih =>
    rename_i u v
    by_contra hi
    have hx : v∉X := fun hx => Finset.disjoint_left.mp hex hv hx
    have hf' : v∈Frontier N R I X := mem_frontier.mpr ⟨Or.inr ⟨u,ih (rootReach_mem hu),hedge⟩,hi,hx⟩
    rw [hf] at hf'
    simp at hf'

theorem all_decided_completes [Fintype A] {S I X : Finset A} (hi : I⊆S)
    (hex : Disjoint S X) (hc : Fintype.card A ≤ (I∪X).card) : I=S := by
  have hu : I∪X=Finset.univ := by
    apply Finset.eq_univ_of_card
    have hh := Finset.card_le_univ (I∪X)
    omega
  apply Finset.Subset.antisymm hi
  intro v hv
  have hh : v∈I∪X := by rw [hu]; simp
  rcases Finset.mem_union.mp hh with h|h
  · exact h
  · exact (Finset.disjoint_left.mp hex hv h).elim

theorem enumerator_complete [Fintype A] (N : A → Finset A) (R S : Finset A) (d : ℕ)
    (hS : Rooted N R S) (hd : S.card ≤ d) (fuel : ℕ) (I X : Finset A)
    (hi : I⊆S) (hex : Disjoint S X)
    (hf : Fintype.card A ≤ (I∪X).card+fuel) :
    S∈Enumerate N R d fuel I X := by
  induction fuel generalizing I X with
  | zero =>
    have he := all_decided_completes hi hex (by omega)
    simp [Enumerate,he]
  | succ fuel ih =>
    rw [Enumerate]
    by_cases hI : d ≤ I.card
    · rw [if_pos hI]
      have hc := Finset.card_le_card hi
      have he := Finset.eq_of_subset_of_card_le hi (by omega)
      simp [he]
    · rw [if_neg hI]
      cases hp : Pick (Frontier N R I X) with
      | none =>
        have hf' := pick_none_empty hp
        have he := Finset.Subset.antisymm hi (frontier_empty_completes hS hex hf')
        simp [he]
      | some a =>
        have ha := mem_frontier.mp (pick_some_mem hp)
        have hn : a∉I∪X := by simp [ha.2.1,ha.2.2]
        have hc : (insert a (I∪X)).card=(I∪X).card+1 := Finset.card_insert_of_notMem hn
        by_cases h : a∈S
        · apply List.mem_append_left
          apply ih (insert a I) X (Finset.insert_subset h hi) hex
          rw [Finset.insert_union,hc]
          omega
        · apply List.mem_append_right
          have hex' : Disjoint S (insert a X) := by
            apply Finset.disjoint_left.mpr
            intro v hv hx
            rcases Finset.mem_insert.mp hx with he|he
            · exact h (he ▸ hv)
            · exact Finset.disjoint_left.mp hex hv he
          apply ih I (insert a X) hi hex'
          rw [Finset.union_insert,hc]
          omega

theorem enumerator_sound (N : A → Finset A) (R : Finset A) (d fuel : ℕ)
    (I X : Finset A) (hi : Rooted N R I) (hc : I.card ≤ d)
    (S : Finset A) (h : S∈Enumerate N R d fuel I X) :
    Rooted N R S ∧ S.card ≤ d ∧ I⊆S := by
  induction fuel generalizing I X with
  | zero =>
    simp only [Enumerate,List.mem_singleton] at h
    subst S
    exact ⟨hi,hc,Finset.Subset.refl _⟩
  | succ fuel ih =>
    rw [Enumerate] at h
    by_cases hI : d ≤ I.card
    · rw [if_pos hI,List.mem_singleton] at h
      subst S
      exact ⟨hi,hc,Finset.Subset.refl _⟩
    · rw [if_neg hI] at h
      cases hp : Pick (Frontier N R I X) with
      | none =>
        rw [hp,List.mem_singleton] at h
        subst S
        exact ⟨hi,hc,Finset.Subset.refl _⟩
      | some a =>
        rw [hp,List.mem_append] at h
        rcases h with h|h
        · have ha := mem_frontier.mp (pick_some_mem hp)
          have hc' : (insert a I).card ≤ d := by rw [Finset.card_insert_of_notMem ha.2.1]; omega
          have hh := ih (insert a I) X (rooted_insert hi ha.1) hc' h
          exact ⟨hh.1,hh.2.1,(Finset.subset_insert _ _).trans hh.2.2⟩
        · exact ih I (insert a X) hi hc h

def Supports [Fintype A] (N : A → Finset A) (R : Finset A) (d : ℕ) : List (Finset A) :=
  Enumerate N R d (Fintype.card A) ∅ ∅

theorem supports_exact [Fintype A] (N : A → Finset A) (R : Finset A) (d : ℕ) (S : Finset A) :
    S∈Supports N R d ↔ Rooted N R S ∧ S.card ≤ d := by
  constructor
  · intro h
    have hh := enumerator_sound N R d (Fintype.card A) ∅ ∅ (rooted_empty N R) (by simp) S h
    exact ⟨hh.1,hh.2.1⟩
  · rintro ⟨hS,hd⟩
    exact enumerator_complete N R S d hS hd (Fintype.card A) ∅ ∅ (by simp) (by simp) (by simp)

#print axioms pick_some_mem
#print axioms pick_none_empty
#print axioms neighbors_insert
#print axioms mem_frontier
#print axioms frontier_exclude
#print axioms frontier_include_subset
#print axioms frontier_empty_completes
#print axioms all_decided_completes
#print axioms enumerator_complete
#print axioms enumerator_sound
#print axioms supports_exact

end PivotSupport
