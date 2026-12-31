import Mathlib.Tactic

open scoped BigOperators
namespace SetDR
set_option linter.unusedSectionVars false
variable {C R : Type*} [Fintype C] [DecidableEq C] [LinearOrder R] [Add R]
variable [AddLeftMono R] [AddRightMono R]

structure Constraint (C : Type*) where
  lhs : C
  first : C
  second : C

structure State (A : C → Finset R) where
  val : C → R
  mem : ∀ c, val c∈A c

def Dominates {A : C → Finset R} (d e : State A) : Prop :=
  ∀ c, e.val c ≤ d.val c

def Satisfies {A : C → Finset R} (d : State A) (t : Constraint C) : Prop :=
  d.val t.lhs ≤ d.val t.first+d.val t.second

def Feasible {A : C → Finset R} (ts : List (Constraint C)) (d : State A) : Prop :=
  ∀ t ∈ ts, Satisfies d t

def Invariant {A : C → Finset R} (ts : List (Constraint C)) (d : State A) : Prop :=
  ∀ e : State A, Feasible ts e → Dominates d e

def Greatest {A : C → Finset R} (ts : List (Constraint C)) (d : State A) : Prop :=
  Feasible ts d ∧ Invariant ts d

def rankOne {A : C → Finset R} (d : State A) (c : C) : ℕ :=
  (A c |>.filter fun x => x<d.val c).card

def rank {A : C → Finset R} (d : State A) : ℕ := ∑ c, rankOne d c

def initial (A : C → Finset R) (h : ∀ c, (A c).Nonempty) : State A :=
  ⟨fun c => (A c).max' (h c),fun _ => Finset.max'_mem _ _⟩

theorem initial_invariant (A : C → Finset R) (h : ∀ c, (A c).Nonempty)
    (ts : List (Constraint C)) : Invariant ts (initial A h) := by
  intro e _ c
  exact Finset.le_max' _ _ (e.mem c)

