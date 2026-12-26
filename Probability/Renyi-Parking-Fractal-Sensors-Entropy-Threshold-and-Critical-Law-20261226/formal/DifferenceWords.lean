import Std

/-!
# A finite experiment for three bit strings

Each column contains the three bits in left, center, right order.
We retain their consecutive signed differences. The lists below
enumerate possibilities rather than simulating random draws.
-/

namespace Fractal

abbrev Column := Bool × Bool × Bool

inductive Symbol where
  | flat | upRight | bendUp | upLeft | downLeft | bendDown | downRight
  deriving DecidableEq, Repr

open Symbol

def columns : List Column :=
  [(false,false,false), (false,false,true), (false,true,false), (false,true,true),
   (true,false,false), (true,false,true), (true,true,false), (true,true,true)]

def symbols : List Symbol := [flat, upRight, bendUp, upLeft, downLeft, bendDown, downRight]

def difference : Column → Symbol
  | (false,false,false) => flat
  | (false,false,true) => upRight
  | (false,true,false) => bendUp
  | (false,true,true) => upLeft
  | (true,false,false) => downLeft
  | (true,false,true) => bendDown
  | (true,true,false) => downRight
  | (true,true,true) => flat

def vector : Symbol → Int × Int
  | flat => (0,0)
  | upRight => (0,1)
  | bendUp => (1,-1)
  | upLeft => (1,0)
  | downLeft => (-1,0)
  | bendDown => (-1,1)
  | downRight => (0,-1)

def bit (b : Bool) : Int := if b then 1 else 0

theorem vector_correct (l c r : Bool) :
    vector (difference (l,c,r)) = (bit c - bit l, bit r - bit c) := by
  cases l <;> cases c <;> cases r <;> rfl

theorem vector_injective {a b : Symbol} (h : vector a = vector b) : a = b := by
  cases a <;> cases b <;> revert h <;> decide

theorem column_mem (x : Column) : x ∈ columns := by
  rcases x with ⟨l,c,r⟩
  cases l <;> cases c <;> cases r <;> decide

theorem symbol_mem (d : Symbol) : d ∈ symbols := by cases d <;> decide

theorem alphabets :
    columns.Nodup ∧ columns.length = 8 ∧ symbols.Nodup ∧ symbols.length = 7 := by
  decide

def fiber (d : Symbol) : List Column := columns.filter fun x => decide (difference x = d)

theorem fiber_mem {d : Symbol} {x : Column} :
    x ∈ fiber d ↔ difference x = d := by
  simp [fiber, column_mem]

theorem fiber_count (d : Symbol) :
    (fiber d).length = if d = flat then 2 else 1 := by cases d <;> decide

theorem fiber_nodup (d : Symbol) : (fiber d).Nodup := by cases d <;> decide

/-- One factor for each of the eight equiprobable input columns. -/
theorem multiplicity_product :
    (columns.map fun x => (fiber (difference x)).length).foldr Nat.mul 1 = 4 := by
  rfl

/-- Prefix each tail by every allowed first letter. -/
def prependAll {α : Type} (heads : List α) (tails : List (List α)) : List (List α) :=
  heads.flatMap fun d => tails.map (List.cons d)

theorem prepend_mem {α : Type} {hs : List α} {ts : List (List α)} {d : α} {w : List α} :
    d :: w ∈ prependAll hs ts ↔ d ∈ hs ∧ w ∈ ts := by
  simp [prependAll]

theorem nil_not_mem {α : Type} (hs : List α) (ts : List (List α)) :
    [] ∉ prependAll hs ts := by simp [prependAll]

theorem prepend_length {α : Type} (hs : List α) (ts : List (List α)) :
    (prependAll hs ts).length = hs.length * ts.length := by
  unfold prependAll
  induction hs with
  | nil => simp
  | cons h hs ih => simp [ih, Nat.succ_mul, Nat.add_comm]

