"""Literal mask, complex signed closing sums, and rational scale guards."""
from fractions import Fraction as F
from itertools import combinations
from math import factorial

def cos6(x):
    return sum((-1)**k*x**(2*k)/factorial(2*k) for k in range(4))

D=F("1.194")
assert cos6(F(".4058"))>(D+1)/(2*D) and cos6(F(".578"))>1/D
assert F("4.898")**2<24
assert F("4.898")*F(".4058")+2*F(".578")>F(22,7)
assert 1+F("1.732")/13+F(1,169)>F(16,15)**2 and F("1.732")**2<3
assert F(".219")**2+F("1.732")*F(".219")>D*D-1

full=set(range(1,6))
rows=[]
for p in combinations(sorted(full),4):
    if any(set(range(j,j+4))<=set(p) for j in (1,2)):
        continue
    missing=next(iter(full-set(p)))
    if missing<=6-missing:
        rows.append(p)
rows.sort(key=lambda p:3 in p)
assert rows==[(1,2,4,5),(1,3,4,5)]
print("two original equal-selector masks modulo reversal: pass")

for mode,expected in enumerate((
    {(2,1):1,(0,-1):1,(0,1):-1,(-2,-1):-1},
    {(2,1):1,(-2,-1):-1,(0,1):-1,(-2,1):1},
)):
    pivots=rows[mode]
    A=B=0; sums=[(0,0)]
    for i in range(1,6):
        A+=2*(i in pivots);B+=2*(i not in pivots)
        sums.append((A,B))
    assert sums[-1]==(8,2)
    got={}
    for k in range(1,5):
        z=(sums[k][0]-4,sums[k][1]-1)
        got[z]=got.get(z,0)+(-1)**k
    got={z:n for z,n in got.items() if n}
    assert got==expected
print("both actual signed odd-closing sums: pass")
print("original q/D/retained angle scale inequalities: pass")