theorem rankOne_initial (A : C → Finset R) (h : ∀ c, (A c).Nonempty) (c : C) :
    rankOne (initial A h) c = (A c).card-1 := by
  have H : (A c |>.filter fun x => x<(A c).max' (h c)) = (A c).erase ((A c).max' (h c)) := by
    ext x
    simp only [Finset.mem_filter,Finset.mem_erase]
    constructor
    · rintro ⟨hm,hl⟩; exact ⟨ne_of_lt hl,hm⟩
    · rintro ⟨hne,hm⟩; exact ⟨hm,lt_of_le_of_ne (Finset.le_max' _ _ hm) hne⟩
  unfold rankOne initial
  rw [H,Finset.card_erase_of_mem (Finset.max'_mem _ _)]

theorem rank_initial (A : C → Finset R) (h : ∀ c, (A c).Nonempty) :
    rank (initial A h) = ∑ c, ((A c).card-1) := by
  unfold rank
  exact Finset.sum_congr rfl fun c _ => rankOne_initial A h c

def bound {A : C → Finset R} (d : State A) (t : Constraint C) : R :=
  d.val t.first+d.val t.second

def candidates {A : C → Finset R} (d : State A) (t : Constraint C) : Finset R :=
  (A t.lhs).filter fun x => x≤bound d t

def repaired {A : C → Finset R} (d : State A) (t : Constraint C)
    (h : (candidates d t).Nonempty) : State A where
  val := fun c => if c=t.lhs then (candidates d t).max' h else d.val c
  mem := by
    intro c
    by_cases he : c=t.lhs
    · subst c
      simpa using (Finset.mem_filter.mp (Finset.max'_mem (candidates d t) h)).1
    · simp [he,d.mem]

theorem repaired_value {A : C → Finset R} (d : State A) (t : Constraint C)
    (h : (candidates d t).Nonempty) : (repaired d t h).val t.lhs ≤ bound d t := by
  have H := (Finset.mem_filter.mp (Finset.max'_mem (candidates d t) h)).2
  simpa [repaired] using H

theorem repaired_lt {A : C → Finset R} (d : State A) (t : Constraint C)
    (hv : ¬Satisfies d t) (h : (candidates d t).Nonempty) :
    (repaired d t h).val t.lhs < d.val t.lhs :=
  lt_of_le_of_lt (repaired_value d t h) (lt_of_not_ge hv)

theorem rankOne_mono {A : C → Finset R} (d e : State A) (c : C)
    (h : d.val c≤e.val c) : rankOne d c≤rankOne e c := by
  unfold rankOne
  apply Finset.card_le_card
  intro x hx
  obtain ⟨ha,hl⟩ := Finset.mem_filter.mp hx
  exact Finset.mem_filter.mpr ⟨ha,hl.trans_le h⟩

theorem rankOne_strict {A : C → Finset R} (d e : State A) (c : C)
    (h : d.val c<e.val c) : rankOne d c<rankOne e c := by
  unfold rankOne
  apply Finset.card_lt_card
  have hs : (A c |>.filter fun x => x<d.val c) ⊆ (A c |>.filter fun x => x<e.val c) := by
    intro x hx
    obtain ⟨ha,hl⟩ := Finset.mem_filter.mp hx
    exact Finset.mem_filter.mpr ⟨ha,hl.trans h⟩
  exact (Finset.ssubset_iff_of_subset hs).2
    ⟨d.val c,Finset.mem_filter.mpr ⟨d.mem c,h⟩,by simp [d.mem]⟩

theorem repaired_rank_lt {A : C → Finset R} (d : State A) (t : Constraint C)
    (hv : ¬Satisfies d t) (h : (candidates d t).Nonempty) :
    rank (repaired d t h) < rank d := by
  unfold rank
  apply Finset.sum_lt_sum
  · intro c _
    apply rankOne_mono
    by_cases he : c=t.lhs
    · subst c; exact (repaired_lt d t hv h).le
    · simp [repaired,he]
  · exact ⟨t.lhs,Finset.mem_univ _,rankOne_strict _ _ _ (repaired_lt d t hv h)⟩

theorem feasible_below_bound {A : C → Finset R} {ts : List (Constraint C)}
    {d e : State A} (hi : Invariant ts d) (he : Feasible ts e)
    {t : Constraint C} (ht : t∈ts) : e.val t.lhs ∈ candidates d t := by
  exact Finset.mem_filter.mpr ⟨e.mem _,(he t ht).trans (add_le_add (hi e he _) (hi e he _))⟩

theorem repaired_invariant {A : C → Finset R} {ts : List (Constraint C)}
    {d : State A} (hi : Invariant ts d) {t : Constraint C} (ht : t∈ts)
    (h : (candidates d t).Nonempty) : Invariant ts (repaired d t h) := by
  intro e he c
  by_cases hc : c=t.lhs
  · subst c
    simp only [repaired]
    exact Finset.le_max' _ _ (feasible_below_bound hi he ht)
  · simpa [repaired,hc] using hi e he c

theorem empty_predecessor_reject {A : C → Finset R} {ts : List (Constraint C)}
    {d : State A} (hi : Invariant ts d) {t : Constraint C} (ht : t∈ts)
    (h : ¬(candidates d t).Nonempty) :
    ¬∃ e : State A, Feasible ts e := by
  rintro ⟨e,he⟩
  exact h ⟨_,feasible_below_bound hi he ht⟩

def violated {A : C → Finset R} (ts : List (Constraint C)) (d : State A) :
    Option (Constraint C) :=
  ts.find? (fun t => decide (d.val t.lhs>bound d t))

theorem violated_none {A : C → Finset R} {ts : List (Constraint C)} {d : State A}
    (h : violated ts d=none) : Feasible ts d := by
  intro t ht
  have H := (List.find?_eq_none.mp h) t ht
  exact le_of_not_gt (by simpa using H)

theorem violated_some {A : C → Finset R} {ts : List (Constraint C)} {d : State A}
    {t : Constraint C} (h : violated ts d=some t) :
    t∈ts ∧ ¬Satisfies d t :=
  ⟨List.mem_of_find?_eq_some h,not_le_of_gt (by simpa using List.find?_some h)⟩

inductive Result (A : C → Finset R)
  | yes : State A → Result A
  | no : Result A
  | exhausted : Result A

def run {A : C → Finset R} (ts : List (Constraint C)) :
    ℕ → State A → Result A
  | fuel,d =>
    match violated ts d with
    | none => .yes d
    | some t =>
      if h : (candidates d t).Nonempty then
        match fuel with
        | 0 => .exhausted
        | fuel+1 => run ts fuel (repaired d t h)
      else .no

def Correct {A : C → Finset R} (ts : List (Constraint C)) : Result A → Prop
  | .yes d => Greatest ts d
  | .no => ¬∃ e : State A, Feasible ts e
  | .exhausted => False

theorem run_correct {A : C → Finset R} (ts : List (Constraint C))
    (fuel : ℕ) (d : State A) (hr : rank d≤fuel) (hi : Invariant ts d) :
    Correct ts (run ts fuel d) := by
  induction fuel generalizing d with
  | zero =>
    rw [run]
    split
    · rename_i h
      exact ⟨violated_none h,hi⟩
    · rename_i t ht
      obtain ⟨hm,hv⟩ := violated_some ht
      split
      · rename_i hp
        have H := repaired_rank_lt d t hv hp
        omega
      · rename_i hp
        exact empty_predecessor_reject hi hm hp
  | succ fuel ih =>
    rw [run]
    split
    · rename_i h
      exact ⟨violated_none h,hi⟩
    · rename_i t ht
      obtain ⟨hm,hv⟩ := violated_some ht
      split
      · rename_i hp
        have H := repaired_rank_lt d t hv hp
        exact ih _ (by omega) (repaired_invariant hi hm hp)
      · rename_i hp
        exact empty_predecessor_reject hi hm hp

def solve (A : C → Finset R) (ts : List (Constraint C)) : Result A :=
  if h : ∀ c, (A c).Nonempty then run ts (∑ c, ((A c).card-1)) (initial A h) else .no

theorem solve_correct (A : C → Finset R) (ts : List (Constraint C)) :
    Correct ts (solve A ts) := by
  unfold solve
  split
  · rename_i h
    exact run_correct ts _ _ (by rw [rank_initial]) (initial_invariant A h ts)
  · rename_i hn
    rintro ⟨d,_⟩
    exact hn fun c => ⟨d.val c,d.mem c⟩

theorem greatest_unique {A : C → Finset R} {ts : List (Constraint C)} {d e : State A}
    (hd : Greatest ts d) (he : Greatest ts e) : d=e := by
  have H : d.val=e.val := funext fun c =>
    le_antisymm (he.2 d hd.1 c) (hd.2 e he.1 c)
  cases d; cases e; congr

theorem solve_iff_feasible (A : C → Finset R) (ts : List (Constraint C)) :
    (∃ d : State A, Feasible ts d) ↔ ∃ d : State A, solve A ts=.yes d := by
  have hc := solve_correct A ts
  cases h : solve A ts with
  | yes d =>
    rw [h] at hc
    exact ⟨fun _ => ⟨d,rfl⟩,fun _ => ⟨d,(show Greatest ts d from hc).1⟩⟩
  | no =>
    rw [h] at hc
    exact ⟨fun h => (hc h).elim,by simp⟩
  | exhausted =>
    rw [h] at hc
    exact (False.elim (show False from hc))

theorem solution_order_independent (A : C → Finset R) (ts us : List (Constraint C))
    (h : ∀ t, t∈ts ↔ t∈us) : solve A ts = solve A us := by
  have hf (d : State A) : Feasible ts d ↔ Feasible us d :=
    ⟨fun hd t ht => hd t ((h t).2 ht),fun hd t ht => hd t ((h t).1 ht)⟩
  have h1 := solve_correct A ts
  have h2 := solve_correct A us
  cases hs : solve A ts with
  | yes d =>
    rw [hs] at h1
    cases hu : solve A us with
    | yes e =>
      rw [hu] at h2
      have H : Greatest ts e := ⟨(hf e).2 h2.1,fun f hf' => h2.2 f ((hf f).1 hf')⟩
      rw [greatest_unique h1 H]
    | no =>
      rw [hu] at h2
      exact (h2 ⟨d,(hf d).1 h1.1⟩).elim
    | exhausted =>
      rw [hu] at h2
      exact (False.elim h2)
  | no =>
    rw [hs] at h1
    cases hu : solve A us with
    | yes e =>
      rw [hu] at h2
      exact (h1 ⟨e,(hf e).2 h2.1⟩).elim
    | no => rfl
    | exhausted =>
      rw [hu] at h2
      exact (False.elim h2)
  | exhausted =>
    rw [hs] at h1
    exact (False.elim h1)

end SetDR

#print axioms SetDR.initial_invariant
#print axioms SetDR.rankOne_initial
#print axioms SetDR.rank_initial
#print axioms SetDR.repaired_value
#print axioms SetDR.repaired_lt
#print axioms SetDR.rankOne_mono
#print axioms SetDR.rankOne_strict
#print axioms SetDR.repaired_rank_lt
#print axioms SetDR.feasible_below_bound
#print axioms SetDR.repaired_invariant
#print axioms SetDR.empty_predecessor_reject
#print axioms SetDR.violated_none
#print axioms SetDR.violated_some
#print axioms SetDR.run_correct
#print axioms SetDR.solve_correct
#print axioms SetDR.greatest_unique
#print axioms SetDR.solve_iff_feasible
#print axioms SetDR.solution_order_independent
