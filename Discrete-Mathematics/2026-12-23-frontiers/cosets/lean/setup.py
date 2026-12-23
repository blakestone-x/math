from generate import *
B = [(0,15,27),(8,17,35),(2,19,30),(1,22,34)]
C = [(10,16,31),(11,18,28),(4,20,33),(7,21,29),(5,23,32),(12,13,14),(24,25,26)]
BQ = [(3,19,35),(0,1,2),(6,17,34),(8,22,27),(9,15,30)]
CQ = [(6,13,32),(7,18,26),(3,14,28),(5,21,31),(4,16,25),(9,12,33),(10,23,24),(11,20,29)]
tiles=[]
for rows,cols in [
    ([(0,1),(2,3),(4,9),(5,7)],B),
    ([(0,1),(6,7),(8,9),(10,11)],C),
    ([(2,3),(4,5)],CQ),
    ([(6,10),(8,11)],BQ),
    ([(1,7,9)],[(3,6)]),
    ([(1,7,9)],[(9,)]),
    ([(0,)],[(3,6)])]:
    for r,c in product(rows,cols):
        tiles.append([(a,b//3,b%3) for a,b in product(r,c)])
def mul(u,v):
    return (H(u[0],v[0]),A(u[1],v[1]),(u[2]+v[2])%3)
U=list(product(range(12),range(12),range(3)))
def toS(t):
    s=[u for u in U if mul(t[0],u) in t]
    assert len(s)==len(t)
    assert all(mul(a,b) in s for a,b in product(s,repeat=2)), t
    return s
def pt(u):return "pt %d %d %d"%u
def finite(t):return '{'+', '.join(map(pt,toS(t)))+'}'
def tile(t):return '('+pt(t[0])+', '+finite(t)+')'
tag={p:i for i,t in enumerate(tiles) for p in t}
assert len(tag)==431 and len(tiles)==73
def body():
    print('''import Groups
namespace Packing
open scoped Pointwise
set_option maxRecDepth 16384
set_option maxHeartbeats 6000000

def pt (a b : Fin 12) (z : ZMod 3) : G := (a,b,Multiplicative.ofAdd z)
def tag (x : G) : ℕ :=
  (([''')
    print(',\n    '.join(vec([tag.get((i,j,k),73) for j,k in product(range(12),range(3))]) for i in range(12)))
    print('''] : List (List ℕ)).get (show Fin 12 from x.1)).getD
      (3*(show Fin 12 from x.2.1).val + x.2.2.toAdd.val) 73

def block (i : Fin 73) : G × Finset G :=
  ([''')
    print(',\n    '.join(tile(t) for t in tiles))
    print('''] : List (G × Finset G)).get i

def idx (i : Fin 73) : ℕ := if i.val < 71 then 72 else if i.val = 71 then 144 else 216

def ok (i : Fin 73) (a : G) (s : Finset G) : Prop :=
  1 ∈ s ∧ (∀ x ∈ s, x⁻¹ ∈ s ∧ (∀ y ∈ s, x*y ∈ s) ∧ tag (a*x) = i.val) ∧
    0 < s.card ∧ idx i * s.card = 432
instance (i : Fin 73) (a : G) (s : Finset G) : Decidable (ok i a s) := by
  unfold ok
  infer_instance

theorem verify : ∀ i : Fin 73, ok i (block i).1 (block i).2 := by decide +kernel
#print axioms verify
end Packing''')
if __name__=='__main__': body()
