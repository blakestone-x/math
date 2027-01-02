import Std

/-!
# Transfer by labels at a cut

All calculations take place in Fin M. No letter or summary needs an inverse.
A path records its states after each gap, including the terminal state.
The theorem `acceptance` parametrizes the entire fiber over a word by its
canonical path.  The predicate `test` is imposed at every cut, and `initial`
only on the starting word.
-/

namespace MirrorTransfer

structure Summary (M : Nat) where
  p : Fin M
  u : Fin M
  v : Fin M
  deriving DecidableEq

variable {M : Nat} [NeZero M]

def emptyS : Summary M := ⟨1, 0, 0⟩
def mulS (s t : Summary M) : Summary M :=
  ⟨s.p*t.p, s.u + s.p*t.u, t.v + t.p*s.v⟩

@[simp] theorem left_id (s : Summary M) : mulS emptyS s = s := by
  cases s
  simp only [mulS, emptyS, Summary.mk.injEq]
  grind

@[simp] theorem right_id (s : Summary M) : mulS s emptyS = s := by
  cases s
  simp only [mulS, emptyS, Summary.mk.injEq]
  grind

theorem assocS (s t r : Summary M) :
    mulS (mulS s t) r = mulS s (mulS t r) := by
  simp only [mulS, Summary.mk.injEq]
  grind

def swap (s : Summary M) : Summary M := ⟨s.p,s.v,s.u⟩

theorem reverse_mul (s t : Summary M) :
    swap (mulS s t) = mulS (swap t) (swap s) := by
  simp only [mulS, swap, Summary.mk.injEq]
  grind

variable (B : Fin M)

def letter (g : Nat) : Summary M := ⟨B^g,1,1⟩

def summary : List Nat → Summary M
  | [] => emptyS
  | g::w => mulS (letter B g) (summary w)

theorem summarize_append (u v : List Nat) :
    summary B (u ++ v) = mulS (summary B u) (summary B v) := by
  induction u with
  | nil => simp [summary]
  | cons g w ih => simp [summary, ih, assocS]

theorem summarize_reverse (u : List Nat) :
    summary B u.reverse = swap (summary B u) := by
  induction u with
  | nil => rfl
  | cons g w ih =>
    rw [List.reverse_cons, summarize_append, ih]
    simp only [summary, right_id, reverse_mul]
    rfl

/-- Add the prefix products including both endpoints. -/
def value : List Nat → Fin M
  | [] => 1
  | g::w => 1 + B^g * value w

theorem forward (w : List Nat) :
    value B w = (summary B w).p + (summary B w).u := by
  induction w with
  | nil => simp only [value, summary, emptyS]; grind
  | cons g w ih =>
    simp only [value, ih, summary, mulS, letter]
    grind

theorem backward (w : List Nat) :
    value B w.reverse = (summary B w).p + (summary B w).v := by
  rw [forward, summarize_reverse]
  rfl

theorem product (w : List Nat) : (summary B w).p = B^w.sum := by
  induction w with
  | nil => rfl
  | cons g w ih =>
    simp only [summary, mulS, letter, ih, List.sum_cons]
    grind

abbrev State (M : Nat) := Summary M × Summary M

variable (test : Summary M → Prop)

def good (z : State M) : Prop := test (mulS z.2 z.1)

def edge (s : State M) (g : Nat) (t : State M) : Prop :=
  t.1 = mulS s.1 (letter B g) ∧ s.2 = mulS (letter B g) t.2

/-- A transition checks the current state. The last state is checked too. -/
def run : State M → List Nat → List (State M) → State M → Prop
  | s, [], path, t => good test s ∧ s = t ∧ path = []
  | _, _::_, [], _ => False
  | s, g::w, r::path, t =>
    good test s ∧ edge B s g r ∧ run r w path t

/-- Canonical states after each letter when the left summary starts at l. -/
def itinerary (l : Summary M) : List Nat → List (State M)
  | [] => []
  | g::w =>
    (mulS l (letter B g),summary B w) :: itinerary (mulS l (letter B g)) w

theorem itinerary_length (l : Summary M) (w : List Nat) :
    (itinerary B l w).length = w.length := by
  induction w generalizing l with
  | nil => rfl
  | cons g w ih => simp [itinerary, ih]

