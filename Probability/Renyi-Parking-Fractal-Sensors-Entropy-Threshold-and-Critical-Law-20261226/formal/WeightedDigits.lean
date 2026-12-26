import DifferenceWords

/-!
# Biased digit masses

Give bit one weight p and bit zero weight q, so their probabilities
are p/(p+q) and q/(p+q) for positive p,q. All comparisons in this
module are integer identities or inequalities before division.
-/

namespace Fractal

open Symbol

def bitWeight (p q : Nat) (b : Bool) : Nat := if b then p else q

def columnWeight (p q : Nat) (x : Column) : Nat :=
  bitWeight p q x.1 * bitWeight p q x.2.1 * bitWeight p q x.2.2

def symbolWeight (p q : Nat) : Symbol → Nat
  | flat => p^3 + q^3
  | upRight | bendUp | downLeft => p * q^2
  | upLeft | bendDown | downRight => p^2 * q

theorem fiber_weight (p q : Nat) (d : Symbol) :
    ((fiber d).map (columnWeight p q)).sum = symbolWeight p q d := by
  cases d <;> simp [fiber, columns, difference, symbolWeight, columnWeight,
    bitWeight, Nat.pow_succ] <;> ac_rfl

theorem column_normalization (p q : Nat) :
    (columns.map (columnWeight p q)).sum = (p+q)^3 := by
  simp [columns, columnWeight, bitWeight, Nat.pow_succ, Nat.mul_add, Nat.add_mul]
  ac_rfl

theorem symbol_normalization (p q : Nat) :
    (symbols.map (symbolWeight p q)).sum = (p+q)^3 := by
  simp [symbols, symbolWeight, Nat.pow_succ, Nat.mul_add, Nat.add_mul]
  ac_rfl

def productWeight {α : Type} (f : α → Nat) : List α → Nat
  | [] => 1
  | a::w => f a * productWeight f w

private theorem sum_append (xs ys : List Nat) : (xs ++ ys).sum = xs.sum + ys.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih, Nat.add_assoc]

private theorem sum_scale {α : Type} (xs : List α) (f : α → Nat) (c : Nat) :
    (xs.map fun x => c * f x).sum = c*(xs.map f).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih, Nat.mul_add]

theorem prepend_weight {α : Type} (f : α → Nat) (hs : List α) (ts : List (List α)) :
    ((prependAll hs ts).map (productWeight f)).sum =
      (hs.map f).sum * (ts.map (productWeight f)).sum := by
  unfold prependAll
  induction hs with
  | nil => simp
  | cons x xs ih =>
    rw [List.flatMap_cons, List.map_append, sum_append, List.map_map, ih,
      List.map_cons, List.sum_cons, Nat.add_mul]
    exact congrArg (fun z => z + _) (sum_scale ts (productWeight f) (f x))

theorem preimage_weight (p q : Nat) (w : List Symbol) :
    ((preimages w).map (productWeight (columnWeight p q))).sum =
      productWeight (symbolWeight p q) w := by
  induction w with
  | nil => rfl
  | cons d w ih =>
    rw [preimages, prepend_weight, fiber_weight, ih, productWeight]

theorem source_weight (p q n : Nat) :
    ((sources n).map (productWeight (columnWeight p q))).sum = ((p+q)^3)^n := by
  induction n with
  | zero => rfl
  | succ n ih => rw [sources, prepend_weight, column_normalization, ih, Nat.pow_succ ((p+q)^3) n, Nat.mul_comm]

theorem output_weight (p q n : Nat) :
    ((words n).map (productWeight (symbolWeight p q))).sum = ((p+q)^3)^n := by
  induction n with
  | zero => rfl
  | succ n ih => rw [words, prepend_weight, symbol_normalization, ih, Nat.pow_succ ((p+q)^3) n, Nat.mul_comm]

theorem positive_weight {p q : Nat} (hp : 0 < p) (hq : 0 < q) (d : Symbol) :
    0 < symbolWeight p q d := by
  have := Nat.mul_pos hp (Nat.pow_pos (n:=2) hq)
  have := Nat.mul_pos (Nat.pow_pos (n:=2) hp) hq
  have := Nat.pow_pos (n:=3) hp
  cases d <;> simp only [symbolWeight] <;> omega

theorem unequal_weights {p q : Nat} (hp : 0 < p) (hq : 0 < q) :
    symbolWeight p q upRight < symbolWeight p q flat := by
  simp only [symbolWeight]
  rcases Nat.le_total p q with le | ge
  · have h := Nat.mul_le_mul_right (q^2) le
    rw [← Nat.pow_succ'] at h
    change p*q^2 ≤ q^3 at h
    have := Nat.pow_pos (n:=3) hp
    omega
  · have h := Nat.mul_le_mul_left p (Nat.pow_le_pow_left ge 2)
    rw [← Nat.pow_succ'] at h
    change p*q^2 ≤ p^3 at h
    have := Nat.pow_pos (n:=3) hq
    omega

/-- If T=(p+q)^3 and M is this product, the exponential of the
    single-column entropy is T / M^(1/T). -/
def entropyProduct (p q : Nat) : Nat :=
  productWeight (fun d => symbolWeight p q d ^ symbolWeight p q d) symbols

theorem fair_comparison :
    entropyProduct 1 1 = 4 ∧
    8^8 = 2^22 * entropyProduct 1 1 ∧
    6^8 * entropyProduct 1 1 < 8^8 ∧ 8^8 < 7^8 * entropyProduct 1 1 := by
  decide

/-- At base six the rational bit probabilities 1/4 and 1/3 have
    opposite entropy comparisons despite identical support. -/
theorem biased_comparison :
    64^64 < 6^64 * entropyProduct 1 3 ∧
    6^27 * entropyProduct 1 2 < 27^27 := by
  decide

end Fractal
