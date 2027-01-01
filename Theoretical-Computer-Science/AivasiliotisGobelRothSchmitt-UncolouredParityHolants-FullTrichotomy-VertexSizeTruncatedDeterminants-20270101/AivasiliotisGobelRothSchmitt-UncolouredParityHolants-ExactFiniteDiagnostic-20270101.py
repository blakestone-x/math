#!/usr/bin/env python3
# Exhaustive finite identity check: normalized binary parity Holants.
# Polynomial coefficients are bitsets over GF(2).
from itertools import combinations, product

def mul(a,b,mask):
    out=0
    while b:
        if b&1: out^=a
        a=(a<<1)&mask
        b>>=1
    return out

def inv(a,L,mask):
    assert a&1
    # inverse of 1+h, h nilpotent
    h=a^1
    out=term=1
    for _ in range(L):
        term=mul(term,h,mask)
        if not term: break
        out^=term
    assert mul(a,out,mask)==1
    return out

def det(B,L,mask):
    n=len(B)
    assert all((B[i][j]&1)==int(i==j) for i in range(n) for j in range(n))
    B=[r[:] for r in B]; out=1
    for i in range(n):
        a=B[i][i]
        out=mul(out,a,mask)
        ai=inv(a,L,mask)
        for j in range(i+1,n):
            fac=mul(B[j][i],ai,mask)
            for k in range(i+1,n):
                B[j][k]^=mul(fac,B[i][k],mask)
            B[j][i]=0
    return out

def fast(n,E,ab):
    L=2*len(E); mask=(1<<(L+1))-1
    Q=[[0]*n for _ in range(n)]
    d=1
    for u,v in E:
        cu=ab[u][0]^ab[u][1]
        cv=ab[v][0]^ab[v][1]
        delta=(1^((cu&cv)<<2))&mask
        di=inv(delta,L,mask)
        d=mul(d,delta,mask)
        Q[u][u]^=mul(cv<<1,di,mask)
        Q[v][v]^=mul(cu<<1,di,mask)
        Q[u][v]^=di
        Q[v][u]^=di
    B=[[int(i==j)^(((Q[i][j]<<1)&mask) if ab[i][1] else 0)
        for j in range(n)] for i in range(n)]
    return mul(d,det(B,L,mask),mask)

def sig(a,b,d):
    if (a,b)==(0,0): return int(d==0)
    if (a,b)==(1,0): return 1
    if (a,b)==(0,1): return int(d%2==0)
    assert (a,b)==(1,1)
    return int(d<=1)

def brute(n,E,ab):
    out=0
    for S in range(1<<len(E)):
        deg=[0]*n
        for j,(u,v) in enumerate(E):
            if S>>j&1:
                deg[u]+=1; deg[v]+=1
        if all(sig(*ab[i],deg[i]) for i in range(n)):
            out^=1<<(2*S.bit_count())
    return out

cases=0
for n in range(5):
    edges=list(combinations(range(n),2))
    for S in range(1<<len(edges)):
        E=[e for j,e in enumerate(edges) if S>>j&1]
        for ab in product([(0,0),(1,0),(0,1),(1,1)],repeat=n):
            a=fast(n,E,ab)
            b=brute(n,E,ab)
            assert a==b,(n,E,ab,a,b)
            cases+=1
print('PASS exact compressed polynomial identity on',cases,'graph/signature assignments')
