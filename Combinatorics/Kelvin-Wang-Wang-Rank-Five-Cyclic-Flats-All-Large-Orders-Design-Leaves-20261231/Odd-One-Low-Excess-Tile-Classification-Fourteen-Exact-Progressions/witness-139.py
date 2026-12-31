from collections import Counter
from itertools import combinations, product
E=7;L=[tuple(map(int,w)) for w in "0234 0236 0245 0256 0345 0356 2346 2456 3456".split()];r=7
for a,b in [(0,1),(0,4),(0,6),(1,2),(1,3),(1,4),(1,5),(1,6),(2,3),(2,5),(3,5),(4,6)]:
    slots=[(a,r),(b,r+1),(r+2,r+3),(r+4,r+5)];r+=6
    L.extend(tuple(sorted(f)) for f in product(*slots))
for A,B in [((0,1),(5,6)),((1,2),(3,4))]:
    R=list(range(r,r+3));r+=3
    L.extend(tuple(sorted((x,y,a,b))) for x,y in zip(R,R[1:]+R[:1]) for a in A for b in B)
assert len(L)==len(set(L))==225
p=Counter(x for f in L for x in combinations(f,2))
t=Counter(x for f in L for x in combinations(f,3))
v=Counter(x for f in L for x in f)
assert all(x>=4 and (x-4)%3==0 for x in p.values())
assert all(x%2==0 for x in t.values()) and all(x%4==0 for x in v.values())
g=Counter(x for pair in p for x in pair)
assert all(x%6==0 for x in g.values())
assert len(p)==327 and len(v)==85
assert len(p)%24==15 and len(L)-2*len(p)//3==7
print('E pairs',[(x,p[x]) for x in combinations(range(7),2)])
print('E support degrees',[g[x] for x in range(7)])
print("PASS 225 tetrahedra, 85 vertices, 327 support pairs; excess7, graph residue15")
