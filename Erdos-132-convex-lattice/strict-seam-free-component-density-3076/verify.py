from fractions import Fraction as F
from math import isqrt
from itertools import combinations
p=14*F(3,25)+F(22,7)*F(11,10)
assert p*p<32
assert 5*3-isqrt(57)-1==7
edges=list(combinations(range(5),2))
best=0
for e in range(1<<len(edges)):
    G=[x for j,x in enumerate(edges) if e>>j&1]
    if len(G)>7: continue
    if any(sum((min(a,c),max(a,c)) in G and (min(b,c),max(b,c)) in G
               for c in range(5) if c not in (a,b))>2 for a,b in edges):
        continue
    vc=next(k for k in range(6) if any(all(x in S or y in S for x,y in G)
                                       for S in combinations(range(5),k)))
    best=max(best,len(G)-vc)
assert best==4
# Symbolic bounds in the text reduce the i<=5 cases to h=5 or 6,
# with h=5 using n<=2h+15, and i=6 a population endpoint only.
assert 4*7+5>2*7+17
assert tuple((2*h+(15 if h==5 else 16))//2 for h in (5,6))==(12,14)
assert 2*6==16-4
print("five-pin graph residual:",best)
print("normal-polygon strict upper rational:",p)
print("integer endpoint cases: h=5,a=12; h=6,a=14; or i=6,a=2h+2")
