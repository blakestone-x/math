import CenteredWalk
import Separation

/-!
# Favorable digits and a geometric bound on missed heights

For prescribed up/down signs, count all input strings and the strings
for which no favorable digit lands above a prescribed integer. This
implements conditioning by explicit finite fibers.
-/

namespace Fractal

open Symbol

def good (d : Symbol) : Bool := d == upRight || d == upLeft

def opponent (d : Symbol) : Symbol :=
  if d = upRight then downLeft else downRight

theorem good_coordinate {d : Symbol} (ok : good d = true) (axis : Bool) :
    coord axis (opponent d) < coord axis d := by
  cases d <;> cases axis <;> revert ok <;> decide

/-- Every tail of the competitor stays strictly below the true word
    in both coordinates after this first differing symbol. -/
theorem good_separation {A B : Int} (hA : 3*B < A) (hB : 0 < B)
    {d : Symbol} (ok : good d = true) {x y : List Symbol} (eq : y.length = x.length)
    (axis : Bool) :
    (A-3*B)*A^x.length + 2*B^(x.length+1) ≤
      signedGap A B axis (d::x) (opponent d::y) :=
  gap_lower hA hB (good_coordinate ok axis) eq

def upward (x : Column) : Bool := difference x != flat
def inc (b : Bool) : Int := if b then 1 else -3

theorem step_eq (x : Column) : step (difference x) = inc (upward x) := by
  rcases x with ⟨l,c,r⟩
  cases l <;> cases c <;> cases r <;> rfl

theorem good_step {x : Column} (ok : good (difference x) = true) :
    upward x = true := by
  rcases x with ⟨l,c,r⟩
  cases l <;> cases c <;> cases r <;> revert ok <;> decide

def choices (b : Bool) : List Column := columns.filter fun x => upward x == b

def badUp : List Column := (choices true).filter fun x => !good (difference x)

theorem choice_counts :
    (choices true).length = 6 ∧ (choices false).length = 2 ∧ badUp.length = 4 := by
  decide

theorem choices_mem {x : Column} {b : Bool} :
    x ∈ choices b ↔ upward x = b := by
  simp [choices, column_mem]

def danger (k h : Int) (b : Bool) : Bool := b && decide (k < h+1)

def allowed (k h : Int) (b : Bool) : List Column :=
  if danger k h b then badUp else choices b

theorem allowed_mem {x : Column} {b : Bool} {k h : Int} :
    x ∈ allowed k h b ↔ upward x = b ∧ (good (difference x) = true → h+1 ≤ k) := by
  cases b with
  | false =>
    simp only [allowed, danger, Bool.false_and, Bool.false_eq_true, if_false, choices_mem]
    exact ⟨fun no => ⟨no, fun ok => by have := good_step ok; simp_all⟩, And.left⟩
  | true =>
    by_cases late : k < h+1
    · simp [allowed, danger, late, badUp, choices_mem, show ¬ h+1 ≤ k by omega]
    · simp [allowed, danger, late, choices_mem, show h+1 ≤ k by omega]

def paths : List Bool → List (List Column)
  | [] => [[]]
  | b::p => prependAll (choices b) (paths p)

def safePaths (k : Int) : Int → List Bool → List (List Column)
  | _, [] => [[]]
  | h, b::p => prependAll (allowed k h b) (safePaths k (h+inc b) p)

def Avoids (k h : Int) (u : List Column) : Prop :=
  ∀ pre x tail, pre ++ x::tail = u → good (difference x) = true →
    h + walk (pre.map difference) + 1 ≤ k

theorem avoids_nil (k h : Int) : Avoids k h [] := by
  intro pre x tail eq _
  simp at eq

theorem avoids_cons (k h : Int) (x : Column) (u : List Column) :
    Avoids k h (x::u) ↔
    (good (difference x) = true → h+1 ≤ k) ∧ Avoids k (h+inc (upward x)) u := by
  constructor
  · intro safe
    constructor
    · intro ok
      have b := safe [] x u rfl ok
      simpa [walk, zeros] using b
    · intro pre y tail eq ok
      have b := safe (x::pre) y tail (by simp [eq]) ok
      rw [List.map_cons, walk_cons, step_eq] at b
      omega
  · rintro ⟨head, rest⟩ pre y tail eq ok
    cases pre with
    | nil =>
      rw [List.nil_append, List.cons.injEq] at eq
      rw [eq.1] at ok
      simpa [walk, zeros] using head ok
    | cons z pre =>
      rw [List.cons_append, List.cons.injEq] at eq
      have b := rest pre y tail eq.2 ok
      rw [List.map_cons, walk_cons, step_eq, eq.1]
      omega

theorem paths_mem {u : List Column} {p : List Bool} :
    u ∈ paths p ↔ u.map upward = p := by
  induction p generalizing u with
  | nil => simp [paths]
  | cons b p ih =>
    cases u with
    | nil => simp [paths, nil_not_mem]
    | cons x u => simp [paths, prepend_mem, choices_mem, ih]

