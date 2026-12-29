"""Exact weighted triangular-mask ordered prefix decomposition checks."""
from fractions import Fraction as F
from itertools import product
from random import Random
rng=Random(3434)
cases=pairs=depths=0
for _ in range(1300):
    n=rng.randrange(1,31)
    a=[rng.randrange(0,30) for j in range(n)]
    b=[rng.randrange(0,30) for j in range(n)]
    if not sum(a) or not sum(b):continue
    P=[F(x,sum(a)) for x in a];Q=[F(x,sum(b)) for x in b]
    w=[(x+y)/2 for x,y in zip(P,Q)]
    code={};cum=F(0)
    for i,v in enumerate(w):
        if v==0:continue
        ell=1
        while F(1,2**(ell-1))>v:ell+=1
        midpoint=cum+v/2
        q=(midpoint*2**ell).__floor__()
        start=F(q,2**ell);end=start+F(1,2**ell)
        assert cum<=start<end<=cum+v
        code[i]=format(q,'0'+str(ell)+'b')
        # ell ≤ ceil(log2 1/v)+1, exact equivalent
        assert F(1,2**(ell-1))<=v
        if ell>1: assert F(1,2**(ell-2))>v
        depths+=1
        cum+=v
    assert list(code.values())==sorted(code.values())
    assert not any(x.startswith(y) for i,x in code.items() for j,y in code.items() if i!=j)
    nodes=set(c[:k] for c in code.values() for k in range(len(c)))
    covered=set()
    cost=F(0)
    for t in nodes:
        left=[i for i,c in code.items() if c.startswith(t+'0')]
        right=[i for i,c in code.items() if c.startswith(t+'1')]
        for i,j in product(left,right):
            assert i<j and (i,j) not in covered
            covered.add((i,j));pairs+=1
        mass=sum(w[i] for i,c in code.items() if c.startswith(t))
        # sqrt(Pleft Qright)≤ w(node), compare squares exactly
        assert sum(P[i] for i in left)*sum(Q[j] for j in right)<=mass*mass
        cost+=mass
    assert covered=={(i,j) for i in code for j in code if i<j}
    assert cost==sum(w[i]*len(c) for i,c in code.items())
    cases+=1
print('Exact finite prefix profiles:',cases)
print('Ordered mask entries covered exactly once:',pairs)
print('Dyadic cell/depth checks:',depths)