/-- A cut after the last letter repeats the test at the first cut. -/
def checks (l : Summary M) : List Nat → Prop
  | [] => test l
  | g::w =>
    test (mulS (summary B (g::w)) l) ∧ checks (mulS l (letter B g)) w

theorem run_iff (l r b : Summary M) (w : List Nat) (path : List (State M)) :
    run B test (l,r) w path (b,emptyS) ↔
    r = summary B w ∧ b = mulS l (summary B w) ∧
    path = itinerary B l w ∧ checks B test l w := by
  induction w generalizing l r b path with
  | nil =>
    simp only [run, good, Prod.mk.injEq, summary, itinerary, checks, right_id]
    grind [left_id]
  | cons g w ih =>
    cases path with
    | nil => simp [run, itinerary]
    | cons z rest =>
      rcases z with ⟨x,y⟩
      simp only [run, good, edge, ih, checks, itinerary, summary,
        List.cons.injEq, Prod.mk.injEq, assocS]
      grind [assocS]

/-- At every split of the unread word, read its suffix before the accumulated
prefix and the portion of the unread word left of the cut. -/
theorem checks_iff (v w : List Nat) :
    checks B test (summary B v) w ↔
    ∀ p s : List Nat, w = p ++ s → test (summary B (s ++ (v ++ p))) := by
  induction w generalizing v with
  | nil =>
    simp only [checks]
    constructor
    · intro h p s e
      cases p with
      | nil => simp at e; subst s; simpa using h
      | cons x p => simp at e
    · intro h
      simpa using h [] [] rfl
  | cons g w ih =>
    have hv : summary B (v ++ [g]) = mulS (summary B v) (letter B g) := by
      rw [summarize_append]
      simp [summary]
    rw [checks, ← hv, ih]
    constructor
    · intro h p s e
      cases p with
      | nil =>
        simp at e
        subst s
        simpa only [summarize_append, List.append_nil] using h.1
      | cons x p =>
        simp at e
        rcases e with ⟨rfl,e⟩
        simpa using h.2 p s e
    · intro h
      constructor
      · simpa only [summarize_append, List.append_nil] using h [] (g::w) rfl
      · intro p s e
        simpa using h (g::p) s (by simp [e])

def allRotations (w : List Nat) : Prop :=
  ∀ p s : List Nat, w = p ++ s → test (summary B (s ++ p))

def accepted (initial : Summary M → Prop) (w : List Nat)
    (b : Summary M) (path : List (State M)) : Prop :=
  initial b ∧ run B test (emptyS,b) w path (b,emptyS)

/-- One admissible word has precisely one starting summary and state sequence. -/
theorem acceptance (initial : Summary M → Prop) (w : List Nat)
    (b : Summary M) (path : List (State M)) :
    accepted B test initial w b path ↔
    initial (summary B w) ∧ allRotations B test w ∧
    b = summary B w ∧ path = itinerary B emptyS w := by
  have hc : checks B test emptyS w ↔ allRotations B test w := by
    simpa [summary, allRotations] using checks_iff B test [] w
  simp only [accepted, run_iff, left_id, hc]
  grind

