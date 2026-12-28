import ExplicitWork

open scoped BigOperators
namespace X3CGraph
variable {m : ℕ}

structure ReductionInput (m : ℕ) where
  vertices : List (IndexedVertex m)
  edges : List ((IndexedVertex m × IndexedVertex m) × ℕ)
  player : IndexedVertex m → CloneChain.CloneOwner (@literalLen m)

def reductionInput (table : OccurrenceTable m) : ReductionInput m :=
  ⟨vertexList m,enumerateTable table,encodedPlayer⟩

def ListGraphFeasible (G : ReductionInput m) (T : Finset (CloneChain.CloneOwner (@literalLen m)))
    (π : Equiv.Perm (IndexedVertex m)) (w : IndexedVertex m → ℕ) : Prop :=
  (∀ a, π a=a → w a=0) ∧
  (∀ a, π a≠a → ((a,π a),w a)∈G.edges ∧ G.player a∈T)

def ListGraphValues (G : ReductionInput m) (T : Finset (CloneChain.CloneOwner (@literalLen m))) : Set ℚ :=
  {v | ∃ π w, ListGraphFeasible G T π w ∧ (∑ a,(w a:ℚ))=v}

theorem reduction_listValues_exact (table : OccurrenceTable m)
    (T : Finset (CloneChain.CloneOwner (@literalLen m))) :
    ListGraphValues (reductionInput table) T=encodedValues (readOccurrence table) T := by
  ext v
  constructor
  · rintro ⟨π,w,⟨hfix,hmove⟩,hv⟩
    have hf : EncodedFeasible (readOccurrence table) T π := by
      constructor
      · intro a
        by_cases ha : π a=a
        · exact Or.inl ha
        · right
          have hw := (hmove a ha).1
          change ((a,π a),w a)∈enumerateTable table at hw
          rw [enumerateTable_correct] at hw
          exact (explicitWeightedEdges_correct _ _ _).mp hw |>.1
      · intro a ha
        exact (hmove a ha).2
    refine ⟨π,hf,?_⟩
    rw [← hv]
    unfold encodedUtility
    apply Finset.sum_congr rfl
    intro a _
    by_cases ha : π a=a
    · simp [ha,hfix a ha]
    · have hw := (hmove a ha).1
      change ((a,π a),w a)∈enumerateTable table at hw
      rw [enumerateTable_correct] at hw
      have hweight := (explicitWeightedEdges_correct _ _ _).mp hw |>.2
      simp [ha,hweight]
  · rintro ⟨π,hf,hv⟩
    let w (a : IndexedVertex m) : ℕ := if π a=a then 0 else encodedWeight a
    refine ⟨π,w,⟨?_,?_⟩,?_⟩
    · intro a ha
      simp [w,ha]
    · intro a ha
      refine ⟨?_,hf.2 a ha⟩
      change ((a,π a),w a)∈enumerateTable table
      rw [enumerateTable_correct]
      exact (explicitWeightedEdges_correct _ _ _).mpr
        ⟨(hf.1 a).resolve_left ha,by simp [w,ha]⟩
    · rw [← hv]
      unfold encodedUtility
      apply Finset.sum_congr rfl
      intro a _
      by_cases ha : π a=a <;> simp [w,ha]

theorem reduction_listValue_actual (table : OccurrenceTable m) (hm : 1≤m)
    (T : Finset (CloneChain.CloneOwner (@literalLen m))) :
    IsGreatest (ListGraphValues (reductionInput table) T)
      (expandedValue (readOccurrence table) (CloneChain.sourceDen m) literalLen T) := by
  rw [reduction_listValues_exact]
  exact encoded_graph_actual_value _ hm T

def reducer (oracle : ReductionInput m → (CloneChain.CloneOwner (@literalLen m) → ℚ))
    (table : OccurrenceTable m) : Bool :=
  decisionList (oracle (reductionInput table))

-- Any exact solver of the actual emitted weighted graph, with its literal
-- graph-defined characteristic values, decides the standard source problem.
theorem reducer_correct (table : OccurrenceTable m) (hm : 1≤m)
    (hD : DistinctSlots (readOccurrence table)) (h3 : DegreeThree (readOccurrence table))
    (oracle : ReductionInput m → (CloneChain.CloneOwner (@literalLen m) → ℚ))
    (value : Finset (CloneChain.CloneOwner (@literalLen m)) → ℚ)
    (hv : ∀ T, IsGreatest (ListGraphValues (reductionInput table) T) (value T))
    (hsolve : FiniteGame.IsImputationNucleolus value (oracle (reductionInput table))) :
    reducer oracle table=true ↔ StandardExactCover (readOccurrence table) := by
  have he : value=expandedValue (readOccurrence table) (CloneChain.sourceDen m) literalLen := by
    funext T
    exact (hv T).unique (reduction_listValue_actual table hm T)
  rw [he] at hsolve
  exact table_oracle_decision table hm hD h3 _ hsolve

end X3CGraph

#print axioms X3CGraph.ReductionInput
#print axioms X3CGraph.reductionInput
#print axioms X3CGraph.ListGraphFeasible
#print axioms X3CGraph.ListGraphValues
#print axioms X3CGraph.reduction_listValues_exact
#print axioms X3CGraph.reduction_listValue_actual
#print axioms X3CGraph.reducer
#print axioms X3CGraph.reducer_correct
#print axioms X3CGraph.ReductionInput.mk
#print axioms X3CGraph.ReductionInput.vertices
#print axioms X3CGraph.ReductionInput.edges
#print axioms X3CGraph.ReductionInput.player
