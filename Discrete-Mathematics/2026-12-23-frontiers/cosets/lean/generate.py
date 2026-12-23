from itertools import permutations, product

S = list(permutations(range(3)))
def H(a,b):
    s,t = S[a//2], S[b//2]
    return 2*S.index(tuple(s[j] for j in t)) + (a^b)%2

def rot(k,x):
    return 1+(x-1+k)%3 if x else 0
def A(a,b):
    i,h = divmod(a,4)
    j,k = divmod(b,4)
    return 4*((i+j)%3) + (rot(j,h)^rot(2*i,k))

def vec(xs):
    return '[' + ', '.join(map(str,xs)) + ']'

def makegroup(g,f):
    x = range(12)
    tab = ',\n    '.join(vec([f(i,j) for j in x]) for i in x)
    inv = vec([next(j for j in x if not f(j,i)) for i in x])
    print(f'''
def {g} := Fin 12
instance : DecidableEq {g} := inferInstanceAs (DecidableEq (Fin 12))
instance : Fintype {g} := inferInstanceAs (Fintype (Fin 12))

private def times{g} (i j : Fin 12) : Fin 12 :=
  (([{tab}] : List (List (Fin 12))).get i).getD j.val 0

private def inv{g} (i : Fin 12) : Fin 12 :=
  ({inv} : List (Fin 12)).get i

private theorem assoc{g} : ∀ i j k : Fin 12,
    times{g} (times{g} i j) k = times{g} i (times{g} j k) := by decide +kernel

instance : Group {g} where
  one := (0 : Fin 12)
  mul := times{g}
  inv := inv{g}
  mul_assoc := assoc{g}
  mul_one := (show ∀ i : Fin 12, times{g} i 0 = i by decide +kernel)
  one_mul := (show ∀ i : Fin 12, times{g} 0 i = i by decide +kernel)
  inv_mul_cancel := (show ∀ i : Fin 12, times{g} (inv{g} i) i = 0 by decide +kernel)
''')

def groups():
    print('''import Mathlib.GroupTheory.Index
import Mathlib.Data.ZMod.Basic
import Mathlib.GroupTheory.Coset.Basic
import Mathlib.Tactic.NormNum

/-! Two groups of order twelve, with all group laws checked directly. -/
namespace Packing
set_option maxRecDepth 8192
set_option maxHeartbeats 4000000''')
    makegroup("H",H)
    makegroup("A",A)
    print('''abbrev G := H × A × Multiplicative (ZMod 3)

theorem order : Nat.card G = 432 := by
  rw [Nat.card_prod,Nat.card_prod]
  change Nat.card (Fin 12) * (Nat.card (Fin 12) * Nat.card (ZMod 3)) = 432
  rw [Nat.card_fin, Nat.card_eq_fintype_card, ZMod.card]
#print axioms order
end Packing''')

if __name__=='__main__': groups()
