import MatchingAttachment

noncomputable section

namespace ConnectedTriple
open SimpleGraph
variable {V : Type*}

abbrev MatchingSplit (v : V) :=
  MatchingGraphs {x : V // x≠v} ⊕ (Σ w : {x : V // x≠v}, MatchingGraphs {x : V // x≠v ∧ x≠w.val})

def attachMatching (v : V) : MatchingSplit v → MatchingGraphs V
  | Sum.inl K => addIsolate v K
  | Sum.inr ⟨w,K⟩ => addPair v w.val w.property.symm K

theorem attachMatching_surj (v : V) : Function.Surjective (attachMatching v) := by
  classical
  intro K
  by_cases h : ∃ w, K.val.Adj v w
  · obtain ⟨w,hw⟩ := h
    exact ⟨Sum.inr ⟨⟨w,hw.ne.symm⟩,restrictMatching K {x | x≠v ∧ x≠w}⟩,addPair_restrict K v w hw⟩
  · exact ⟨Sum.inl (restrictMatching K {x | x≠v}),addIsolate_restrict K v (fun w hw=>h ⟨w,hw⟩)⟩

theorem addPair_adj (v w : V) (hvw : v≠w) (K : MatchingGraphs {x : V // x≠v ∧ x≠w}) :
    (addPair v w hvw K).val.Adj v w := Or.inl (Or.inl ⟨rfl,rfl⟩)

theorem addIsolate_not_adj (v w : V) (K : MatchingGraphs {x : V // x≠v}) :
    ¬(addIsolate v K).val.Adj v w := by rintro ⟨h,_,_⟩; exact h rfl

theorem attachMatching_inj (v : V) : Function.Injective (attachMatching v) := by
  intro X Y he
  rcases X with K|⟨w,K⟩ <;> rcases Y with L|⟨z,L⟩
  · change addIsolate v K = addIsolate v L at he
    have hh := congrArg (fun M=>restrictMatching M {x | x≠v}) he
    change restrictMatching (addIsolate v K) {x | x≠v} = restrictMatching (addIsolate v L) {x | x≠v} at hh
    rw [restrict_addIsolate,restrict_addIsolate] at hh
    exact congrArg Sum.inl hh
  · change addIsolate v K = addPair v z.val z.property.symm L at he
    have hh := addPair_adj v z.val z.property.symm L
    rw [← he] at hh
    exact (addIsolate_not_adj v z.val K hh).elim
  · change addPair v w.val w.property.symm K = addIsolate v L at he
    have hh := addPair_adj v w.val w.property.symm K
    rw [he] at hh
    exact (addIsolate_not_adj v w.val L hh).elim
  · change addPair v w.val w.property.symm K = addPair v z.val z.property.symm L at he
    have hw := addPair_adj v w.val w.property.symm K
    have hz := addPair_adj v z.val z.property.symm L
    rw [← he] at hz
    have hval := (addPair v w.val w.property.symm K).property v (Set.mem_univ _) w.val (Set.mem_univ _) z.val (Set.mem_univ _) hw hz
    have hwz : w=z := Subtype.ext hval
    subst z
    have hh := congrArg (fun M=>restrictMatching M {x | x≠v ∧ x≠w.val}) he
    change restrictMatching (addPair v w.val w.property.symm K) {x | x≠v ∧ x≠w.val} = restrictMatching (addPair v w.val w.property.symm L) {x | x≠v ∧ x≠w.val} at hh
    rw [restrict_addPair,restrict_addPair] at hh
    subst L
    rfl

def matchingSplitEquiv (v : V) : MatchingGraphs V ≃ MatchingSplit v :=
  (Equiv.ofBijective (attachMatching v) ⟨attachMatching_inj v,attachMatching_surj v⟩).symm

end ConnectedTriple

#print axioms ConnectedTriple.MatchingSplit
#print axioms ConnectedTriple.attachMatching
#print axioms ConnectedTriple.attachMatching_surj
#print axioms ConnectedTriple.addPair_adj
#print axioms ConnectedTriple.addIsolate_not_adj
#print axioms ConnectedTriple.attachMatching_inj
#print axioms ConnectedTriple.matchingSplitEquiv
