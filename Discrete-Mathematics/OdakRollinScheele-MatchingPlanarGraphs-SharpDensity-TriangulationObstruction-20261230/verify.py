#!/usr/bin/env python3
"""Exact small checks of extremal density and cycle-power triangulation.
General proofs are in the manuscript, not inferred from finite cases.
"""
from itertools import product
def matching(edges):
    adj={}
    for a,b in edges:adj.setdefault(a,[]).append(b)
    mate={}
    def aug(a,seen):
        for b in adj.get(a,()):
            if b in seen:continue
            seen.add(b)
            if b not in mate or aug(mate[b],seen):
                mate[b]=a
                return True
        return False
    return sum(aug(a,set()) for a in adj)
def two_layer_parameter(a,b,mask):
    E=[(i,j) for i,j in product(range(a),range(b)) if mask>>(i*b+j)&1]
    # Crossing graph splits along the chosen chord into opposite rectangles.
    return max((matching([(u,v) for u,v in E if (u-i)*(v-j)<0])
                for i,j in E),default=0),len(E)
for n in range(2,9):
    best=[0]*4
    for a in range(1,n):
        b=n-a
        for mask in range(1<<(a*b)):
            nu,m=two_layer_parameter(a,b,mask)
            for k in range(nu,4):best[k]=max(best[k],m)
    expect=[min(k+1,n//2)*(n-min(k+1,n//2)) for k in range(4)]
    assert best==expect,(n,best,expect)
    print("density n",n,"k=0..3",best,"PASS")
for k in range(1,11):
    n=6*k+3
    E=lambda u,v:min((u-v)%n,(v-u)%n)<=k+1
    w=[[0]*n for _ in range(n)]
    for u in range(n):
        for v in range(u+1,n):
            w[u][v]=matching([(a,b) for a in range(u+1,v)
                               for b in list(range(v+1,n))+list(range(u))
                               if E(a,b)])
            assert w[u][v]<=2*k
            if min(v-u,n-(v-u))<=k+1:assert w[u][v]<=k
    # Exact DP over all triangulations of interval polygons.
    d=[[0]*n for _ in range(n)]
    for span in range(2,n):
        for i in range(n-span):
            j=i+span
            d[i][j]=min(max(w[i][j],d[i][m],d[m][j])
                        for m in range(i+1,j))
    assert d[0][n-1]==2*k
    print("circle k",k,"n",n,"minimax",d[0][n-1],"PASS")
