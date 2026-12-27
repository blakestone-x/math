/- Actual two-layer wildcard edge coloring and odd closed walk contraction.
Crawford–Dawkins–Heath–Henderschedt–Schwieder arXiv:2612.40025v1 §2.
Finite coloring and simple graph walks, with independent odd cycle extraction.
No formal Ramsey existence/monotonicity, pruning upper or Steiner asymptotic claim. -/
import Mathlib.Combinatorics.SimpleGraph.Paths
import Mathlib.Combinatorics.SimpleGraph.Walk.Decomp
import Mathlib.Tactic
namespace WildMatching
def MonoCopy {V W C : Type*} (H : SimpleGraph V) (col : W → W → C)
    (ok : C → Prop) : Prop :=
  ∃ f : V ↪ W, ∀ ⦃x y⦄, H.Adj x y → ok (col (f x) (f y))

def NoBipartition {V : Type*} (H : SimpleGraph V) : Prop :=
  ∀ b : V → Bool, ∃ x y, H.Adj x y ∧ b x = b y

def MatchingImmune {V : Type*} (H : SimpleGraph V) : Prop :=
  ∀ b : V → Bool, (∃ x y, b x ≠ b y) →
    ∃ x y z, H.Adj x y ∧ H.Adj x z ∧ y ≠ z ∧ b x ≠ b y ∧ b x ≠ b z

inductive WildColor (C : Type*)
| old : C → WildColor C
| new : WildColor C
| wild : WildColor C
deriving DecidableEq

variable {V W C : Type*} [DecidableEq W]
def twoCopy (col : W → W → C) (x y : Bool × W) : WildColor C :=
  if x.1 = y.1 then .old (col x.2 y.2)
  else if x.2 = y.2 then .wild else .new

def Accept (c : Option C) (d : WildColor C) : Prop :=
  d = .wild ∨ d = (match c with | none => .new | some a => .old a)

theorem twoCopy_symmetric (col : W → W → C) (h : ∀ x y, col x y = col y x)
    (x y : Bool × W) : twoCopy col x y = twoCopy col y x := by
  unfold twoCopy
  simp only [eq_comm (a := x.1) (b := y.1), eq_comm (a := x.2) (b := y.2), h x.2 y.2]

theorem twoCopy_wild_iff (col : W → W → C) (x y : Bool × W) :
    twoCopy col x y = .wild ↔ y = (!x.1, x.2) := by
  rcases x with ⟨a,x⟩
  rcases y with ⟨b,y⟩
  cases a <;> cases b <;> simp [twoCopy, eq_comm]

theorem new_no_copy (H : SimpleGraph V) (h : NoBipartition H) (col : W → W → C) :
    ¬ MonoCopy H (twoCopy col) (Accept none) := by
  rintro ⟨f, hf⟩
  obtain ⟨x,y,hxy,heq⟩ := h (fun x => (f x).1)
  have hh := hf hxy
  simp [Accept, twoCopy, heq] at hh

theorem old_no_copy (H : SimpleGraph V) (h : MatchingImmune H) (col : W → W → C)
    (c : C) (hc : ¬ MonoCopy H col (· = c)) :
    ¬ MonoCopy H (twoCopy col) (Accept (some c)) := by
  rintro ⟨f,hf⟩
  by_cases hsplit : ∃ x y, (f x).1 ≠ (f y).1
  · obtain ⟨x,y,z,hxy,hxz,hyz,hby,hbz⟩ := h (fun x => (f x).1) hsplit
    have wy := hf hxy
    have wz := hf hxz
    have ey : twoCopy col (f x) (f y) = .wild := by
      by_cases hh : (f x).2 = (f y).2 <;> simp_all [Accept, twoCopy]
    have ez : twoCopy col (f x) (f z) = .wild := by
      by_cases hh : (f x).2 = (f z).2 <;> simp_all [Accept, twoCopy]
    exact hyz (f.injective ((twoCopy_wild_iff col _ _).mp ey |>.trans ((twoCopy_wild_iff col _ _).mp ez).symm))
  · push Not at hsplit
    apply hc
    refine ⟨⟨fun x => (f x).2, ?_⟩, ?_⟩
    · intro x y hxy
      apply f.injective
      exact Prod.ext (hsplit x y) hxy
    · intro x y hxy
      simpa [Accept, twoCopy, hsplit x y] using hf hxy

