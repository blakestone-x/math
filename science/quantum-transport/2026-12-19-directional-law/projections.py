"""Independent integer tests on arbitrary 4-terminal directed routings.
Level i/3 at each terminal.  Use the currents scaled by 3 throughout.
Tests exact on arbitrary mixtures of permutations with small mode counts.
"""
from itertools import product, permutations
from random import Random
from math import lcm
rng = Random(519876)
def matrix(n,P):
    # Unnormalize occupancies as number of modes times # permutations.
    sources = [i for i,w in enumerate(n) for _ in range(w)]
    T=[[0]*4 for _ in range(4)]
    for p in P:
        for r,s in zip(sources,p):
            T[r][s]+=1
    return T
def test(T,f):
    n=[sum(r) for r in T]
    assert n==[sum(c) for c in zip(*T)]
    j=[u*v-sum(a*b for a,b in zip(r,f)) for u,v,r in zip(n,f,T)]
    sign=lambda x:max(0,x)
    lvl=[]
    D=1
    for k in range(3):
        b=[int(a>k) for a in f]
        r=[u*v-sum(a*x for a,x in zip(row,b)) for u,v,row in zip(n,b,T)]
        tot=sum(map(sign,r))
        if tot:
            lvl.append((tot,r))
            D=lcm(D,tot)
    for i in range(4):
        cur=0
        for k in range(4):
            flux=sum((sign(r[i])*sign(-r[k])-sign(-r[i])*sign(r[k]))*(D//tot) for tot,r in lvl)
            assert 0<=flux*(f[i]-f[k])
            assert abs(flux)<=abs(f[i]-f[k])*D*min(n[i],n[k])
            cur+=flux
        assert cur==j[i]*D
    for S in ((0,1),(0,2),(0,),(0,1,2)):
        R=tuple(i for i in range(4) if i not in S)
        u={i:sum(T[k][i] for k in R) for i in S}
        v={k:sum(T[i][k] for i in S) for k in R}
        c=sum(u.values())
        assert c==sum(v.values())
        assert all(sum(u[i]*v[k] for k in R)<=n[i]*c for i in S)
        assert all(sum(u[i]*v[k] for i in S)<=n[k]*c for k in R)
        assert sum(j[i] for i in S)*max(c,1)==sum(u[i]*v[k]*(f[i]-f[k]) for i in S for k in R)
n=0
for p in permutations(range(4)):
    T=matrix([1]*4,[p])
    for f in product(range(4),repeat=4):
        test(T,f)
        n+=1
print(n,'exact occupation/permutation cases, four cuts each')
for _ in range(10000):
    weights=[rng.randint(1,8) for _ in range(4)]
    sources=[i for i,w in enumerate(weights) for _ in range(w)]
    T=matrix(weights,[rng.sample(sources,len(sources)) for _ in range(rng.randint(1,8))])
    test(T,[rng.randrange(4) for _ in weights])
print('10000 exact unequal-mode mixture cases, four cuts each')
