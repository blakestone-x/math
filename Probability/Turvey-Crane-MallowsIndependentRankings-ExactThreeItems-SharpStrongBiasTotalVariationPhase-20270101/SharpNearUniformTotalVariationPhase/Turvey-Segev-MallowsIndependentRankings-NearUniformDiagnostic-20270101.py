#!/usr/bin/env python3
"""Exact finite checks supporting the near-uniform proof; not asymptotic evidence."""
from itertools import permutations,combinations
from fractions import Fraction as F
from math import factorial,prod
from collections import defaultdict

def inv(s):return sum(s[i]>s[j] for i,j in combinations(range(len(s)),2))
# Exact uniform five-label cluster interaction coefficient.
A={1,3,4};B={2,5}
C=F(0);contrib=defaultdict(F)
for s in permutations(range(1,6)):
    Y=int(s.index(1)<s.index(3) and s.index(1)<s.index(4))
    Z=int(s.index(2)<s.index(5))
    for a in A:
        for b in B:
            u,v=sorted((a,b))
            k=int(s.index(u)>s.index(v))
            contrib[a,b]+=(Y-F(1,3))*(Z-F(1,2))*k/F(120)
assert sum(contrib.values())==F(-1,180)
assert contrib[1,2]==F(-1,360) and contrib[1,5]==F(1,360)
assert all(contrib[a,b]==F(-1,720) for a in [3,4] for b in [2,5])
print('cluster coefficient',sum(contrib.values()),dict(sorted(contrib.items())))

# Exact remaining-set formula and nonpositive inclusion covariance.
setchecks=varchecks=0
for n in range(1,8):
    for q in (F(1,3),F(2,3),F(1),F(3,2)):
        W=defaultdict(lambda:defaultdict(F))
        for s in permutations(range(1,n+1)):
            w=q**inv(s)
            rem=set()
            for m in range(n+1):
                if m:rem.add(s[-m])
                W[m][frozenset(rem)]+=w
        total=sum(W[0].values())
        prev=[F(0)]*(n+1)
        for m in range(n+1):
            weights={s:q**(-sum(s)) for s in W[m]}
            Wtot=sum(weights.values())
            assert sum(W[m].values())==total
            assert all(W[m][s]*Wtot==weights[s]*total for s in W[m])
            setchecks+=len(W[m])
            # inclusion covariance exact for fixed m
            marg={i:sum(w for s,w in W[m].items() if i in s)/total for i in range(1,n+1)}
            for i,j in combinations(range(1,n+1),2):
                both=sum(w for s,w in W[m].items() if i in s and j in s)/total
                assert both<=marg[i]*marg[j]
                varchecks+=1
            for i in range(1,n+1):
                mean=sum(marg[j] for j in range(1,i))
                var=sum((len([j for j in s if j<i])-mean)**2*w for s,w in W[m].items())/total
                assert var<=m
                assert 0<=mean-prev[i]<=1
                prev[i]=mean
                varchecks+=1
print(f'PASS cluster_terms=6 remaining_set_checks={setchecks} covariance_variance_lipschitz={varchecks}')