theorem two_copy_no_wild_mono (H : SimpleGraph V) (hb : NoBipartition H)
    (hm : MatchingImmune H) (col : W → W → C)
    (hc : ∀ c, ¬ MonoCopy H col (· = c)) :
    ∀ c, ¬ MonoCopy H (twoCopy col) (Accept c) := by
  intro c
  cases c with
  | none => exact new_no_copy H hb col
  | some c => exact old_no_copy H hm col c (hc c)

theorem perfect_twin_matching (col : W → W → C) :
    ∃ mate : Bool × W → Bool × W, Function.Involutive mate ∧
      (∀ x, mate x ≠ x) ∧ ∀ x y, twoCopy col x y = .wild ↔ y = mate x := by
  refine ⟨fun x => (!x.1,x.2), ?_, ?_, twoCopy_wild_iff col⟩
  · intro x; simp
  · intro x he
    have h := congrArg Prod.fst he
    cases x.1 <;> simp_all

variable {α : Type*} (G : SimpleGraph α)

def oldLift : SimpleGraph (Bool × α) where
  Adj x y := (x.1 = y.1 ∧ G.Adj x.2 y.2) ∨ (x.1 ≠ y.1 ∧ x.2 = y.2)
  symm := by intro x y h; rcases h with h|h
             · exact Or.inl ⟨h.1.symm,G.symm h.2⟩
             · exact Or.inr ⟨Ne.symm h.1,h.2.symm⟩
  loopless := ⟨by intro x h; rcases h with h|h
                  · exact G.irrefl h.2
                  · exact h.1 rfl⟩

def newLift : SimpleGraph (Bool × α) where
  Adj x y := x.1 ≠ y.1
  symm := by intro x y h; exact Ne.symm h
  loopless := ⟨by intro x h; exact h rfl⟩

def bitDiff (a b : Bool) : ℕ := if a = b then 0 else 1

theorem bitDiff_flip (a b c : Bool) (h : a ≠ b) :
    bitDiff a c + bitDiff b c = 1 := by
  cases a <;> cases b <;> cases c <;> simp_all [bitDiff]

open SimpleGraph in
theorem contractWalk {x y : Bool × α} (p : (oldLift G).Walk x y) :
    ∃ q : G.Walk x.2 y.2, q.length ≤ p.length ∧
      p.length % 2 = (q.length + bitDiff x.1 y.1) % 2 := by
  induction p with
  | nil => exact ⟨.nil, by simp, by simp [bitDiff]⟩
  | @cons u v w h p ih =>
    obtain ⟨q,hq,hpar⟩ := ih
    rcases h with h|h
    · refine ⟨.cons h.2 q, by simp; omega, ?_⟩
      simp [h.1]
      omega
    · refine ⟨q.copy h.2.symm rfl, ?_, ?_⟩
      · simp; omega
      · have hb := bitDiff_flip u.1 v.1 w.1 h.1
        simp only [Walk.length_cons, Walk.length_copy]
        omega

open SimpleGraph in
theorem newWalk_parity {x y : Bool × α} (p : (newLift (α := α)).Walk x y) :
    p.length % 2 = bitDiff x.1 y.1 := by
  induction p with
  | nil => simp [bitDiff]
  | @cons u v w h p ih =>
    change u.1 ≠ v.1 at h
    have hb := bitDiff_flip u.1 v.1 w.1 h
    simp only [Walk.length_cons]
    omega

