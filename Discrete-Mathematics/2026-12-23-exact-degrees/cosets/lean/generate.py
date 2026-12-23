"""Reproduce Groups.lean and Blocks.lean from the lexicographic coset labels in win.

Requires only Python 3.  Lean checks the whole certificate independently.
"""
from ast import literal_eval
from itertools import combinations, permutations
from pathlib import Path

root = Path(__file__).resolve().parent
cosets = literal_eval((root.parent / 'win').read_text())
S4 = list(permutations(range(4)))
S3 = list(permutations(range(3)))

def parity(p):
    return sum(a > b for a, b in combinations(p, 2)) % 2

def comp(p, q):
    return tuple(p[i] for i in q)

def inverse(p):
    return tuple(p.index(i) for i in range(len(p)))

def vec(xs):
    return '[' + ', '.join(map(str, xs)) + ']'

def table(xs, mul):
    return ',\n    '.join(vec(mul(x,y) for y in xs) for x in xs)

def groups():
    product = table(S4, lambda x,y: S4.index(comp(x,y)))
    letters = ',\n    '.join(vec(x) for x in S4)
    inv = vec(S4.index(inverse(x)) for x in S4)
    signs = vec(['false','true'][parity(x)] for x in S4)
    return f"""import Mathlib.GroupTheory.Index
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
  (([{product}] : List (List (Fin 24))).get i).getD j.val 0

private def inv4 (i : Fin 24) : Fin 24 :=
  ({inv} : List (Fin 24)).get i

private def odd4 (i : Fin 24) : Bool :=
  ({signs} : List Bool).get i

private def prod3 (e : Bool) (i j : Fin 3) : Fin 3 := if e then i - j else i + j

/-- Images of the four letters under the permutations in lexicographic order. -/
private def act (i : Fin 24) (k : Fin 4) : Fin 4 :=
  (([{letters}] : List (List (Fin 4))).get i).getD k.val 0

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
"""

# In the parity-compatible lexicographic order, i is the image of 0.
elements = [(p, q, b) for p in S4 for q in S3 if parity(p) == parity(q) for b in range(4)]
assert all(label == 12 * S4.index(p) + 4 * q[0] + b
           for label, (p, q, b) in enumerate(elements))

def point(x):
    p, q, b = x
    return f"pt {S4.index(p)} {q[0]} {b}"

def block(labels):
    base = elements[labels[0]]
    p, q, b = base
    members = []
    for label in labels:
        s, t, c = elements[label]
        members.append(point((comp(inverse(p), s), comp(inverse(q), t), b ^ c)))
    return '(' + point(base) + ', [' + ', '.join(members) + '])'

def blocks():
    tags = {x:i for i,row in enumerate(cosets) for x in row}
    assert len(cosets) == 49 and len(tags) == 287
    rows = ',\n    '.join(vec(tags.get(12*i+j,49) for j in range(12)) for i in range(24))
    data = ',\n    '.join(map(block, cosets))
    return f"""import Groups

/-! For each coset record its representative and the elements of its subgroup.
A single tag function on G certifies that the left translates are disjoint. -/
namespace Packing49
set_option maxRecDepth 16384
set_option maxHeartbeats 6000000

def pt (a : Fin 24) (i : Fin 3) (b : Fin 4) : G := ((a,i),b)

def tag (x : G) : ℕ :=
  let y : Fin 24 × Fin 3 := x.1
  (([{rows}] : List (List ℕ)).get y.1).getD
    (4 * y.2.val + (show Fin 4 from x.2).val) 49

def block (i : Fin 49) : G × List G :=
  ([{data}] : List (G × List G)).get i

def idx (i : Fin 49) : ℕ := if i.val = 22 then 96 else if i.val = 48 then 144 else 48

def ok (i : Fin 49) (a : G) (s : List G) : Prop :=
  1 ∈ s ∧ (∀ x ∈ s, x⁻¹ ∈ s ∧ (∀ y ∈ s, x*y ∈ s) ∧ tag (a*x) = i.val) ∧
    s.Nodup ∧ 0 < s.length ∧ idx i * s.length = 288

private def check (i : Fin 49) (a : G) (s : List G) : Bool :=
  s.contains 1 && (s.all fun x =>
    s.contains x⁻¹ && (s.all fun y => s.contains (x*y)) && tag (a*x) == i.val) &&
    decide s.Nodup && decide (0 < s.length) && idx i * s.length == 288

private theorem tested : ∀ i : Fin 49, check i (block i).1 (block i).2 = true := by
  decide +kernel

theorem verify (i : Fin 49) : ok i (block i).1 (block i).2 := by
  have h := tested i
  simpa only [check, ok, Bool.and_eq_true, List.all_eq_true, List.contains_iff_mem,
    beq_iff_eq, decide_eq_true_eq, and_assoc] using h

#print axioms verify
end Packing49
"""

if __name__ == '__main__':
    (root / 'Groups.lean').write_text(groups())
    (root / 'Blocks.lean').write_text(blocks())
