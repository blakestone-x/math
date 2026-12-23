import Mathlib.GroupTheory.Index
import Mathlib.Data.ZMod.Basic
import Mathlib.GroupTheory.Coset.Basic
import Mathlib.Tactic.NormNum

/-! Two groups of order twelve, with all group laws checked directly. -/
namespace Packing
set_option maxRecDepth 8192
set_option maxHeartbeats 4000000

def H := Fin 12
instance : DecidableEq H := inferInstanceAs (DecidableEq (Fin 12))
instance : Fintype H := inferInstanceAs (Fintype (Fin 12))

private def timesH (i j : Fin 12) : Fin 12 :=
  (([[0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11],
    [1, 0, 3, 2, 5, 4, 7, 6, 9, 8, 11, 10],
    [2, 3, 0, 1, 8, 9, 10, 11, 4, 5, 6, 7],
    [3, 2, 1, 0, 9, 8, 11, 10, 5, 4, 7, 6],
    [4, 5, 6, 7, 0, 1, 2, 3, 10, 11, 8, 9],
    [5, 4, 7, 6, 1, 0, 3, 2, 11, 10, 9, 8],
    [6, 7, 4, 5, 10, 11, 8, 9, 0, 1, 2, 3],
    [7, 6, 5, 4, 11, 10, 9, 8, 1, 0, 3, 2],
    [8, 9, 10, 11, 2, 3, 0, 1, 6, 7, 4, 5],
    [9, 8, 11, 10, 3, 2, 1, 0, 7, 6, 5, 4],
    [10, 11, 8, 9, 6, 7, 4, 5, 2, 3, 0, 1],
    [11, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1, 0]] : List (List (Fin 12))).get i).getD j.val 0

private def invH (i : Fin 12) : Fin 12 :=
  ([0, 1, 2, 3, 4, 5, 8, 9, 6, 7, 10, 11] : List (Fin 12)).get i

private theorem assocH : ∀ i j k : Fin 12,
    timesH (timesH i j) k = timesH i (timesH j k) := by decide +kernel

instance : Group H where
  one := (0 : Fin 12)
  mul := timesH
  inv := invH
  mul_assoc := assocH
  mul_one := (show ∀ i : Fin 12, timesH i 0 = i by decide +kernel)
  one_mul := (show ∀ i : Fin 12, timesH 0 i = i by decide +kernel)
  inv_mul_cancel := (show ∀ i : Fin 12, timesH (invH i) i = 0 by decide +kernel)


def A := Fin 12
instance : DecidableEq A := inferInstanceAs (DecidableEq (Fin 12))
instance : Fintype A := inferInstanceAs (Fintype (Fin 12))

private def timesA (i j : Fin 12) : Fin 12 :=
  (([[0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11],
    [1, 0, 3, 2, 6, 7, 4, 5, 11, 10, 9, 8],
    [2, 3, 0, 1, 7, 6, 5, 4, 9, 8, 11, 10],
    [3, 2, 1, 0, 5, 4, 7, 6, 10, 11, 8, 9],
    [4, 7, 5, 6, 8, 11, 9, 10, 0, 3, 1, 2],
    [5, 6, 4, 7, 10, 9, 11, 8, 3, 0, 2, 1],
    [6, 5, 7, 4, 11, 8, 10, 9, 1, 2, 0, 3],
    [7, 4, 6, 5, 9, 10, 8, 11, 2, 1, 3, 0],
    [8, 10, 11, 9, 0, 2, 3, 1, 4, 6, 7, 5],
    [9, 11, 10, 8, 2, 0, 1, 3, 7, 5, 4, 6],
    [10, 8, 9, 11, 3, 1, 0, 2, 5, 7, 6, 4],
    [11, 9, 8, 10, 1, 3, 2, 0, 6, 4, 5, 7]] : List (List (Fin 12))).get i).getD j.val 0

private def invA (i : Fin 12) : Fin 12 :=
  ([0, 1, 2, 3, 8, 9, 10, 11, 4, 5, 6, 7] : List (Fin 12)).get i

private theorem assocA : ∀ i j k : Fin 12,
    timesA (timesA i j) k = timesA i (timesA j k) := by decide +kernel

instance : Group A where
  one := (0 : Fin 12)
  mul := timesA
  inv := invA
  mul_assoc := assocA
  mul_one := (show ∀ i : Fin 12, timesA i 0 = i by decide +kernel)
  one_mul := (show ∀ i : Fin 12, timesA 0 i = i by decide +kernel)
  inv_mul_cancel := (show ∀ i : Fin 12, timesA (invA i) i = 0 by decide +kernel)

abbrev G := H × A × Multiplicative (ZMod 3)

theorem order : Nat.card G = 432 := by
  rw [Nat.card_prod,Nat.card_prod]
  change Nat.card (Fin 12) * (Nat.card (Fin 12) * Nat.card (ZMod 3)) = 432
  rw [Nat.card_fin, Nat.card_eq_fintype_card, ZMod.card]
#print axioms order
end Packing