theorem unique_path (initial : Summary M → Prop) (w : List Nat)
    (b b' : Summary M) (p p' : List (State M))
    (h : accepted B test initial w b p) (h' : accepted B test initial w b' p') :
    b = b' ∧ p = p' := by
  rw [acceptance] at h h'
  grind

/-! ## Counting labelled paths

H need only contain the summaries of the suffixes of the word being counted.
Taking all generated summaries ensures this condition for all input words.
The transfer sums over possible next right summaries. The next left summary
is already fixed by the label. -/

variable (H : List (Summary M))

def covered : List Nat → Prop
  | [] => emptyS ∈ H
  | g::w => summary B (g::w) ∈ H ∧ covered w

theorem member {w : List Nat} (h : covered B H w) : summary B w ∈ H := by
  cases w with
  | nil => exact h
  | cons g w => exact h.1

theorem sum_focus {α : Type} [DecidableEq α] (L : List α) (f : α → Nat) (v : α)
    (nd : L.Nodup) (mem : v ∈ L) (zero : ∀ y : α, y ≠ v → f y = 0) :
    (L.map f).sum = f v := by
  have h : ∀ K : List α, (K.map f).sum = K.count v * f v := by
    intro K
    induction K with
    | nil => simp
    | cons x xs ih =>
      by_cases hx : x = v
      · subst x
        simp [ih, Nat.add_mul, Nat.add_comm]
      · simp [ih, hx, zero x hx]
  rw [h, nd.count, if_pos mem, Nat.one_mul]

variable [DecidablePred test]

/-- Transfer entry from (l,r) to (b,e) with the labels specified in order. -/
def entry (b : Summary M) : List Nat → Summary M → Summary M → Nat
  | [], l, r => if r = emptyS ∧ b = l ∧ test l then 1 else 0
  | g::w, l, r =>
    if test (mulS r l) then
      (H.map fun y =>
        if r = mulS (letter B g) y then entry b w (mulS l (letter B g)) y
        else 0).sum
    else 0

variable (initial : Summary M → Prop) [DecidablePred initial]

def contribution (w : List Nat) : Nat :=
  (H.map fun b => if initial b then entry B test H b w emptyS b else 0).sum

open Classical in
noncomputable def ind (p : Prop) : Nat := if p then 1 else 0
@[simp] theorem ind_true {p : Prop} (h : p) : ind p = 1 := by simp [ind,h]
@[simp] theorem ind_false {p : Prop} (h : ¬p) : ind p = 0 := by simp [ind,h]

theorem entry_exact (nd : H.Nodup) (b : Summary M) (w : List Nat)
    (hw : covered B H w) (l r : Summary M) :
    entry B test H b w l r =
    ind (r = summary B w ∧ b = mulS l (summary B w) ∧ checks B test l w) := by
  induction w generalizing l r with
  | nil =>
    simp only [entry, summary, right_id, checks, ind]
  | cons g w ih =>
    have hh : covered B H w := hw.2
    rw [entry]
    split
    next hi =>
      rw [sum_focus H _ (summary B w) nd (member B H hh)]
      · rw [ih hh, checks, summary, assocS l]
        split
        next hr =>
          rw [← hr]
          simp [hi]
        next hr => simp [hr]
      · intro y hy
        rw [ih hh]
        simp [hy]
    next hi =>
      symm
      apply ind_false
      rw [checks]
      grind

theorem contribution_exact (nd : H.Nodup) (w : List Nat) (hw : covered B H w) :
    contribution B test H initial w =
    ind (initial (summary B w) ∧ allRotations B test w) := by
  have hc : checks B test emptyS w ↔ allRotations B test w := by
    simpa [summary, allRotations] using checks_iff B test [] w
  rw [contribution, sum_focus H _ (summary B w) nd (member B H hw)]
  · rw [entry_exact B test H nd _ _ hw]
    split <;> simp_all
  · intro y hy
    rw [entry_exact B test H nd _ _ hw]
    simp [hy]

open Classical in
/-- Coefficient of a fixed total gap in the sum over any list of labelled
words. Taking the list of all k-letter words gives the fixed-length count.
Different words with the same summaries retain their separate contributions. -/
theorem coefficient_exact (nd : H.Nodup) (words : List (List Nat))
    (hw : ∀ w ∈ words, covered B H w) (a : Nat) :
    (words.map fun w => if w.sum = a then contribution B test H initial w
      else 0).sum =
    (words.filter fun w => decide (w.sum = a ∧ initial (summary B w) ∧
      allRotations B test w)).length := by
  induction words with
  | nil => rfl
  | cons w rest ih =>
    have h₁ : covered B H w := hw w (by simp)
    have h₂ : ∀ x ∈ rest, covered B H x := fun x hx => hw x (by simp [hx])
    rw [List.map_cons, List.sum_cons, contribution_exact B test H initial nd w h₁,
      ih h₂, List.filter_cons]
    by_cases h : w.sum = a
    · by_cases ok : initial (summary B w) ∧ allRotations B test w
      · simp [h, ok, Nat.add_comm]
      · simp [h, ok]
    · simp [h]

end MirrorTransfer
