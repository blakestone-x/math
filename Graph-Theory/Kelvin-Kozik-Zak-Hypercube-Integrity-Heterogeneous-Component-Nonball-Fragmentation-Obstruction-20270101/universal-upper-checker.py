"""Exact finite diagnostics for the balanced binary quotient upper bound."""
from itertools import product
from fractions import Fraction
from random import Random
from math import comb
rng=Random(23497)
maps=avg=ratio=greedy=0
for qs in [(2,3),(3,5,4),(2,7,3),(3,3,3,3),(2,2,2,9)]:
    X=list(product(*(range(q) for q in qs)))
    n=len(qs); N=len(X)
    C=list(product(range(2),repeat=n)); p=[Fraction(q-q//2,q) for q in qs]
    cbit=lambda x: tuple(int(v>=q//2) for v,q in zip(x,qs))
    bits=[cbit(x) for x in X]
    dist=[[sum(a!=b for a,b in zip(y,c)) for y in bits] for c in C]
    for x in X:
        y0=cbit(x)
        for j,q in enumerate(qs):
            for u in range(q):
                y=list(x); y[j]=u
                assert sum(a!=b for a,b in zip(y0,cbit(y)))<=1
                maps+=1
    means=[sum(pj if cj==0 else 1-pj for pj,cj in zip(p,c)) for c in C]
    for r in range(n+1):
        bnum=sum(comb(n,k) for k in range(r+1)); hnum=comb(n,r)
        # Several exact good-center subsets, including all centers.
        for cutoff in [Fraction(-1),Fraction(n,2)-Fraction(1,4),Fraction(n,2)]:
            good=[i for i,m in enumerate(means) if m>=cutoff]
            bad=len(C)-len(good)
            if bnum<=bad:continue
            for _ in range(20):
                U={v for v in range(N) if rng.randrange(2)}
                if not U:continue
                B=[sum(dist[i][v]<=r for v in U) for i in range(len(C))]
                H=[sum(dist[i][v]==r for v in U) for i in range(len(C))]
                assert sum(B)==bnum*len(U) and sum(H)==hnum*len(U)
                avg+=1
                assert sum(B[i] for i in good)>=(bnum-bad)*len(U)
                assert sum(H[i] for i in good)<=hnum*len(U)
                assert any(B[i]>0 and H[i]*(bnum-bad)<=hnum*B[i] for i in good)
                ratio+=1
            U=set(range(N)); S=set(); frozen=[]
            while U:
                B={i:{v for v in U if dist[i][v]<=r} for i in good}
                H={i:{v for v in U if dist[i][v]==r} for i in good}
                i=next(i for i in good if B[i] and len(H[i])*(bnum-bad)<=hnum*len(B[i]))
                F=B[i]-H[i]; rem=U-B[i]
                # Even the complete-factor product has no such crossing edge.
                assert all(sum(a!=b for a,b in zip(X[u],X[v]))!=1 for u in F for v in rem)
                S|=H[i]; frozen.append(F); U=rem; greedy+=1
            assert len(S)*(bnum-bad)<=hnum*N
print(f"PASS quotient changes={maps} exact center averages={avg} good-center ratio cases={ratio} greedy steps={greedy}")