theorem prepend_nodup {α : Type} {hs : List α} {ts : List (List α)}
    (h : hs.Nodup) (t : ts.Nodup) : (prependAll hs ts).Nodup := by
  apply List.pairwise_flatMap.mpr
  constructor
  · intro d _
    apply List.pairwise_map.mpr
    apply List.Pairwise.imp _ t
    intro x y ne eq
    exact ne (List.cons.inj eq).2
  · apply List.Pairwise.imp _ h
    intro a b ne x hx y hy eq
    obtain ⟨u,_,rfl⟩ := List.mem_map.mp hx
    obtain ⟨v,_,rfl⟩ := List.mem_map.mp hy
    exact ne (List.cons.inj eq).1

def words : Nat → List (List Symbol)
  | 0 => [[]]
  | n+1 => prependAll symbols (words n)

def sources : Nat → List (List Column)
  | 0 => [[]]
  | n+1 => prependAll columns (sources n)

theorem word_mem {n : Nat} {w : List Symbol} : w ∈ words n ↔ w.length = n := by
  induction n generalizing w with
  | zero => simp [words]
  | succ n ih =>
    cases w with
    | nil => simp [words, nil_not_mem]
    | cons d w => simp [words, prepend_mem, symbol_mem, ih]

theorem source_mem {n : Nat} {u : List Column} : u ∈ sources n ↔ u.length = n := by
  induction n generalizing u with
  | zero => simp [sources]
  | succ n ih =>
    cases u with
    | nil => simp [sources, nil_not_mem]
    | cons x u => simp [sources, prepend_mem, column_mem, ih]

theorem word_count (n : Nat) : (words n).Nodup ∧ (words n).length = 7^n := by
  induction n with
  | zero => simp [words]
  | succ n ih =>
    rw [words]
    exact ⟨prepend_nodup alphabets.2.2.1 ih.1, by
      rw [prepend_length, ih.2, alphabets.2.2.2, Nat.pow_succ, Nat.mul_comm]⟩

theorem source_count (n : Nat) : (sources n).Nodup ∧ (sources n).length = 8^n := by
  induction n with
  | zero => simp [sources]
  | succ n ih =>
    rw [sources]
    exact ⟨prepend_nodup alphabets.1 ih.1, by
      rw [prepend_length, ih.2, alphabets.2.1, Nat.pow_succ, Nat.mul_comm]⟩

def zeros : List Symbol → Nat
  | [] => 0
  | d::w => if d = flat then zeros w + 1 else zeros w

def preimages : List Symbol → List (List Column)
  | [] => [[]]
  | d::w => prependAll (fiber d) (preimages w)

theorem zero_bound (w : List Symbol) : zeros w ≤ w.length := by
  induction w with
  | nil => exact Nat.le_refl 0
  | cons d w ih => rw [zeros, List.length_cons]; split <;> omega

theorem preimage_mem {u : List Column} {w : List Symbol} :
    u ∈ preimages w ↔ u.map difference = w := by
  induction w generalizing u with
  | nil => simp [preimages]
  | cons d w ih =>
    cases u with
    | nil => simp [preimages, nil_not_mem]
    | cons x u => simp [preimages, prepend_mem, fiber_mem, ih]

theorem preimage_nodup (w : List Symbol) : (preimages w).Nodup := by
  induction w with
  | nil => simp [preimages]
  | cons d w ih => exact prepend_nodup (fiber_nodup d) ih

theorem preimage_count (w : List Symbol) : (preimages w).length = 2^(zeros w) := by
  induction w with
  | nil => rfl
  | cons d w ih =>
    rw [preimages, prepend_length, fiber_count, ih, zeros]
    by_cases e : d = flat
    · rw [if_pos e, if_pos e, Nat.pow_succ, Nat.mul_comm]
    · rw [if_neg e, if_neg e, Nat.one_mul]

/-- The base-two information of the particular output word. -/
def information (w : List Symbol) : Nat := 3*w.length - zeros w

/-- Exact integer version of probability 2^(-information). -/
theorem word_mass (w : List Symbol) :
    (preimages w).length * 2^(information w) = (sources w.length).length := by
  have := zero_bound w
  rw [preimage_count, ← Nat.pow_add, (source_count w.length).2]
  have e : zeros w + information w = 3*w.length := by unfold information; omega
  rw [e, Nat.pow_mul]

end Fractal
