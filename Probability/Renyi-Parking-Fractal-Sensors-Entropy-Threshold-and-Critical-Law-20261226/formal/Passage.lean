import Histograms
import CenteredWalk

/-!
# First passage for the centered information walk

Each step has value +1 on six columns and -3 on two. The walk therefore
cannot cross a positive integer upward without first hitting it. The
proof works with counts of words and uses the Pascal recurrence.
-/

namespace Fractal

open Symbol

/-- All proper prefixes stay strictly below the indicated level. -/
def Below (level : Int) (u : List Column) : Prop :=
  ∀ pre rest, pre ++ rest = u → rest ≠ [] → walk (pre.map difference) < level

theorem below_nil (level : Int) : Below level [] := by
  intro pre rest eq ne
  exact False.elim (ne (List.append_eq_nil_iff.mp eq).2)

theorem below_cons (level : Int) (x : Column) (u : List Column) :
    Below level (x::u) ↔ 0 < level ∧ Below (level - step (difference x)) u := by
  constructor
  · intro h
    refine ⟨h [] (x::u) rfl (by simp), ?_⟩
    intro pre rest eq ne
    have lt := h (x::pre) rest (by simp [eq]) ne
    rw [List.map_cons, walk_cons] at lt
    omega
  · rintro ⟨pos, h⟩ pre rest eq ne
    cases pre with
    | nil => exact pos
    | cons d pre =>
      rw [List.cons_append, List.cons.injEq] at eq
      have lt := h pre rest eq.2 ne
      rw [List.map_cons, walk_cons, eq.1]
      omega

def first : Nat → List Column → Bool
  | m, [] => decide (m = 0)
  | 0, _::_ => false
  | m+1, x::u => if difference x = flat then first (m+4) u else first m u

theorem first_iff (m : Nat) (u : List Column) :
    first m u = true ↔
      walk (u.map difference) = (m : Int) ∧ Below m u := by
  induction u generalizing m with
  | nil =>
    have := below_nil m
    simp [first, walk, zeros, this, eq_comm]
    omega
  | cons x u ih =>
    rw [below_cons, List.map_cons, walk_cons]
    cases m with
    | zero => simp [first]
    | succ m =>
      rw [first]
      by_cases hz : difference x = flat
      · rw [if_pos hz, ih, step, if_pos hz,
          show ((m+1 : Nat) : Int) - -3 = ((m+4 : Nat) : Int) by omega]
        simp only [show 0 < ((m+1 : Nat) : Int) by omega, true_and]
        exact and_congr (by omega) Iff.rfl
      · rw [if_neg hz, ih, step, if_neg hz,
          show ((m+1 : Nat) : Int) - 1 = (m : Int) by omega]
        simp only [show 0 < ((m+1 : Nat) : Int) by omega, true_and]
        exact and_congr (by omega) Iff.rfl

def passages (n m : Nat) : List (List Column) := (sources n).filter (first m)

theorem passage_mem {n m : Nat} {u : List Column} :
    u ∈ passages n m ↔
      u.length = n ∧ walk (u.map difference) = (m : Int) ∧ Below m u := by
  simp only [passages, List.mem_filter, source_mem, first_iff]

theorem passage_nodup (n m : Nat) : (passages n m).Nodup := by
  have h := (source_count n).1
  have g := List.pairwise_filter (p := fun u => first m u = true)
    (l := sources n) (R := fun x y => x ≠ y)
  simpa [passages, List.Nodup] using g.mpr (List.Pairwise.imp (fun he _ _ => he) h)

theorem endpoint_mem {n m k : Nat} {u : List Column} (eq : n = m + 4*k) :
    u ∈ inputClass n k ↔ u.length = n ∧ walk (u.map difference) = (m : Int) := by
  rw [input_class_mem]
  unfold walk
  rw [List.length_map]
  omega

theorem impossible_length (n m : Nat) (off : ¬ ∃ k, n = m + 4*k) :
    passages n m = [] := by
  cases eq : passages n m with
  | nil => rfl
  | cons x xs =>
    have h : x ∈ passages n m := by rw [eq]; simp
    obtain ⟨hn, hw, _⟩ := passage_mem.mp h
    unfold walk at hw
    rw [List.length_map] at hw
    exact False.elim (off ⟨zeros (x.map difference), by omega⟩)

theorem passage_step (n m : Nat) :
    (passages (n+1) (m+1)).length =
      6*(passages n m).length + 2*(passages n (m+4)).length := by
  unfold passages
  rw [sources]
  simp only [prependAll, columns, List.flatMap_cons, List.flatMap_nil,
    List.filter_append, List.filter_map, List.length_append, List.length_map,
    Function.comp_def, first, difference, reduceCtorEq, if_true, if_false,
    List.filter_nil, List.length_nil]
  change _ = 6*(List.filter (fun x => first m x) (sources n)).length + 2*(List.filter (fun x => first (m+4) x) (sources n)).length
  omega

theorem fastest_passage (n : Nat) : (passages n n).length = 6^n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    have h := impossible_length n (n+4) (by rintro ⟨k,hk⟩; omega)
    rw [passage_step, h, ih, Nat.pow_succ, Nat.mul_comm 6]
    simp