open SimpleGraph in
theorem odd_closed_walk_contract {x : Bool × α} (p : (oldLift G).Walk x x)
    (h : Odd p.length) :
    ∃ q : G.Walk x.2 x.2, Odd q.length ∧ q.length ≤ p.length := by
  obtain ⟨q,hq,hp⟩ := contractWalk G p
  refine ⟨q, ?_, hq⟩
  simp [bitDiff] at hp
  rw [Nat.odd_iff] at *
  omega

open SimpleGraph in
theorem new_has_no_odd_closed_walk {x : Bool × α} (p : (newLift (α := α)).Walk x x) :
    ¬ Odd p.length := by
  have hp := newWalk_parity p
  simp [bitDiff] at hp
  rw [Nat.odd_iff] at *
  omega


open SimpleGraph in
theorem repeated_walk_split {x y : α} (p : G.Walk x y)
    (hn : ¬ p.IsPath) :
    ∃ (z : α) (a : G.Walk x z) (b : G.Walk z z) (c : G.Walk z y),
      p = a.append (b.append c) ∧ 0 < b.length := by
  classical
  induction p with
  | nil => simp at hn
  | @cons u v w h p ih =>
    by_cases hu : u ∈ p.support
    · refine ⟨u, .nil, .cons h (p.takeUntil u hu), p.dropUntil u hu, ?_, by simp⟩
      simp
    · have hp : ¬ p.IsPath := by
        intro hp
        apply hn
        simpa [Walk.isPath_def, hu] using hp
      obtain ⟨z,a,b,c,he,hb⟩ := ih hp
      exact ⟨z,.cons h a,b,c,by simpa using congrArg (Walk.cons h) he,hb⟩

open SimpleGraph in
theorem odd_walk_contains_short_odd_cycle {x : α} (p : G.Walk x x) (ho : Odd p.length) :
    ∃ (z : α) (q : G.Walk z z), q.IsCycle ∧ Odd q.length ∧ q.length ≤ p.length := by
  classical
  generalize hn : p.length = m
  induction m using Nat.strong_induction_on generalizing x with
  | h m ih =>
    cases p with
    | nil => simp at ho
    | @cons u v _ h p =>
      have h3 : 3 ≤ (Walk.cons h p).length := by
        have hp : 0 < p.length := by
          by_contra! hh
          have hpnil : v = x := Walk.eq_of_length_eq_zero (p := p) (Nat.eq_zero_of_le_zero hh)
          exact G.ne_of_adj h hpnil.symm
        rw [Nat.odd_iff] at ho
        simp at ho ⊢
        omega
      by_cases hp : p.IsPath
      · refine ⟨x, .cons h p, ?_, ho, hn.le⟩
        rw [Walk.isCycle_iff_isPath_tail_and_le_length]
        exact ⟨by simpa using hp,h3⟩
      · obtain ⟨z,a,b,c,he,hb⟩ := repeated_walk_split G p hp
        have hlen : p.length = a.length + b.length + c.length := by
          rw [he]; simp; omega
        have htot : m = p.length + 1 := by simpa using hn.symm
        by_cases hob : Odd b.length
        · obtain ⟨z,q,hq,hqo,hql⟩ := ih b.length (by omega) b hob rfl
          exact ⟨z,q,hq,hqo,by omega⟩
        · let r : G.Walk x x := .cons h (a.append c)
          have hrl : r.length = a.length + c.length + 1 := by simp [r]
          have hor : Odd r.length := by
            rw [Nat.odd_iff] at ho hob ⊢
            simp at ho
            omega
          obtain ⟨z,q,hq,hqo,hql⟩ := ih r.length (by omega) r hor rfl
          exact ⟨z,q,hq,hqo,by omega⟩

open SimpleGraph in
theorem old_odd_cycle_transfer {x : Bool × α} (p : (oldLift G).Walk x x)
    (ho : Odd p.length) :
    ∃ (z : α) (q : G.Walk z z), q.IsCycle ∧ Odd q.length ∧ q.length ≤ p.length := by
  obtain ⟨r,hr,hle⟩ := odd_closed_walk_contract G p ho
  obtain ⟨z,q,hq,hqo,hql⟩ := odd_walk_contains_short_odd_cycle G r hr
  exact ⟨z,q,hq,hqo,hql.trans hle⟩


