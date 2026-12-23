#!/usr/bin/env python3
"""Exact graph-orbit submodularity counterexample on K7."""
from itertools import combinations, permutations
from functools import lru_cache
from collections import Counter
E=list(combinations(range(7),2))
bit={e:1<<i for i,e in enumerate(E)}
FULL=(1<<21)-1
H=2840
seed=206
maps=[[bit[tuple(sorted((p[u],p[v])))]for u,v in E]
      for p in permutations(range(7))]
def image(m,p):
    out=0
    while m:
        t=m&-m;m^=t;out|=p[t.bit_length()-1]
    return out
copies=sorted({image(H,p)for p in maps})
@lru_cache(None)
def closure(m):
    while True:
        z=m
        for h in copies:
            d=h&~m
            if d and not d&(d-1):z|=d
        if z==m:return m
        m=z
@lru_cache(None)
def key(m):
    c=closure(m)
    return min(image(c,p)for p in maps)
assert H.bit_count()==5 and seed.bit_count()==5
assert closure(seed)==FULL
m=seed
for u,v in [(4,5),(4,6),(5,6),(1,4),(2,5),(2,6),(3,5),(3,6),(0,6),(1,6),(2,3),(2,4),(3,4),(0,5),(1,5),(0,1)]:
    e=bit[(u,v)]
    assert not m&e and any(h&~m==e for h in copies)
    m|=e
assert m==FULL
# Independent complete census of four-edge seeds on K7.
for inds in combinations(range(21),4):
    m=sum(1<<i for i in inds)
    assert closure(m)!=FULL
rows=[(10,0,1,0),(6,0,1,2),(2,1,2048,4096),(6,3,128,0),
      (3,68,1,2048),(1,68,8,65536),(2,216,4096,0),
      (2,216,16384,524288)]
coeff=Counter();rhs=0
for w,A,e,f in rows:
    assert e>0 and e&(e-1)==0 and not A&e
    if f:
        assert f&(f-1)==0 and e!=f and not A&f
        ts=[(A,1),(A|e|f,1),(A|e,-1),(A|f,-1)]
    else:
        ts=[(A|e,1),(A,-1)];rhs+=w
    for m,c in ts:coeff[key(m)]+=w*c
assert {m:c for m,c in coeff.items()if c}=={0:-4,FULL:4}
assert rhs==18
print('EXACT GRAPH-ORBIT COUNTEREXAMPLE PASS: wsat=5, four times rho(K7)<=18.')
