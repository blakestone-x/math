import Mathlib.GroupTheory.Index
import Mathlib.GroupTheory.Coset.Basic
import Mathlib.Tactic.NormNum

/-! The group consists of pairs of permutations of four and three letters
with the same parity, times the Klein four group. We use a table for the
four-letter permutation and write the three-letter one as r^i t^e, where
r = (0 1 2), t = (1 2), and e is the parity of the first permutation.
All group laws are checked here, independently of this description. -/
namespace Packing49
set_option maxRecDepth 16384
set_option maxHeartbeats 12000000

private def prod4 (i j : Fin 24) : Fin 24 :=
  (([[0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23],
    [1, 0, 4, 5, 2, 3, 7, 6, 10, 11, 8, 9, 18, 19, 20, 21, 22, 23, 12, 13, 14, 15, 16, 17],
    [2, 3, 0, 1, 5, 4, 12, 13, 14, 15, 16, 17, 6, 7, 8, 9, 10, 11, 19, 18, 22, 23, 20, 21],
    [3, 2, 5, 4, 0, 1, 13, 12, 16, 17, 14, 15, 19, 18, 22, 23, 20, 21, 6, 7, 8, 9, 10, 11],
    [4, 5, 1, 0, 3, 2, 18, 19, 20, 21, 22, 23, 7, 6, 10, 11, 8, 9, 13, 12, 16, 17, 14, 15],
    [5, 4, 3, 2, 1, 0, 19, 18, 22, 23, 20, 21, 13, 12, 16, 17, 14, 15, 7, 6, 10, 11, 8, 9],
    [6, 7, 8, 9, 10, 11, 0, 1, 2, 3, 4, 5, 14, 15, 12, 13, 17, 16, 20, 21, 18, 19, 23, 22],
    [7, 6, 10, 11, 8, 9, 1, 0, 4, 5, 2, 3, 20, 21, 18, 19, 23, 22, 14, 15, 12, 13, 17, 16],
    [8, 9, 6, 7, 11, 10, 14, 15, 12, 13, 17, 16, 0, 1, 2, 3, 4, 5, 21, 20, 23, 22, 18, 19],
    [9, 8, 11, 10, 6, 7, 15, 14, 17, 16, 12, 13, 21, 20, 23, 22, 18, 19, 0, 1, 2, 3, 4, 5],
    [10, 11, 7, 6, 9, 8, 20, 21, 18, 19, 23, 22, 1, 0, 4, 5, 2, 3, 15, 14, 17, 16, 12, 13],
    [11, 10, 9, 8, 7, 6, 21, 20, 23, 22, 18, 19, 15, 14, 17, 16, 12, 13, 1, 0, 4, 5, 2, 3],
    [12, 13, 14, 15, 16, 17, 2, 3, 0, 1, 5, 4, 8, 9, 6, 7, 11, 10, 22, 23, 19, 18, 21, 20],
    [13, 12, 16, 17, 14, 15, 3, 2, 5, 4, 0, 1, 22, 23, 19, 18, 21, 20, 8, 9, 6, 7, 11, 10],
    [14, 15, 12, 13, 17, 16, 8, 9, 6, 7, 11, 10, 2, 3, 0, 1, 5, 4, 23, 22, 21, 20, 19, 18],
    [15, 14, 17, 16, 12, 13, 9, 8, 11, 10, 6, 7, 23, 22, 21, 20, 19, 18, 2, 3, 0, 1, 5, 4],
    [16, 17, 13, 12, 15, 14, 22, 23, 19, 18, 21, 20, 3, 2, 5, 4, 0, 1, 9, 8, 11, 10, 6, 7],
    [17, 16, 15, 14, 13, 12, 23, 22, 21, 20, 19, 18, 9, 8, 11, 10, 6, 7, 3, 2, 5, 4, 0, 1],
    [18, 19, 20, 21, 22, 23, 4, 5, 1, 0, 3, 2, 10, 11, 7, 6, 9, 8, 16, 17, 13, 12, 15, 14],
    [19, 18, 22, 23, 20, 21, 5, 4, 3, 2, 1, 0, 16, 17, 13, 12, 15, 14, 10, 11, 7, 6, 9, 8],
    [20, 21, 18, 19, 23, 22, 10, 11, 7, 6, 9, 8, 4, 5, 1, 0, 3, 2, 17, 16, 15, 14, 13, 12],
    [21, 20, 23, 22, 18, 19, 11, 10, 9, 8, 7, 6, 17, 16, 15, 14, 13, 12, 4, 5, 1, 0, 3, 2],
    [22, 23, 19, 18, 21, 20, 16, 17, 13, 12, 15, 14, 5, 4, 3, 2, 1, 0, 11, 10, 9, 8, 7, 6],
    [23, 22, 21, 20, 19, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1, 0]] : List (List (Fin 24))).get i).getD j.val 0

