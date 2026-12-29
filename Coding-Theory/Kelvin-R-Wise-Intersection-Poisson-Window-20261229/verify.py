"""Exact fibre entropy and forbidden-torus automorphism checks."""
from collections import Counter
from itertools import product
from math import prod

def rank(rows,q):
    n=len(rows[0]);span={(0,)*n};r=0
    for v in rows:
        if v not in span:
            span={tuple((x[i]+c*v[i])%q for i in range(n)) for x in span for c in range(q)};r+=1
    return r
def image(A,x,q):return tuple(sum(a*b for a,b in zip(u,x))%q for u in A)
def hprod(cnt):return prod(v**v for v in cnt if v)
checks=0
for q,r in ((2,3),(2,4),(3,3)):
    vs=list(product(range(q),repeat=r))
    B=[x for x in vs if 0 in x]
    for s in range(1,r):
        ref=Counter(x[:s] for x in B)
        for A in product(vs,repeat=s):
            if rank(A,q)!=s:continue
            cnt=Counter(image(A,x,q) for x in B)
            assert max(cnt.values())<=q**(r-s)
            assert all(q**(r-s)-(q-1)**(r-s)<=cnt.get(x,0)<=q**(r-s) for x in product(range(q),repeat=s))
            # Same total and alphabet. Entropy >= coordinate projection iff product v^v <= ref.
            assert hprod(cnt.values())<=hprod(ref.values())
            # Strict H_s/s > H_r/r, with H_r=log |B| (uniform).
            assert len(B)**(len(B)*(r-s))>hprod(cnt.values())**r
            checks+=1
print('Exact projection fibre and strict entropy inequalities:',checks)
for q,r in ((2,3),(3,2)):
    vs=list(product(range(q),repeat=r));T={x for x in vs if all(x)}
    aut=0;gl=0
    for A in product(vs,repeat=r):
        if rank(A,q)!=r:continue
        gl+=1
        aut+= {image(A,x,q) for x in T}==T
    expected=(gl//(q**r-1)) if q==2 else __import__('math').factorial(r)*(q-1)**r
    assert aut==expected
    print('Torus automorphism count:',q,r,aut,'GL',gl)
