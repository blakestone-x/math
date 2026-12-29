"""Exact supplemental checks for joint marked category arithmetic and overlap."""
from fractions import Fraction as F
from itertools import product, combinations
from math import comb
import random

def C(n,k): return comb(n,k) if 0<=k<=n else 0
checks=0
for m in range(1,21):
    for a in range(m+1):
        for w in range(m+1):
            for u in (F(1,5),F(1,2),F(2)):
                lhs=sum(F(C(a,j)*C(m-a,w-j),C(m,w))*(1+u)**j for j in range(a+1))
                rhs=(1+u*F(w,m))**a
                assert lhs<=rhs
                checks+=1
print('Exact hypergeometric mgf domination checks:',checks)

rng=random.Random(4242);sys=cat=0
for rep in range(600):
    m=rng.randrange(3,9);L=rng.randrange(2,6)
    I=[tuple(i for i in range(m) if rng.randrange(2)) for j in range(L)]
    K=[rng.randrange(len(t)+1) for t in I]
    raw={};prio={};B=0;num=0
    for w in product((0,1),repeat=m):
        hits=[(i,sum(w[j] for j in I[i])) for i in range(L) if sum(w[j] for j in I[i])<=K[i]]
        for h in hits: raw[h]=raw.get(h,0)+1
        if hits: prio[hits[0]]=prio.get(hits[0],0)+1
        B+=C(len(hits),2);num+=max(len(hits)-1,0)
    assert sum(raw.values())-sum(prio.values())==num<=B
    for k,v in raw.items(): assert 0<=prio.get(k,0)<=v;cat+=1
    sys+=1
print('Exact arbitrary puncture category systems:',sys,'category inequalities:',cat)