def colorGraph (col : α → α → C) (hs : ∀ x y, col x y = col y x) (c : C) :
    SimpleGraph α where
  Adj x y := x ≠ y ∧ col x y = c
  symm := by intro x y h; exact ⟨Ne.symm h.1, (hs x y).symm.trans h.2⟩
  loopless := ⟨by intro x h; exact h.1 rfl⟩

theorem old_accept_iff [DecidableEq α] (col : α → α → C)
    (hs : ∀ x y, col x y = col y x) (c : C) (x y : Bool × α) :
    (x ≠ y ∧ Accept (some c) (twoCopy col x y)) ↔
      (oldLift (colorGraph col hs c)).Adj x y := by
  rcases x with ⟨a,x⟩
  rcases y with ⟨b,y⟩
  cases a <;> cases b <;> by_cases h : x = y <;> simp_all [Accept,twoCopy, oldLift,colorGraph]

theorem new_accept_iff [DecidableEq α] (col : α → α → C) (x y : Bool × α) :
    (x ≠ y ∧ Accept none (twoCopy col x y)) ↔ (newLift (α := α)).Adj x y := by
  rcases x with ⟨a,x⟩
  rcases y with ⟨b,y⟩
  cases a <;> cases b <;> by_cases h : x = y <;> simp_all [Accept,twoCopy,newLift]

def AvoidOdd (G : SimpleGraph α) (L : ℕ) : Prop :=
  ∀ x (p : G.Walk x x), p.IsCycle → Odd p.length → L < p.length

theorem old_lift_preserves_odd_cycle_avoidance (L : ℕ) (h : AvoidOdd G L) :
    AvoidOdd (oldLift G) L := by
  intro x p hp ho
  obtain ⟨z,q,hq,hqo,hle⟩ := old_odd_cycle_transfer G p ho
  exact (h z q hq hqo).trans_le hle

theorem new_lift_preserves_odd_cycle_avoidance (L : ℕ) :
    AvoidOdd (newLift (α := α)) L := by
  intro x p hp ho
  exact (new_has_no_odd_closed_walk p ho).elim


def acceptGraph [DecidableEq α] (col : α → α → C)
    (hs : ∀ x y, col x y = col y x) (c : Option C) : SimpleGraph (Bool × α) where
  Adj x y := x ≠ y ∧ Accept c (twoCopy col x y)
  symm := by intro x y h; exact ⟨Ne.symm h.1, by rw [twoCopy_symmetric col hs y x]; exact h.2⟩
  loopless := ⟨by intro x h; exact h.1 rfl⟩

theorem twoCopy_accept_graph [DecidableEq α] (col : α → α → C)
    (hs : ∀ x y, col x y = col y x) (c : Option C) :
    acceptGraph col hs c = (match c with
      | none => newLift
      | some a => oldLift (colorGraph col hs a)) := by
  ext x y
  cases c with
  | none => exact new_accept_iff col x y
  | some a => exact old_accept_iff col hs a x y

theorem odd_class_two_copy [DecidableEq α] (col : α → α → C)
    (hs : ∀ x y, col x y = col y x) (L : ℕ)
    (h : ∀ c, AvoidOdd (colorGraph col hs c) L) :
    ∀ c, AvoidOdd (acceptGraph col hs c) L := by
  intro c
  rw [twoCopy_accept_graph]
  cases c with
  | none => exact new_lift_preserves_odd_cycle_avoidance L
  | some a => exact old_lift_preserves_odd_cycle_avoidance _ L (h a)


theorem two_copy_card [Fintype α] : Fintype.card (Bool × α) = 2 * Fintype.card α := by
  simp

theorem triangle_not_bipartite : NoBipartition (⊤ : SimpleGraph (Fin 3)) := by
  intro b
  by_cases h01 : b 0 = b 1
  · exact ⟨0,1,by decide,h01⟩
  by_cases h02 : b 0 = b 2
  · exact ⟨0,2,by decide,h02⟩
  refine ⟨1,2,by decide,?_⟩
  cases h0 : b 0 <;> cases h1 : b 1 <;> cases h2 : b 2 <;> simp_all

