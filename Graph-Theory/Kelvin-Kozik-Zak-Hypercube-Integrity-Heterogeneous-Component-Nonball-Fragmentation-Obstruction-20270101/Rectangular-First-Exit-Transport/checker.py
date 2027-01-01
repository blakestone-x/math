"""Exact rational checks for distance-two rectangle first-exit transport."""
from fractions import Fraction as F
from itertools import product,combinations
from random import Random
rng=Random(794132)
pairs=families=points=telesc=0
for weights in [((1,1),(1,1),(1,1)), ((1,2),(1,3,2)), ((1,1),(2,3,1),(1,4,2))]:
    q=[len(w) for w in weights]
    probs=[[F(w,sum(ww)) for w in ww] for ww in weights]
    V=list(product(*(range(k) for k in q)))
    mu={x: __import__('math').prod(probs[j][u] for j,u in enumerate(x)) for x in V}
    R=list(product(*(range(1,1<<k) for k in q)))
    ps={r:tuple(sum((p for a,p in enumerate(probs[j]) if r[j]>>a&1),F(0)) for j in range(len(q))) for r in R}
    alpha={r:__import__('math').prod(ps[r]) for r in R}
    inside={r:{x for x in V if all(mask>>u&1 for mask,u in zip(r,x))} for r in R}
    def apart(a,b):return sum((x&y)==0 for x,y in zip(a,b))>=2
    tests=[(a,b) for a,b in combinations(R,2) if apart(a,b)]; pairs+=len(tests)
    tests += [(r,) for r in R]
    for _ in range(400):
        rs=R.copy();rng.shuffle(rs);family=[]
        for r in rs:
            if all(apart(r,a) for a in family):family.append(r)
            if rng.random()<.02:break
        tests.append(family)
    for fam in tests:
        families+=1
        U=set().union(*(inside[r] for r in fam)); B=sum((alpha[r] for r in fam),F(0))
        assert B==sum((mu[z] for z in U),F(0))
        load_mass=F(0)
        for z in V:
            contributions=[]
            for r in fam:
                out=[j for j,u in enumerate(z) if not(r[j]>>u&1)]
                if len(out)==1:
                    j=out[0];contributions.append((j,r,__import__('math').prod(ps[r][:j+1])))
            contributions.sort(key=lambda e:e[0])
            assert len({e[0] for e in contributions})==len(contributions)
            load=F(0);free=F(1)
            for j,r,t in contributions:
                assert t<=ps[r][j]*free
                free*=1-ps[r][j];load+=t;telesc+=1
            assert load<=1
            if z in U:assert load==0
            load_mass+=mu[z]*load;points+=1
        assert load_mass==sum((alpha[r]*(1-alpha[r]) for r in fam),F(0))
        assert load_mass<=1-B
print(f"PASS separated pairs={pairs} families={families} exit point checks={points} telescoping terms={telesc}")
