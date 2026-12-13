"""Independent all-pairs rational angle clique reconstruction for 2027."""
from fractions import Fraction as F
from itertools import combinations
from collections import Counter
from math import gcd
points=sorted({F(i,j) for j in range(1,17) for i in range(1,j) if F(1,10)<=F(i,j)<=F(9,10)})
neighbors={x:{y for y in points if y>x and y-x>=F(1,10) and (y-x).denominator<=16} for x in points}
stats=Counter()
seen=[0]
def visit(chosen,available):
    seen[0]+=1
    if len(chosen)+len(available)<9:return
    if len(chosen)>=9:
        order=9 if all(9*p%1==0 for p in chosen) else 10
        assert all(order*p%1==0 for p in chosen)
        if order==10:
            assert any(y-x==F(1,5) for x,y in combinations(chosen,2))
            assert any(F(3,10)<=y-x<=F(4,10) for x,y in combinations(chosen,2))
        stats[len(chosen),order]+=1
    for x in sorted(available):visit(chosen+[x],available & neighbors[x])
visit([F(0)],set(points))
print("Anchored order≤16: candidates",len(points),"nodes",seen[0],"counts (size,grid)",sorted(stats.items()))
assert stats==Counter({(9,9):1,(9,10):9,(10,10):1})

# Exhaustive order lifting through small composite ambient orders, plus the endpoint inequalities.
checks=0
for N in range(2,250,2):
    U={x for x in range(N) if gcd(x,N)==1}
    for h in range(1,N+1):
        if N%h:continue
        assert {u%h for u in U}=={u for u in range(h) if gcd(u,h)==1}
        if h>=13:assert ((h-1)//2 if h%2 else h//2-(2 if h%4 else 1)) in {u%h for u in U}
        checks+=1
assert F(2)*F(22,7)/9<F(7,10)
assert F(2)-(2*F(22,7)/13)**2>F(17,10)
assert F(2)*F(22,7)/17<F(38,100) and (3-F(38,50))**2>5
assert (F(218,100)-F(100,218))**2<3
print("Unit-reduction maps checked",checks)

# Product model Z/M x Z for H plus one non-torsion coset pair.
nonperiod=mult=0
for N in range(4,12):
    for m in range(1,2**N,2):
        A={j for j in range(N) if m>>j&1}
        G={j for j in range(N) if {(x+j)%N for x in A}==A}
        a=len(A)
        for j in range(N):
            opposite={(-x+j)%N for x in A}
            if opposite!=A:continue
            # All pins in +1 layer differ by G. Every pin in -1 layer is in j+G.
            pins=[(r,1) for r in G]+[((j+r)%N,-1) for r in G]
            d=Counter((((x-r)*k)%N) for r,k in pins for x in A)
            assert len(d)==a and set(d.values())=={len(pins)}
            if a!=2*len(G):continue
            nonperiod+=1
            for k in range(1,N):
                if k not in G:
                    assert sum((x+k)%N in A for x in A)<=len(G)
                    mult+=1
print("Two-full-coset samples",nonperiod,"outer shift tests",mult)
