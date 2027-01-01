"""Exact finite diagnostics for mixed Cartesian product integrity proof."""
from collections import deque
from itertools import combinations, product
from random import Random
rng=Random(442219)
graphs=diagonal=cross=0
for q in range(2,6):
    edges=list(combinations(range(q),2))
    for mask in range(1<<len(edges)):
        nbr=[set() for _ in range(q)]
        for e,(x,y) in enumerate(edges):
            if mask>>e&1: nbr[x].add(y);nbr[y].add(x)
        dist=[]
        for x in range(q):
            d=[-1]*q;d[x]=0;Q=deque([x])
            while Q:
                y=Q.popleft()
                for z in nbr[y]:
                    if d[z]<0: d[z]=d[y]+1;Q.append(z)
            dist.append(d)
        if -1 in dist[0]:continue
        graphs+=1
        for x in range(q):
            for u in nbr[x]:
                for z in range(q):
                    exponent=2*dist[u][z]-dist[x][z]
                    assert exponent==(-1) if z==u else exponent>=0
                    diagonal+=1
                for v in nbr[x]-{u}:
                    for z in range(q):
                        assert dist[u][z]+dist[v][z]-dist[x][z]>=0
                        cross+=1
# Rational product stochastic kernels (lazy walk raised to q) for small irregular factors:
def matrix(nbr):
    q=len(nbr)
    K=[[q-len(nbr[x]) if x==y else int(y in nbr[x]) for y in range(q)] for x in range(q)]
    M=[[int(x==y) for y in range(q)] for x in range(q)]
    for _ in range(q):
        M=[[sum(M[x][k]*K[k][y] for k in range(q)) for y in range(q)] for x in range(q)]
    assert all(M[x][y]>0 and M[x][y]==M[y][x] for x in range(q) for y in range(q))
    return M
families=[
    [[{1},{0,2},{1}],[{1},{0}]],
    [[{1},{0,2,3},{1},{1}],[{1,2},{0,2},{0,1}]],
    [[{1},{0,2},{1}],[{1},{0}],[{1},{0}]]
]
cases=orientation=likelihood=maximum=0
from fractions import Fraction
for fac in families:
    X=list(product(*(range(len(h)) for h in fac))); N=len(X)
    M=[matrix(h) for h in fac]; den=1
    for h in fac:den*=len(h)**len(h)
    ix={v:i for i,v in enumerate(X)}
    nbr=[]
    for v in X:
        nv=[]
        for j,h in enumerate(fac):
            for u in sorted(h[v[j]]):
                y=list(v);y[j]=u;nv.append((ix[tuple(y)],j,u))
        nbr.append(nv)
    P=[]
    for x in X:
        row=[]
        for y in X:
            p=1
            for j in range(len(fac)):p*=M[j][x[j]][y[j]]
            row.append(p)
        assert sum(row)==den
        P.append(row)
    masks=range(1<<N) if N<=6 else [rng.getrandbits(N) for _ in range(100)]+[0,(1<<N)-1]
    for mask in masks:
        S={v for v in range(N) if mask>>v&1}; labels=[-1]*N; comps=[]
        for v in range(N):
            if v in S or labels[v]>=0:continue
            i=len(comps); labels[v]=i;Q=deque([v]);C=[]
            while Q:
                x=Q.popleft();C.append(x)
                for y,j,u in nbr[x]:
                    if y not in S and labels[y]<0: labels[y]=i;Q.append(y)
            comps.append(C)
        for sel in [set(range(len(comps))),set(range(0,len(comps),2))]:
            F={i:[sum(P[x][y] for y in comps[i]) for x in range(N)] for i in sel}
            full=sum(((labels[x]==i)-(labels[y]==i))*(F[i][x]-F[i][y])
                     for i in sel for x in range(N) for y,j,u in nbr[x])
            oriented=0
            for x in S:
                group={i:[] for i in sel}
                for y,j,u in nbr[x]:
                    i=labels[y]
                    if i not in sel:continue
                    group[i].append((j,u));oriented+=F[i][y]-F[i][x]
                    # product likelihood ratio equals difference of rows
                    for z,zvec in enumerate(X):
                        w=Fraction(M[j][u][zvec[j]],M[j][X[x][j]][zvec[j]])-1
                        assert P[x][z]*w==P[y][z]-P[x][z]
                        likelihood+=1
                for z,zvec in enumerate(X):
                    score={i:sum((Fraction(M[j][u][zvec[j]],M[j][X[x][j]][zvec[j]])-1 for j,u in g),Fraction(0)) for i,g in group.items()}
                    assert score.get(labels[z],0)<=max([0]+list(score.values()))
                    maximum+=1
            assert full==2*oriented
            orientation+=1;cases+=1
print(f"PASS connected graphs={graphs} diagonal exponents={diagonal} cross exponents={cross} product cases={cases} orientation identities={orientation} likelihood identities={likelihood} max comparisons={maximum}")