private theorem choose_add (n k : Nat) : choose (n+1) (k+1) = choose n k + choose n (k+1) := by
  rw [choose]

theorem choose_ratio (n k : Nat) :
    (k+1) * choose (n+1) (k+1) = (n+1) * choose n k := by
  induction n generalizing k with
  | zero =>
    cases k with
    | zero => rfl
    | succ k => simp [choose]
  | succ n ih =>
    cases k with
    | zero =>
      have e := ih 0
      simp only [choose, Nat.one_mul, Nat.mul_one] at e ⊢
      omega
    | succ k =>
      rw [choose_add (n+1) (k+1), Nat.mul_add, ih (k+1),
        Nat.succ_mul (k+1) (choose (n+1) (k+1)), ih k,
        Nat.succ_mul (n+1), choose_add n k, Nat.mul_add]
      omega

theorem endpoint_split (n k : Nat) :
    (inputClass (n+1) (k+1)).length =
      6 * (inputClass n (k+1)).length + 2 * (inputClass n k).length := by
  simp only [input_class_count, choose_add n k, Nat.succ_sub_succ_eq_sub]
  rw [Nat.add_mul, Nat.add_mul, Nat.add_comm]
  have e : choose n (k+1) * 6^(n-k) = 6 * (choose n (k+1) * 6^(n-(k+1))) := by
    by_cases h : n ≤ k
    · rw [choose_vanish (show n < k+1 by omega)]
      simp
    · have q : 6^(n-k) = 6*6^(n-(k+1)) := by
        conv => lhs; rw [show n-k = n-(k+1)+1 by omega, Nat.pow_succ, Nat.mul_comm]
      rw [q, Nat.mul_left_comm 6]
  rw [e, Nat.pow_succ 2 k]
  ac_rfl

theorem endpoint_ratio (n k : Nat) :
    (n+1) * (2 * (inputClass n k).length) =
      (k+1) * (inputClass (n+1) (k+1)).length := by
  rw [input_class_count, input_class_count, Nat.succ_sub_succ_eq_sub, Nat.pow_succ 2 k,
    ← Nat.mul_assoc (k+1), ← Nat.mul_assoc (k+1), choose_ratio]
  ac_rfl

private theorem induction_step {n m k F U V : Nat}
    (pos : 0 < n) (eq : n = m+4*k)
    (hf : n*F = m*U + (m+4)*V) (hv : (n+1)*V = k*(U+V)) :
    (n+1)*F = (m+1)*(U+V) := by
  have e : (n+1)*m + 4*k = n*(m+1) := by
    rw [Nat.succ_mul, Nat.mul_succ n]
    omega
  have h : n*F = m*(U+V)+4*V := by
    rw [Nat.mul_add]
    rw [Nat.add_mul m 4] at hf
    omega
  apply Nat.mul_left_cancel pos
  rw [Nat.mul_left_comm n (n+1), h, Nat.mul_add (n+1), Nat.mul_left_comm (n+1) 4,
    hv, ← Nat.mul_assoc 4 k, ← Nat.mul_assoc (n+1) m, ← Nat.add_mul, e, Nat.mul_assoc]

/-- For a positive target m, first hitting it at time n has probability
    m/n times that of merely ending there. Both sides here count the
    equiprobable inputs, with the denominator n cleared. -/
theorem first_passage_count {n m k : Nat} (eq : n = m + 4*k) :
    n * (passages n m).length = m * (inputClass n k).length := by
  induction n generalizing m k with
  | zero =>
    have h : m = 0 := by omega
    rw [h, Nat.zero_mul, Nat.zero_mul]
  | succ n ih =>
    cases m with
    | zero =>
      have empty : passages (n+1) 0 = [] := by
        cases h : passages (n+1) 0 with
        | nil => rfl
        | cons u us =>
          have mem : u ∈ passages (n+1) 0 := by rw [h]; simp
          obtain ⟨len, _, below⟩ := passage_mem.mp mem
          have ne : u ≠ [] := by intro nil; simp [nil] at len
          have invalid : (0 : Int) < (0 : Int) := below [] u rfl ne
          omega
      rw [empty]
      simp
    | succ m =>
      cases k with
      | zero =>
        have e : n=m := by omega
        subst m
        rw [fastest_passage, input_class_count]
        simp [choose]
      | succ k =>
        have hl := ih (m:=m) (k:=k+1) (by omega)
        have hr := ih (m:=m+4) (k:=k) (by omega)
        rw [passage_step, endpoint_split]
        apply induction_step (k:=k+1) (by omega) (by omega) _ (by rw [← endpoint_split, endpoint_ratio])
        rw [Nat.mul_add, Nat.mul_left_comm n 6, Nat.mul_left_comm n 2, hl, hr]
        ac_rfl

theorem ballot {n m k : Nat} (eq : n = m + 4*k) :
    n * (passages n m).length = m * (choose n k * 6^(n-k) * 2^k) := by
  rw [first_passage_count eq, input_class_count]

end Fractal
