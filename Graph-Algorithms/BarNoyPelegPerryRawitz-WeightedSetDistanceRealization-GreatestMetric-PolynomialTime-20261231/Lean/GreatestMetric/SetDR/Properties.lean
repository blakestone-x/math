import SetDR.Prune

open scoped BigOperators
namespace SetDR
set_option linter.unusedSectionVars false
variable {C R : Type*} [Fintype C] [DecidableEq C] [LinearOrder R] [Add R]
variable [AddLeftMono R] [AddRightMono R]

def stateMax {A : C→Finset R} (d e : State A) : State A where
  val := fun c => max (d.val c) (e.val c)
  mem := by
    intro c
    rcases le_total (d.val c) (e.val c) with h|h
    · rw [max_eq_right h]; exact e.mem c
    · rw [max_eq_left h]; exact d.mem c

theorem max_closed {A : C→Finset R} {ts : List (Constraint C)} {d e : State A}
    (hd : Feasible ts d) (he : Feasible ts e) :
    Feasible ts (stateMax d e) := by
  intro t ht
  apply max_le
  · exact (hd t ht).trans (add_le_add (le_max_left _ _) (le_max_left _ _))
  · exact (he t ht).trans (add_le_add (le_max_right _ _) (le_max_right _ _))

theorem greatest_monotone_objective {A : C→Finset R} {ts : List (Constraint C)}
    {d : State A} (h : Greatest ts d) {M : Type*} [Preorder M] (f : State A→M)
    (hf : ∀ a b, Dominates a b → f b≤f a) :
    ∀ e, Feasible ts e → f e≤f d :=
  fun e he => hf d e (h.2 e he)

-- Same loop, explicitly instrumented with the number of successful repairs.
def countedRun {A : C→Finset R} (ts : List (Constraint C)) : ℕ → State A → Result A × ℕ
  | fuel,d =>
    match violated ts d with
    | none => (.yes d,0)
    | some t =>
      if h : (candidates d t).Nonempty then
        match fuel with
        | 0 => (.exhausted,0)
        | fuel+1 =>
          let q := countedRun ts fuel (repaired d t h)
          (q.1,q.2+1)
      else (.no,0)

theorem countedRun_same {A : C→Finset R} (ts : List (Constraint C)) (fuel : ℕ) (d : State A) :
    (countedRun ts fuel d).1=run ts fuel d := by
  induction fuel generalizing d with
  | zero =>
    cases hv : violated ts d with
    | none => simp [countedRun,run,hv]
    | some t =>
      by_cases hm : (candidates d t).Nonempty <;> simp [countedRun,run,hv,hm]
  | succ fuel ih =>
    cases hv : violated ts d with
    | none => simp [countedRun,run,hv]
    | some t =>
      by_cases hm : (candidates d t).Nonempty
      · rw [countedRun,run,hv]
        simp only [dif_pos hm]
        exact ih (repaired d t hm)
      · simp [countedRun,run,hv,hm]

theorem countedRun_bound {A : C→Finset R} (ts : List (Constraint C)) (fuel : ℕ) (d : State A) :
    (countedRun ts fuel d).2≤fuel := by
  induction fuel generalizing d with
  | zero =>
    rw [countedRun]
    split
    · exact Nat.zero_le _
    · split <;> exact Nat.zero_le _
  | succ fuel ih =>
    rw [countedRun]
    split
    · exact Nat.zero_le _
    · split
      · exact Nat.succ_le_succ (ih _)
      · exact Nat.zero_le _

theorem counted_initial_correct (A : C→Finset R) (ts : List (Constraint C))
    (h : ∀ c, (A c).Nonempty) :
    let result := countedRun ts (∑ c, ((A c).card-1)) (initial A h)
    Correct ts result.1 ∧ result.2≤(∑ c, ((A c).card-1)) := by
  dsimp only
  rw [countedRun_same]
  exact ⟨run_correct ts _ _ (by rw [rank_initial]) (initial_invariant A h ts),
    countedRun_bound ts _ _⟩

end SetDR

#print axioms SetDR.max_closed
#print axioms SetDR.greatest_monotone_objective
#print axioms SetDR.countedRun_same
#print axioms SetDR.countedRun_bound
#print axioms SetDR.counted_initial_correct
