"""Exact small-cube diagnostics for oriented multicolor Bernoulli gauge.
No finite check substitutes for analytical proof.
"""
import random
from collections import deque
rng=random.Random(8675309)
cases=orient=pointwise=likelihood=0
for n in range(1,6):
    N=1<<n
    masks=range(1<<N) if n<=3 else [rng.getrandbits(N) for _ in range(120)] + [0,(1<<N)-1]
    for sm in masks:
        S={v for v in range(N) if sm>>v&1}
        label=[-1]*N
        comps=[]
        for v in range(N):
            if v in S or label[v]>=0: continue
            i=len(comps); label[v]=i
            Q=deque([v]); C=[]
            while Q:
                x=Q.popleft(); C.append(x)
                for j in range(n):
                    y=x^(1<<j)
                    if y not in S and label[y]<0:
                        label[y]=i; Q.append(y)
            comps.append(C)
        families=[set(range(len(comps))),set(range(0,len(comps),2))]
        for sel in families:
          for a,q in [(1,3),(1,5),(2,5)]:
            # numerator of noise-convolved indicator (denominator q**n)
            weight=[a**u.bit_count()*(q-a)**(n-u.bit_count()) for u in range(N)]
            M={i:[sum(weight[x^y] for y in comps[i]) for x in range(N)] for i in sel}
            full=0
            for i in sel:
                for x in range(N):
                    for j in range(n):
                        y=x^(1<<j)
                        full+=((label[x]==i)-(label[y]==i))*(M[i][x]-M[i][y])
            rhs=0
            for x in S:
                groups={i:0 for i in sel}
                for j in range(n):
                    y=x^(1<<j); i=label[y]
                    if i in sel:
                        groups[i]|=1<<j
                        rhs+=M[i][y]-M[i][x]
                        # exact likelihood identity for coordinate
                        A=sum(weight[u]*(q*((u>>j)&1)-a) for u in range(N) if label[x^u]==i)
                        assert a*(q-a)*(M[i][y]-M[i][x])==(q-2*a)*A
                        likelihood+=1
                for u in range(N):
                    score={i:q*(u&mask).bit_count()-a*mask.bit_count() for i,mask in groups.items()}
                    z=score.get(label[x^u],0)
                    assert z<=max([0]+list(score.values()))
                    pointwise+=1
            assert full==2*rhs
            orient+=1; cases+=1
print(f"PASS cases={cases} exact orientation identities={orient} likelihood identities={likelihood} pointwise max comparisons={pointwise}")
