import DifferenceWords

/-!
# Exact histograms by the number of zero symbols

The binomial coefficient is defined by Pascal's recurrence.
-/

namespace Fractal

def choose : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _+1 => 0
  | n+1, k+1 => choose n k + choose n (k+1)

theorem choose_vanish {n k : Nat} (h : n < k) : choose n k = 0 := by
  induction n generalizing k with
  | zero =>
    cases k with
    | zero => omega
    | succ k => rfl
  | succ n ih =>
    cases k with
    | zero => omega
    | succ k => rw [choose, ih (k:=k) (by omega), ih (k:=k+1) (by omega)]

def zeroClass (n k : Nat) : List (List Symbol) :=
  (words n).filter fun w => decide (zeros w = k)

theorem zero_class_mem {w : List Symbol} {n k : Nat} :
    w ∈ zeroClass n k ↔ w.length = n ∧ zeros w = k := by
  simp [zeroClass, word_mem]

theorem zero_class_nodup (n k : Nat) : (zeroClass n k).Nodup := by
  unfold zeroClass List.Nodup
  apply List.pairwise_filter.mpr
  exact List.Pairwise.imp (fun ne _ _ => ne) (word_count n).1

private theorem filt {α : Type} (xs : List α) : xs.filter (fun _ => false) = [] := by
  induction xs <;> simp_all

private theorem class_zero (n : Nat) :
    (zeroClass (n+1) 0).length = 6 * (zeroClass n 0).length := by
  unfold zeroClass
  rw [words]
  simp only [prependAll, symbols, List.flatMap_cons, List.flatMap_nil,
    List.filter_append, List.filter_map, List.length_append, List.length_map,
    Function.comp_def, zeros, reduceCtorEq, if_true, if_false, Nat.succ_ne_zero,
    decide_false, filt, List.filter_nil, List.length_nil]
  omega

private theorem class_step (n k : Nat) :
    (zeroClass (n+1) (k+1)).length = (zeroClass n k).length +
      6 * (zeroClass n (k+1)).length := by
  unfold zeroClass
  rw [words]
  simp only [prependAll, symbols, List.flatMap_cons, List.flatMap_nil,
    List.filter_append, List.filter_map, List.length_append, List.length_map,
    Function.comp_def, zeros, reduceCtorEq, if_true, if_false, Nat.add_right_cancel_iff,
    List.filter_nil, List.length_nil]
  omega

theorem zero_class_count (n k : Nat) :
    (zeroClass n k).length = choose n k * 6^(n-k) := by
  induction n generalizing k with
  | zero =>
    cases k with
    | zero => rfl
    | succ k => simp [zeroClass, words, zeros, choose]
  | succ n ih =>
    cases k with
    | zero =>
      rw [class_zero, ih]
      simp [choose, Nat.pow_succ, Nat.mul_comm]
    | succ k =>
      rw [class_step, ih, ih, choose, Nat.add_mul, Nat.succ_sub_succ_eq_sub]
      by_cases h : n ≤ k
      · rw [choose_vanish (show n < k+1 by omega), Nat.zero_mul, Nat.mul_zero, Nat.zero_mul]
      · have e : 6^(n-k) = 6*6^(n-(k+1)) := by
          conv => lhs; rw [show n-k = n-(k+1)+1 by omega, Nat.pow_succ, Nat.mul_comm]
        rw [e, Nat.mul_left_comm 6]

def inputClass (n k : Nat) : List (List Column) := (zeroClass n k).flatMap preimages

theorem input_class_mem {u : List Column} {n k : Nat} :
    u ∈ inputClass n k ↔ u.length = n ∧ zeros (u.map difference) = k := by
  simp [inputClass, zero_class_mem, preimage_mem]

theorem input_class_nodup (n k : Nat) : (inputClass n k).Nodup := by
  apply List.pairwise_flatMap.mpr
  constructor
  · exact fun w _ => preimage_nodup w
  · apply List.Pairwise.imp _ (zero_class_nodup n k)
    intro a b ne x hx y hy eq
    subst y
    exact ne ((preimage_mem.mp hx).symm.trans (preimage_mem.mp hy))

private theorem sum_rep (n v : Nat) : (List.replicate n v).sum = n * v := by
  induction n with
  | zero => simp
  | succ n ih => simp [List.replicate_succ, Nat.succ_mul, ih, Nat.add_comm]

theorem input_class_count (n k : Nat) :
    (inputClass n k).length = choose n k * 6^(n-k) * 2^k := by
  unfold inputClass
  rw [List.length_flatMap]
  have e : (zeroClass n k).map (fun w => (preimages w).length) =
      (zeroClass n k).map (fun _ => 2^k) := by
    apply List.map_congr_left
    intro w hw
    rw [preimage_count, (zero_class_mem.mp hw).2]
  rw [e, List.map_const', sum_rep, zero_class_count]

end Fractal
