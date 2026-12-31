from itertools import combinations, product
from collections import Counter
L=[];r=5
for a,b,k in [(0,3,7),(0,4,1),(1,2,1),(1,3,1),(2,3,1),(3,4,1)]:
    for _ in range(k):
        slots=[(a,r),(b,r+1),(r+2,r+3),(r+4,r+5)];r+=6
        L.extend(tuple(sorted(f)) for f in product(*slots))
for _ in range(2):
    R=list(range(r,r+5));r+=5
    L.extend(tuple(sorted((x,y,a,b))) for x,y in zip(R,R[1:]+R[:1]) for a in (0,4) for b in (1,2))
assert len(L)==len(set(L))==232
p=Counter(x for f in L for x in combinations(f,2))
t=Counter(x for f in L for x in combinations(f,3))
v=Counter(x for f in L for x in f)
assert all(x>=4 and (x-4)%3==0 for x in p.values())
assert all(x%2==0 for x in t.values()) and all(x%4==0 for x in v.values())
g=Counter(x for pair in p for x in pair)
assert all(x%6==0 for x in g.values())
assert len(p)==336 and len(v)==87
assert len(p)%24==0 and len(L)-2*len(p)//3==8
print("PASS 232 tetrahedra, 87 vertices, 336 support pairs; excess8, graph residue0")
