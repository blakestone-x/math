import GoodSteps
import WeightedDigits

/-!
# Favorable digits after conditioning on each row of the biased table

For a fixed row sequence mark any subset of positions. The marks can
be chosen from the whole row sequence, for example by first locating
a walk maximum. The mass that avoids favorable digits at all marks is
exactly (2/3)^r times the total mass, where r counts nonflat marks.
-/

namespace Fractal
open Symbol

inductive Row where
  | constant | one | two
  deriving DecidableEq

def row : Symbol → Row
  | flat => .constant
  | upRight | bendUp | downLeft => .one
  | upLeft | bendDown | downRight => .two

theorem row_weight (p q : Nat) {d e : Symbol} (same : row d = row e) :
    symbolWeight p q d = symbolWeight p q e := by
  cases d <;> cases e <;> first | rfl | contradiction

theorem largest_weight {p q : Nat} (hp : 0 < p) (hq : 0 < q)
    {d : Symbol} (ne : d ≠ flat) :
    symbolWeight p q d < symbolWeight p q flat := by
  have one := unequal_weights hp hq
  have two : symbolWeight p q upLeft < symbolWeight p q flat := by
    have swapped := unequal_weights hq hp
    simp only [symbolWeight] at swapped ⊢
    rw [Nat.mul_comm, Nat.add_comm]
    exact swapped
  cases d <;> first | exact one | exact two | contradiction

abbrev Mark := Row × Bool

def options (avoid : Bool) (t : Mark) : List Symbol :=
  symbols.filter fun d => row d == t.1 && !(avoid && t.2 && good d)

theorem options_mem {avoid : Bool} {t : Mark} {d : Symbol} :
    d ∈ options avoid t ↔ row d = t.1 ∧
      (avoid = true → t.2 = true → good d = false) := by
  cases t with
  | mk r b => cases avoid <;> cases b <;> simp [options, symbol_mem]

def marked (t : Mark) : Nat := if t.1 ≠ Row.constant ∧ t.2 = true then 1 else 0

def mass (p q : Nat) (avoid : Bool) (t : Mark) : Nat :=
  ((options avoid t).map (symbolWeight p q)).sum

theorem options_ratio (p q : Nat) (t : Mark) :
    3^marked t * mass p q true t = 2^marked t * mass p q false t := by
  rcases t with ⟨r,b⟩
  cases r <;> cases b <;>
    simp [marked, mass, options, symbols, good, row, symbolWeight, BEq.beq] <;> omega

def markedCount : List Mark → Nat
  | [] => 0
  | t::ts => marked t + markedCount ts

def rowWords (avoid : Bool) : List Mark → List (List Symbol)
  | [] => [[]]
  | t::ts => prependAll (options avoid t) (rowWords avoid ts)

def Fits (avoid : Bool) : List Symbol → List Mark → Prop
  | [], [] => True
  | d::w, t::ts =>
      (row d = t.1 ∧ (avoid = true → t.2 = true → good d = false)) ∧ Fits avoid w ts
  | _, _ => False

theorem row_words_mem {avoid : Bool} {w : List Symbol} {ts : List Mark} :
    w ∈ rowWords avoid ts ↔ Fits avoid w ts := by
  induction ts generalizing w with
  | nil => cases w <;> simp [rowWords, Fits]
  | cons t ts ih =>
    cases w with
    | nil => simp [rowWords, nil_not_mem, Fits]
    | cons d w => rw [rowWords, prepend_mem, options_mem, ih, Fits]

theorem row_words_nodup (avoid : Bool) (ts : List Mark) :
    (rowWords avoid ts).Nodup := by
  induction ts with
  | nil => simp [rowWords]
  | cons t ts ih =>
    apply prepend_nodup _ ih
    exact List.Nodup.sublist List.filter_sublist (by decide : symbols.Nodup)

def rowMass (p q : Nat) (avoid : Bool) (ts : List Mark) : Nat :=
  ((rowWords avoid ts).map (productWeight (symbolWeight p q))).sum

theorem row_mass_step (p q : Nat) (avoid : Bool) (t : Mark) (ts : List Mark) :
    rowMass p q avoid (t::ts) = mass p q avoid t * rowMass p q avoid ts := by
  unfold rowMass mass
  rw [rowWords, prepend_weight]

theorem masked_ratio (p q : Nat) (ts : List Mark) :
    3^markedCount ts * rowMass p q true ts = 2^markedCount ts * rowMass p q false ts := by
  induction ts with
  | nil => rfl
  | cons t ts ih =>
    rw [markedCount, Nat.pow_add, Nat.pow_add, row_mass_step, row_mass_step]
    calc
      _ = (3^marked t * mass p q true t) * (3^markedCount ts * rowMass p q true ts) := by ac_rfl
      _ = _ := by rw [options_ratio, ih]; ac_rfl

end Fractal