private def inv4 (i : Fin 24) : Fin 24 :=
  ([0, 1, 2, 4, 3, 5, 6, 7, 12, 18, 13, 19, 8, 10, 14, 20, 16, 22, 9, 11, 15, 21, 17, 23] : List (Fin 24)).get i

private def odd4 (i : Fin 24) : Bool :=
  ([false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false] : List Bool).get i

private def prod3 (e : Bool) (i j : Fin 3) : Fin 3 := if e then i - j else i + j

/-- Images of the four letters under the permutations in lexicographic order. -/
private def act (i : Fin 24) (k : Fin 4) : Fin 4 :=
  (([[0, 1, 2, 3],
    [0, 1, 3, 2],
    [0, 2, 1, 3],
    [0, 2, 3, 1],
    [0, 3, 1, 2],
    [0, 3, 2, 1],
    [1, 0, 2, 3],
    [1, 0, 3, 2],
    [1, 2, 0, 3],
    [1, 2, 3, 0],
    [1, 3, 0, 2],
    [1, 3, 2, 0],
    [2, 0, 1, 3],
    [2, 0, 3, 1],
    [2, 1, 0, 3],
    [2, 1, 3, 0],
    [2, 3, 0, 1],
    [2, 3, 1, 0],
    [3, 0, 1, 2],
    [3, 0, 2, 1],
    [3, 1, 0, 2],
    [3, 1, 2, 0],
    [3, 2, 0, 1],
    [3, 2, 1, 0]] : List (List (Fin 4))).get i).getD k.val 0

private theorem faithful : ∀ i j : Fin 24,
    (∀ k : Fin 4, act i k = act j k) → i = j := by decide +kernel

private theorem composition : ∀ (i j : Fin 24) (k : Fin 4),
    act (prod4 i j) k = act i (act j k) := by decide +kernel

private theorem assoc4 (i j k : Fin 24) :
    prod4 (prod4 i j) k = prod4 i (prod4 j k) := by
  apply faithful
  intro a
  simp only [composition]

private theorem parity : ∀ i j : Fin 24,
    odd4 (prod4 i j) = Bool.xor (odd4 i) (odd4 j) := by decide +kernel

private theorem assoc3 : ∀ (e d : Bool) (i j k : Fin 3),
    prod3 (Bool.xor e d) (prod3 e i j) k = prod3 e i (prod3 d j k) := by decide +kernel

def F := Fin 24 × Fin 3
instance : DecidableEq F := inferInstanceAs (DecidableEq (Fin 24 × Fin 3))
instance : Fintype F := inferInstanceAs (Fintype (Fin 24 × Fin 3))

private def prodF (x y : Fin 24 × Fin 3) : Fin 24 × Fin 3 :=
  (prod4 x.1 y.1, prod3 (odd4 x.1) x.2 y.2)

private def invF (x : Fin 24 × Fin 3) : Fin 24 × Fin 3 :=
  (inv4 x.1, if odd4 x.1 then x.2 else -x.2)

private def idF : Fin 24 × Fin 3 := (0, 0)

private theorem assocF (x y z : Fin 24 × Fin 3) :
    prodF (prodF x y) z = prodF x (prodF y z) := by
  apply Prod.ext (assoc4 _ _ _)
  change prod3 (odd4 (prod4 x.1 y.1)) (prod3 (odd4 x.1) x.2 y.2) z.2 = _
  rw [parity]
  exact assoc3 _ _ _ _ _

instance : Group F where
  one := idF
  mul := prodF
  inv := invF
  mul_assoc := assocF
  mul_one := (show ∀ x, prodF x idF = x by decide +kernel)
  one_mul := (show ∀ x, prodF idF x = x by decide +kernel)
  inv_mul_cancel := (show ∀ x, prodF (invF x) x = idF by decide +kernel)

def V := Fin 4
instance : DecidableEq V := inferInstanceAs (DecidableEq (Fin 4))
instance : Fintype V := inferInstanceAs (Fintype (Fin 4))

private def prodV (i j : Fin 4) : Fin 4 :=
  (([[0,1,2,3], [1,0,3,2], [2,3,0,1], [3,2,1,0]] : List (List (Fin 4))).get i).getD j.val 0

instance : Group V where
  one := (0 : Fin 4)
  mul := prodV
  inv := id
  mul_assoc := (show ∀ i j k, prodV (prodV i j) k = prodV i (prodV j k) by decide +kernel)
  mul_one := (show ∀ i, prodV i 0 = i by decide +kernel)
  one_mul := (show ∀ i, prodV 0 i = i by decide +kernel)
  inv_mul_cancel := (show ∀ i, prodV i i = 0 by decide +kernel)

abbrev G := F × V

theorem order : Nat.card G = 288 := by
  change Nat.card ((Fin 24 × Fin 3) × Fin 4) = 288
  rw [Nat.card_prod, Nat.card_prod, Nat.card_fin, Nat.card_fin, Nat.card_fin]

#print axioms order
end Packing49
