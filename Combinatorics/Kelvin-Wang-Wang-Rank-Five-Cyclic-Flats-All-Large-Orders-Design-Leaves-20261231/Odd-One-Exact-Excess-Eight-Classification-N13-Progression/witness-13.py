from itertools import product,combinations
from collections import Counter
from math import comb
def filler(L,a,b,r,k=1):
    for _ in range(k):
        slots=[(a,r),(b,r+1),(r+2,r+3),(r+4,r+5)];r+=6
        L.extend(tuple(sorted(x)) for x in product(*slots))
    return r
def cycle(L,A,B,r,q):
    R=list(range(r,r+q))
    L.extend(tuple(sorted((x,y,a,b))) for x,y in zip(R,R[1:]+R[:1]) for a in A for b in B)
    return r+q
def check(L,u,c):
    p=Counter(x for f in L for x in combinations(f,2));t=Counter(x for f in L for x in combinations(f,3))
    v=Counter(x for f in L for x in f);g=Counter(x for pair in p for x in pair)
    assert len(L)==len(set(L))
    assert all(d>=4 and (d-4)%3==0 for d in p.values())
    assert all(d%2==0 for d in t.values()) and all(d%4==0 for d in v.values())
    assert all(d%6==0 for d in g.values())
    assert len(p)%24==c and len(L)-2*len(p)//3==u
    print('PASS',u,c,len(L),len(p),len(v))
L6=[];r=3
for a,b in [(0,1),(0,2),(1,2)]:r=filler(L6,a,b,r,4)
check(L6,6,15);assert r==75
L7=[tuple(map(int,w)) for w in "0234 0236 0245 0256 0345 0356 2346 2456 3456".split()];r7=7
for a,b in [(0,1),(0,4),(0,6),(1,2),(1,3),(1,4),(1,5),(1,6),(2,3),(2,5),(3,5),(4,6)]:r7=filler(L7,a,b,r7)
for A,B in [((0,1),(5,6)),((1,2),(3,4))]:r7=cycle(L7,A,B,r7,3)
check(L7,7,15);assert r7==85
L=L6+[tuple(x+r for x in f) for f in L7]
check(L,13,6)
n=13;C=comb(n,2);lam=2*C//3
assert C%24==6 and (comb(n,4)-lam)%5==3 and 13%5==3
print('PASS n=13 mod240 residue arithmetic; minimality requires full u8 exclusion')
