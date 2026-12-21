"""Exact finite-horizon leader comparisons and large-target minimax constants."""
from fractions import Fraction as F
from collections import defaultdict
from math import log
from functools import lru_cache

@lru_cache(None)
def outcomes(positions, n, H):
    # Compare M=2,B=3,q=1/2. H=2 gives comparison endpoint, H=3 gives reference.
    u=F(1,H-2) if H>2 else F(0)
    law=[(j,x,r*s) for j,r in [(1,F(1,2)),(2,(1-u)/2),(H,u/2)] if r
         for x,s in [(0,F(3,4)),(1,F(1,4))]]
    dist={():F(1)}
    for a in positions:
        nxt=defaultdict(F)
        for state,p in dist.items():
            for j,x,r in law:
                new=tuple(sorted(state+(a+x,)*min(j,n),reverse=True)[:n])
                nxt[new]+=p*r
        dist=nxt
    assert sum(dist.values())==1
    return dist

def run(n,H,t):
    dist={(0,)*n:F(1)}
    for i in range(1,t+1):
        nxt=defaultdict(F)
        for state,p in dist.items():
            for new,r in outcomes(state,n,H).items():
                nxt[new]+=p*r
        dist=nxt
        for k in range(1,i+1):
            yield sum(p for state,p in dist.items() if state[0]>=k)

def speed(m):
    lo,hi=.25,1.
    for _ in range(60):
        u=(lo+hi)/2
        if u*log(4*u)+(1-u)*log((1-u)/.75)<log(m): lo=u
        else: hi=u
    return lo

if __name__=='__main__':
    cases=strict=0
    for n in (1,2,3,4,5):
        for row in zip(*(run(n,H,5) for H in (2,101,6,4,3))):
            assert all(a<=b for a,b in zip(row,row[1:]))
            if n<=2: assert len(set(row))==1
            cases+=1
            strict+=row[0]<row[-1]
    print('Rational terminal tail comparisons:',cases,'strict endpoint differences:',strict)
    print('Limiting worst-case errors for B=M^2, distant target taken first (numeric)')
    for M in (2,10,100,1000,100000):
        print(M,'%.8f'%((speed(2)-speed(1+1/(M+1)))/2))
    print('Limit %.8f'%((speed(2)-.25)/2))
