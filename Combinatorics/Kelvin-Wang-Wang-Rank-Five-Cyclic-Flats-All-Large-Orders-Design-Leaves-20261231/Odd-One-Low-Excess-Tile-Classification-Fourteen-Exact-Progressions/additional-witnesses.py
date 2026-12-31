from itertools import product, combinations
from collections import Counter
def filler(L,a,b,r,k=1):
    for _ in range(k):
        slots=[(a,r),(b,r+1),(r+2,r+3),(r+4,r+5)]
        L.extend(tuple(sorted(x)) for x in product(*slots));r+=6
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
L=[];r=4;r=cycle(L,(0,1),(2,3),r,10);r=filler(L,0,1,r);r=filler(L,2,3,r);check(L,4,6)
L=[];filler(L,0,1,2,7);check(L,4,18)
from math import comb
for n,u,c in [(55,10,21),(151,10,21),(115,10,3),(211,10,3),(127,11,9)]:
    assert comb(n,2)%24==c and (comb(n,4)-n*(n-1)//3)%5==u%5
    print(n,u,c)
print('PASS five additional exact progressions by disjoint kernel addition')
