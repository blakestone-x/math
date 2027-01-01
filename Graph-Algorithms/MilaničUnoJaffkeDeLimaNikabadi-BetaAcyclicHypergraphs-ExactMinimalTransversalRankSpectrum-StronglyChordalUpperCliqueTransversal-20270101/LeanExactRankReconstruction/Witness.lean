import Interpolation
open scoped BigOperators
namespace TransversalRanks
variable {V : Type*} [Fintype V] [DecidableEq V]
noncomputable def feasible (H : Finset (Finset V)) (A B : Finset V) (k : ℕ) : Finset (Finset V) :=
  (minFamily H).filter (fun T=>A⊆T ∧ T.card=k ∧ Disjoint T B)
theorem mem_feasible (H : Finset (Finset V)) (A B T : Finset V) (k : ℕ) :
    T∈feasible H A B k ↔ Minimal H T ∧ A⊆T ∧ T.card=k ∧ Disjoint T B := by simp [feasible]
theorem prefix_count_recovered (H : Finset (Finset V)) (A B : Finset V) (k : ℕ) (hk : A.card≤k) :
    (recover (Fintype.card V) (fun i=>
      (recover (Fintype.card V) (fun j=>(minFamily (twinHyper (fun v=>if v∈A then i+1 else j+1)
        (trace H (Finset.univ\B)))).card)).coeff (k-A.card))).coeff A.card =
      ((feasible H A B k).card:ℚ) := by
  rw [marked_coeff_recover,marked_trace_coeff H A B k hk]
  rfl
theorem too_many_required (H : Finset (Finset V)) (A B : Finset V) (k : ℕ) (hk : k<A.card) :
    feasible H A B k=∅ := by
  apply Finset.eq_empty_iff_forall_notMem.mpr
  intro T hT
  have h := (mem_feasible H A B T k).mp hT
  have he := Finset.card_le_card h.2.1
  omega
noncomputable def witnessStep (H : Finset (Finset V)) (k : ℕ) (state : Finset V×Finset V) (v : V) :
    Finset V×Finset V :=
  if 0<(feasible H state.1 (insert v state.2) k).card then (state.1,insert v state.2)
  else (insert v state.1,state.2)
theorem witnessStep_nonempty (H : Finset (Finset V)) (k : ℕ) (A B : Finset V) (v : V)
    (h : (feasible H A B k).Nonempty) :
    (feasible H (witnessStep H k (A,B) v).1 (witnessStep H k (A,B) v).2 k).Nonempty := by
  unfold witnessStep
  by_cases hh : 0<(feasible H A (insert v B) k).card
  · rw [if_pos hh]
    exact Finset.card_pos.mp hh
  · rw [if_neg hh]
    obtain ⟨T,hT⟩ := h
    have ht := (mem_feasible H A B T k).mp hT
    have hv : v∈T := by
      by_contra hn
      apply hh
      apply Finset.card_pos.mpr
      refine ⟨T,(mem_feasible H A (insert v B) T k).mpr ⟨ht.1,ht.2.1,ht.2.2.1,?_⟩⟩
      rw [Finset.disjoint_insert_right]
      exact ⟨hn,ht.2.2.2⟩
    exact ⟨T,(mem_feasible H (insert v A) B T k).mpr ⟨ht.1,Finset.insert_subset hv ht.2.1,ht.2.2⟩⟩
theorem witnessStep_coverage (H : Finset (Finset V)) (k : ℕ) (A B : Finset V) (v : V) :
    (witnessStep H k (A,B) v).1∪(witnessStep H k (A,B) v).2=insert v (A∪B) := by
  unfold witnessStep
  split_ifs <;> ext x <;> simp
noncomputable def witnessRun (H : Finset (Finset V)) (k : ℕ) (state : Finset V×Finset V) (l : List V) :
    Finset V×Finset V :=
  l.foldl (witnessStep H k) state
theorem witnessRun_nonempty (H : Finset (Finset V)) (k : ℕ) (l : List V) (state : Finset V×Finset V)
    (h : (feasible H state.1 state.2 k).Nonempty) :
    (feasible H (witnessRun H k state l).1 (witnessRun H k state l).2 k).Nonempty := by
  induction l generalizing state with
  | nil => exact h
  | cons v l ih =>
    apply ih
    exact witnessStep_nonempty H k state.1 state.2 v h
theorem witnessRun_coverage (H : Finset (Finset V)) (k : ℕ) (l : List V) (state : Finset V×Finset V) :
    (witnessRun H k state l).1∪(witnessRun H k state l).2 = state.1∪state.2∪l.toFinset := by
  induction l generalizing state with
  | nil => simp [witnessRun]
  | cons v l ih =>
    rw [witnessRun,List.foldl_cons,← witnessRun,ih,witnessStep_coverage]
    ext x
    simp
theorem witnessRun_exact (H : Finset (Finset V)) (k : ℕ) (l : List V)
    (hl : l.toFinset=Finset.univ) (h : (feasible H ∅ ∅ k).Nonempty) :
    Minimal H (witnessRun H k (∅,∅) l).1 ∧ (witnessRun H k (∅,∅) l).1.card=k := by
  let s := witnessRun H k (∅,∅) l
  have hcover : s.1∪s.2=Finset.univ := by
    simp [s,witnessRun_coverage,hl]
  obtain ⟨T,hT⟩ := witnessRun_nonempty H k l (∅,∅) h
  have ht := (mem_feasible H s.1 s.2 T k).mp hT
  have hEq : T=s.1 := by
    apply Finset.Subset.antisymm _ ht.2.1
    intro x hx
    have hx' : x∈s.1∪s.2 := by rw [hcover]; simp
    rcases Finset.mem_union.mp hx' with hs|hs
    · exact hs
    · exact False.elim ((Finset.disjoint_left.mp ht.2.2.2) hx hs)
  exact hEq ▸ ⟨ht.1,ht.2.2.1⟩
end TransversalRanks
#print axioms TransversalRanks.feasible
#print axioms TransversalRanks.mem_feasible
#print axioms TransversalRanks.prefix_count_recovered
#print axioms TransversalRanks.too_many_required
#print axioms TransversalRanks.witnessStep
#print axioms TransversalRanks.witnessStep_nonempty
#print axioms TransversalRanks.witnessStep_coverage
#print axioms TransversalRanks.witnessRun
#print axioms TransversalRanks.witnessRun_nonempty
#print axioms TransversalRanks.witnessRun_coverage
#print axioms TransversalRanks.witnessRun_exact