theorem triangle_matching_immune : MatchingImmune (⊤ : SimpleGraph (Fin 3)) := by
  intro b h
  have h0 : b 0 = true ∨ b 0 = false := by cases b 0 <;> simp
  have h1 : b 1 = true ∨ b 1 = false := by cases b 1 <;> simp
  have h2 : b 2 = true ∨ b 2 = false := by cases b 2 <;> simp
  rcases h0 with h0|h0 <;> rcases h1 with h1|h1 <;> rcases h2 with h2|h2
  · obtain ⟨x,y,hxy⟩ := h
    fin_cases x <;> fin_cases y <;> simp_all
  · exact ⟨2,0,1,by decide,by decide,by decide,by simp [h0,h2],by simp [h1,h2]⟩
  · exact ⟨1,0,2,by decide,by decide,by decide,by simp [h0,h1],by simp [h1,h2]⟩
  · exact ⟨0,1,2,by decide,by decide,by decide,by simp [h0,h1],by simp [h0,h2]⟩
  · exact ⟨0,1,2,by decide,by decide,by decide,by simp [h0,h1],by simp [h0,h2]⟩
  · exact ⟨1,0,2,by decide,by decide,by decide,by simp [h0,h1],by simp [h1,h2]⟩
  · exact ⟨2,0,1,by decide,by decide,by decide,by simp [h0,h2],by simp [h1,h2]⟩
  · obtain ⟨x,y,hxy⟩ := h
    fin_cases x <;> fin_cases y <;> simp_all

theorem triangle_two_copy [DecidableEq α] (col : α → α → C)
    (hc : ∀ c, ¬ MonoCopy (⊤ : SimpleGraph (Fin 3)) col (· = c)) :
    ∀ c, ¬ MonoCopy (⊤ : SimpleGraph (Fin 3)) (twoCopy col) (Accept c) :=
  two_copy_no_wild_mono _ triangle_not_bipartite triangle_matching_immune col hc

end WildMatching

#print axioms WildMatching.MonoCopy
#print axioms WildMatching.NoBipartition
#print axioms WildMatching.MatchingImmune
#print axioms WildMatching.WildColor
#print axioms WildMatching.twoCopy
#print axioms WildMatching.Accept
#print axioms WildMatching.twoCopy_symmetric
#print axioms WildMatching.twoCopy_wild_iff
#print axioms WildMatching.new_no_copy
#print axioms WildMatching.old_no_copy
#print axioms WildMatching.two_copy_no_wild_mono
#print axioms WildMatching.perfect_twin_matching
#print axioms WildMatching.oldLift
#print axioms WildMatching.newLift
#print axioms WildMatching.bitDiff
#print axioms WildMatching.bitDiff_flip
#print axioms WildMatching.contractWalk
#print axioms WildMatching.newWalk_parity
#print axioms WildMatching.odd_closed_walk_contract
#print axioms WildMatching.new_has_no_odd_closed_walk
#print axioms WildMatching.repeated_walk_split
#print axioms WildMatching.odd_walk_contains_short_odd_cycle
#print axioms WildMatching.old_odd_cycle_transfer
#print axioms WildMatching.colorGraph
#print axioms WildMatching.old_accept_iff
#print axioms WildMatching.new_accept_iff
#print axioms WildMatching.AvoidOdd
#print axioms WildMatching.old_lift_preserves_odd_cycle_avoidance
#print axioms WildMatching.new_lift_preserves_odd_cycle_avoidance
#print axioms WildMatching.acceptGraph
#print axioms WildMatching.twoCopy_accept_graph
#print axioms WildMatching.odd_class_two_copy
#print axioms WildMatching.two_copy_card
#print axioms WildMatching.triangle_not_bipartite
#print axioms WildMatching.triangle_matching_immune
#print axioms WildMatching.triangle_two_copy