theorem safe_paths_mem {u : List Column} {p : List Bool} {k h : Int} :
    u ∈ safePaths k h p ↔ u.map upward = p ∧ Avoids k h u := by
  induction p generalizing h u with
  | nil =>
    cases u with
    | nil => simp [safePaths, avoids_nil]
    | cons => simp [safePaths]
  | cons b p ih =>
    cases u with
    | nil => simp [safePaths, nil_not_mem]
    | cons x u =>
      rw [safePaths, prepend_mem, allowed_mem, ih, List.map_cons, List.cons.injEq,
        avoids_cons]
      constructor
      · rintro ⟨⟨eq, a⟩, rest, b'⟩
        subst b
        exact ⟨⟨rfl,rest⟩, a, b'⟩
      · rintro ⟨⟨eq, rest⟩, a, b'⟩
        subst b
        exact ⟨⟨rfl, a⟩, rest, b'⟩

theorem paths_nodup (p : List Bool) : (paths p).Nodup := by
  induction p with
  | nil => simp [paths]
  | cons b p ih => exact prepend_nodup (by cases b <;> decide : (choices b).Nodup) ih

theorem safe_paths_nodup (k h : Int) (p : List Bool) : (safePaths k h p).Nodup := by
  induction p generalizing h with
  | nil => simp [safePaths]
  | cons b p ih =>
    apply prepend_nodup _ (ih _)
    unfold allowed
    split
    · decide
    · cases b <;> decide

/-- Maximum height including the starting height. -/
def top : Int → List Bool → Int
  | h, [] => h
  | h, b::p => max h (top (h+inc b) p)

theorem height_bound (h : Int) (pre tail : List Column) :
    h + walk (pre.map difference) ≤ top h ((pre++tail).map upward) := by
  induction pre generalizing h with
  | nil =>
    simp only [List.map_nil, List.nil_append, walk, zeros, List.length_nil]
    cases tail.map upward <;> rw [top] <;> omega
  | cons x pre ih =>
    rw [List.map_cons, walk_cons, step_eq, List.cons_append, List.map_cons, top]
    have := ih (h+inc (upward x))
    omega

theorem height_attained (h : Int) (u : List Column) :
    ∃ pre tail, pre ++ tail = u ∧ top h (u.map upward) = h + walk (pre.map difference) := by
  induction u generalizing h with
  | nil => exact ⟨[], [], rfl, by simp [top, walk, zeros]⟩
  | cons x u ih =>
    rw [List.map_cons, top]
    by_cases le : top (h+inc (upward x)) (u.map upward) ≤ h
    · exact ⟨[], x::u, rfl, by simp only [List.map_nil, walk, zeros, List.length_nil]; omega⟩
    · obtain ⟨pre, tail, eq, peak⟩ := ih (h+inc (upward x))
      refine ⟨x::pre, tail, by simp [eq], ?_⟩
      rw [List.map_cons, walk_cons, step_eq]
      omega

def opportunities (k : Int) : Int → List Bool → Nat
  | _, [] => 0
  | h, b::p => opportunities k (h+inc b) p + if danger k h b then 1 else 0

theorem height_opportunities (k h : Int) (p : List Bool) :
    top h p ≤ max h k + (opportunities k h p : Int) := by
  induction p generalizing h with
  | nil => rw [top, opportunities]; omega
  | cons b p ih =>
    have := ih (h+inc b)
    rw [top, opportunities]
    cases b <;> simp only [inc, danger, Bool.false_eq_true, if_true, if_false,
      Bool.true_and, Bool.false_and, decide_eq_true_eq] at *
    · omega
    · split <;> omega

theorem safe_ratio (k h : Int) (p : List Bool) :
    3^(opportunities k h p) * (safePaths k h p).length =
    2^(opportunities k h p) * (paths p).length := by
  induction p generalizing h with
  | nil => rfl
  | cons b p ih =>
    rw [opportunities, safePaths, paths, prepend_length, prepend_length]
    have eq := ih (h+inc b)
    unfold allowed
    split
    · rename_i e
      have up : b = true := (Bool.and_eq_true _ _ |>.mp e).1
      subst b
      rw [choice_counts.2.2, choice_counts.1, Nat.pow_succ, Nat.pow_succ]
      calc
        _ = 12 * (3^opportunities k (h+inc true) p *
            (safePaths k (h+inc true) p).length) := by
            rw [show 12 = 3*4 by decide]; ac_rfl
        _ = _ := by rw [eq, show 12 = 2*6 by decide]; ac_rfl
    · rw [Nat.add_zero, Nat.mul_left_comm, eq, Nat.mul_left_comm]

/-- Conditional on the entire up/down path, missing all favorable
    heights above k has probability at most (2/3)^((maximum-k)_+). -/
theorem missed_heights (k : Nat) (p : List Bool) :
    let r := (top 0 p - (k : Int)).toNat
    3^r * (safePaths k 0 p).length ≤ 2^r * (paths p).length := by
  intro r
  have le : r ≤ opportunities k 0 p := by
    have := height_opportunities k 0 p
    unfold r
    omega
  obtain ⟨a, ea⟩ := Nat.exists_eq_add_of_le le
  have eq := safe_ratio k 0 p
  rw [ea, Nat.pow_add, Nat.pow_add, Nat.mul_comm (3^r), Nat.mul_comm (2^r),
    Nat.mul_assoc, Nat.mul_assoc] at eq
  apply Nat.le_of_mul_le_mul_left _ (Nat.pow_pos (n:=a) (by decide : 0 < 2))
  rw [← eq]
  exact Nat.mul_le_mul_right _ (Nat.pow_le_pow_left (by decide : 2 ≤ 3) a)

end Fractal
