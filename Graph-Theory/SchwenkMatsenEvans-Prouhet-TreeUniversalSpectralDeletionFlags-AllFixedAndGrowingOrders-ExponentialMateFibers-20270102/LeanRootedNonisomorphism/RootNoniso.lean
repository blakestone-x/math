import TypeCount

namespace TreeGraphBridge
open TreeProfile TreeAllocation TreeFirstLevel TreeNormalized Matrix Finset Relation
noncomputable section
attribute [local instance] Classical.propDecidable

theorem copyType_member (M:ℕ) (ε:Bool) (i:ℕ) (hi:i<paritySize M ε) :
    copyType (paritySet M ε) M i ∈ paritySet M ε := by
  unfold paritySize at hi
  unfold copyType enumeratedIndex
  rw [dif_pos hi]
  exact ((Fintype.equivFin (Copies (paritySet M ε) M)).symm ⟨i,hi⟩).1.2

theorem parity_copy_le (M:ℕ) (ε:Bool) (i:ℕ) (hi:i<paritySize M ε) :
    copyType (paritySet M ε) M i≤M := by
  have h:=copyType_member M ε i hi
  unfold paritySet at h
  exact Nat.le_of_lt_succ (mem_range.mp (mem_filter.mp h).1)

theorem true_copy_max (M:ℕ) :
    ∃i, i<paritySize M true ∧ copyType (paritySet M true) M i=M := by
  let s:paritySet M true:=⟨M,by simp [paritySet]⟩
  let a:Copies (paritySet M true) M:=⟨s,⟨0,by change 0<M.choose M; simp⟩⟩
  let i:=Fintype.equivFin (Copies (paritySet M true) M) a
  refine ⟨i.1,i.2,?_⟩
  unfold copyType enumeratedIndex
  rw [dif_pos i.2]
  change ((Fintype.equivFin (Copies (paritySet M true) M)).symm i).1.1=M
  rw [Equiv.symm_apply_apply]

theorem false_copy_ne_max (M:ℕ) (i:ℕ) (hi:i<paritySize M false) :
    copyType (paritySet M false) M i≠M := by
  have h:=copyType_member M false i hi
  intro he
  rw [he] at h
  simp [paritySet] at h

theorem parityGraph_branchCount (M:ℕ) (ε:Bool) :
    branchTypeCount (parityGraph M ε) (firstGraph M M) =
      ∑i∈range (paritySize M ε), if Nonempty (RootGraphIso (parityGraphChild M ε i) (firstGraph M M)) then 1 else 0 := by
  unfold parityGraph
  apply branchTypeCount_forest
  · intro i
    exact (rootedForest_wellFormed (mixedGraph M (copyType (paritySet M ε) M i))
      (mixedGraph_wellFormed M _) M).1
  · intro i
    exact rootedForest_connected _ (mixedGraph_connected M _) M

theorem parity_true_positive (M:ℕ) :
    0<branchTypeCount (parityGraph M true) (firstGraph M M) := by
  rw [parityGraph_branchCount]
  obtain ⟨i,hi,he⟩:=true_copy_max M
  have h:Nonempty (RootGraphIso (parityGraphChild M true i) (firstGraph M M)) := by
    unfold parityGraphChild
    rw [he]
    exact ⟨RootGraphIso.refl _⟩
  have hh:1≤∑j∈range (paritySize M true), if Nonempty (RootGraphIso (parityGraphChild M true j) (firstGraph M M)) then 1 else 0 := by
    have H := Finset.single_le_sum (f:=fun j=>if Nonempty (RootGraphIso (parityGraphChild M true j) (firstGraph M M)) then (1:ℕ) else 0)
      (fun _ _=>Nat.zero_le _) (mem_range.mpr hi)
    simpa [h] using H
  omega

theorem parity_false_zero (M:ℕ) :
    branchTypeCount (parityGraph M false) (firstGraph M M)=0 := by
  rw [parityGraph_branchCount]
  apply Finset.sum_eq_zero
  intro i hi
  have hlt:=mem_range.mp hi
  have hn:¬Nonempty (RootGraphIso (parityGraphChild M false i) (firstGraph M M)) := by
    rintro ⟨E⟩
    have he:=firstGraph_iso_type (parity_copy_le M false i hlt) (Nat.le_refl M) E
    exact false_copy_ne_max M i hlt he
  simp [hn]

theorem parity_rooted_noniso (M:ℕ) :
    ¬Nonempty (RootGraphIso (parityGraph M true) (parityGraph M false)) := by
  rintro ⟨E⟩
  have h:=branchTypeCount_invariant (q:=firstGraph M M) E
  rw [parity_false_zero] at h
  exact (Nat.ne_of_gt (parity_true_positive M)) h

#print axioms copyType_member
#print axioms parity_copy_le
#print axioms true_copy_max
#print axioms false_copy_ne_max
#print axioms parityGraph_branchCount
#print axioms parity_true_positive
#print axioms parity_false_zero
#print axioms parity_rooted_noniso

end
end TreeGraphBridge
