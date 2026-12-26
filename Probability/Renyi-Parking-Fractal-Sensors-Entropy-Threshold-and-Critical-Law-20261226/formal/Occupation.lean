import Passage

/-!
# A finite-horizon occupation bound for the killed walk

The current state d is the distance below the absorbing ceiling. A
nonzero difference symbol decreases d by one and a zero increases it
by three. The barrier 4 min(d,k) controls three times the expected
number of visits to positive distance k, uniformly in the horizon.
-/

namespace Fractal

open Symbol

def reached : Nat → Nat → List Column → Bool
  | k, d, [] => decide (d = k)
  | _, 0, _::_ => false
  | k, d+1, x::u =>
      if difference x = flat then reached k (d+4) u else reached k d u

theorem reached_iff (k d : Nat) (u : List Column) :
    reached k d u = true ↔
      walk (u.map difference) = (d : Int) - k ∧ Below d u := by
  induction u generalizing d with
  | nil =>
    have b := below_nil d
    simp only [reached, decide_eq_true_eq, List.map_nil, walk, zeros, List.length_nil,
      b, and_true]
    omega
  | cons x u ih =>
    rw [below_cons, List.map_cons, walk_cons]
    cases d with
    | zero => simp [reached]
    | succ d =>
      rw [reached]
      simp only [show 0 < ((d+1 : Nat) : Int) by omega, true_and]
      by_cases h : difference x = flat
      · rw [if_pos h, ih, step, if_pos h,
          show ((d+1 : Nat) : Int) - -3 = ((d+4 : Nat) : Int) by omega]
        exact and_congr (by omega) Iff.rfl
      · rw [if_neg h, ih, step, if_neg h,
          show ((d+1 : Nat) : Int) - 1 = (d : Int) by omega]
        exact and_congr (by omega) Iff.rfl

/-- Include time zero and the final time. The previous theorem
    identifies each summand with a visit before absorption for k > 0. -/
def visits (k d : Nat) (u : List Column) : Nat :=
  ((List.range (u.length+1)).map fun j =>
    if reached k d (u.take j) then 1 else 0).sum

theorem visits_cons (k d : Nat) (x : Column) (u : List Column) :
    visits k (d+1) (x::u) =
      (if d+1 = k then 1 else 0) +
      (if difference x = flat then visits k (d+4) u else visits k d u) := by
  unfold visits
  rw [List.length_cons, List.range_succ_eq_map, List.map_cons, List.sum_cons, List.map_map]
  by_cases h : difference x = flat <;>
    simp only [Function.comp_def, List.take_zero, List.take_succ_cons, reached, h,
      if_true, if_false, decide_eq_true_eq]

private theorem sum_zero (n : Nat) :
    (List.replicate n (0 : Nat)).sum = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [List.replicate_succ, ih]

theorem visits_absorbed {k : Nat} (hk : 0 < k) (u : List Column) :
    visits k 0 u = 0 := by
  have e : ∀ v : List Column, reached k 0 v = false := by
    intro v
    cases v with
    | nil => simp [reached, show 0 ≠ k by omega]
    | cons => rfl
  simp only [visits, e, Bool.false_eq_true, if_false, List.map_const', sum_zero]

def visitTotal (n k d : Nat) : Nat := ((sources n).map (visits k d)).sum

private theorem sum_append (xs ys : List Nat) : (xs ++ ys).sum = xs.sum + ys.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih, Nat.add_assoc]

private theorem sum_shift {α : Type} (f : α → Nat) (xs : List α) (c : Nat) :
    (xs.map fun u => c + f u).sum = c*xs.length + (xs.map f).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    rw [List.map_cons, List.sum_cons, List.length_cons, Nat.mul_succ,
      List.map_cons, List.sum_cons, ih]
    omega

theorem occupation_step (n k d : Nat) :
    visitTotal (n+1) k (d+1) =
      8^(n+1) * (if d+1 = k then 1 else 0) +
      6 * visitTotal n k d + 2 * visitTotal n k (d+4) := by
  unfold visitTotal
  rw [sources, Nat.pow_succ, Nat.mul_right_comm]
  simp only [prependAll, columns, List.flatMap_cons, List.flatMap_nil, List.map_append,
    List.map_map, Function.comp_def, visits_cons, difference, reduceCtorEq, if_true,
    if_false, List.map_nil, sum_append, List.sum_nil]
  rw [sum_shift (visits k d), sum_shift (visits k (d+4)), (source_count n).2]
  rw [Nat.mul_comm (8^n)]
  omega

theorem barrier (d k : Nat) :
    3 * (if d+1 = k then 1 else 0) + 3 * min d k + min (d+4) k ≤
      4 * min (d+1) k := by
  split <;> omega

/-- After dividing by 3 times the number of equally likely input
    words, this gives the bound (4/3) min(d,k) for every horizon. -/
theorem occupation_bound (n d : Nat) {k : Nat} (hk : 0 < k) :
    3 * visitTotal n k d ≤ 4 * min d k * 8^n := by
  induction n generalizing d with
  | zero =>
    simp only [visitTotal, sources, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil,
      visits, List.length_nil, List.take_zero, Nat.pow_zero, Nat.mul_one]
    simp only [List.range_succ, List.range_zero, List.nil_append, List.map_cons, List.map_nil,
      List.sum_cons, List.sum_nil, List.take_zero, reached, decide_eq_true_eq]
    split <;> omega
  | succ n ih =>
    cases d with
    | zero =>
      have eq : visits k 0 = fun _ => 0 := by
        funext u
        exact visits_absorbed hk u
      simp [visitTotal, eq, List.map_const', sum_zero]
    | succ d =>
      rw [occupation_step, Nat.pow_succ, Nat.mul_right_comm (8^n), Nat.mul_comm (8^n),
        ← Nat.mul_assoc (4 * min (d+1) k)]
      have left := ih d
      have right := ih (d+4)
      have h := Nat.mul_le_mul_right (8^n) (barrier d k)
      simp only [Nat.add_mul, Nat.mul_assoc 3, Nat.mul_assoc 4] at left right h ⊢
      omega

end Fractal
