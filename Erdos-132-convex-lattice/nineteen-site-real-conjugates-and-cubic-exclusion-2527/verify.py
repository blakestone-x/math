"""Exact auxiliary checks. Python 3.9+ and standard library only."""
from itertools import product
from math import comb
from random import Random


def indices(l, keep):
    assert all((l-i) in keep for i in keep)
    # Each exchanged pair gives one positive and one negative square.
    r = sum(i < l-i for i in keep)
    return r + int(l % 2 == 0 and l//2 in keep), r


assert indices(2,range(3)) == (2,1)
assert indices(3,(0,3)) == (1,1)
assert indices(4,range(5)) == (3,2)
for l in range(5,20):
    assert indices(l,(0,1,l-1,l)) == (2,2)
print("Split indices: quadratic (2,1); pure cubic (1,1); quartic (3,2)")

# On an (l+1)^2 grid, total-order l differences annihilate lower degrees.
rng = Random(2527)
trials = 0
for l in range(2,8):
    pts = list(product(range(l+1),repeat=2))
    D = [[((x-u)*(y-v))**l for u,v in pts] for x,y in pts]
    d = [[(-1)**(l-x-y)*comb(r,x)*comb(l-r,y)
          if x<=r and y<=l-r else 0 for x,y in pts] for r in range(l+1)]
    for _ in range(20):
        a = [rng.randrange(-4,5) for r in range(l+1)]
        w = [sum(i*j for i,j in zip(a,k)) for k in zip(*d)]
        def moment(i,j):
            return sum(q*x**i*y**j for q,(x,y) in zip(w,pts))
        assert all(moment(i,j)==0 for i in range(l) for j in range(l-i))
        m = [moment(i,l-i) for i in range(l+1)]
        pair = sum(wi*sum(wj*v for wj,v in zip(w,row)) for wi,row in zip(w,D))
        assert (-1)**l*pair == sum(comb(l,i)**2*m[i]*m[l-i] for i in range(l+1))
        trials += 1
print("Exact split radial identities:",trials)

for a,b in product(range(-10,11),repeat=2):
    c,d = a,b
    assert 8*(a*a-3*b*b+3*c*c-d*d)==32*(a*a-b*b)
assert [(q,p,q-p) for q in (9,10) for p in (1,2) if q<=8+p] == [
    (9,1,8),(9,2,7),(10,2,8)]
assert all(3*(m-4)>m for m in (7,8))
print("Rank-one first jump forces q=9 and radical dimension 8")

# Values 0, 1, 2 denote zero and two projective directions. Test exactly
# the row/column restrictions resulting from a linear map of rank at most one.
def allowed(line):
    return not any(line) or (line.count(1)>=2 and 2 not in line) or (
        line.count(2)>=2 and 1 not in line)
count=0
for entries in product(range(3),repeat=9):
    rows=[entries[3*i:3*i+3] for i in range(3)]
    if all(allowed(row) for row in rows) and all(allowed(col) for col in zip(*rows)):
        assert 1 not in entries or 2 not in entries
        count+=1
assert not any(c.count(1)==c.count(2) for c in product((1,2),repeat=3))
print("Direction arrays tested:",3**9,"passing row/column restrictions:",count)
