#!/usr/bin/env python3
# Exact multivariate marked determinant diagnostic (Theorem 5).
# Over GF(2), a polynomial is a set of exponent tuples.
from itertools import combinations, product
from random import Random

def fast(n,E,sig):
    T=[v for v,s in enumerate(sig) if s[0]==0]
    r=len(T); dim=r+1; L=2*len(E)
    zero=(0,)*dim; one={zero}
    t=(1,)+(0,)*r
    mark={v:tuple(int(j==i+1) for j in range(dim))
          for i,v in enumerate(T)}
    w=[mark.get(v,zero) for v in range(n)]
    def addexp(a,b): return tuple(x+y for x,y in zip(a,b))
    def mono(a): return {a} if max(a)<=L else set()
    def mul(A,B):
        C=set()
        for a in A:
            for b in B:
                z=addexp(a,b)
                if max(z)<=L:
                    C.symmetric_difference_update({z})
        return C
    def inv(A):
        assert zero in A
        h=A^one
        assert all(a[0]>0 for a in h)
        S=P=one
        for _ in range(L):
            P=mul(P,h)
            if not P: break
            S=S^P
        assert mul(A,S)==one
        return S
    def det(B):
        B=[[a.copy() for a in row] for row in B]
        out=one
        for i in range(n):
            p=B[i][i]
            out=mul(out,p)
            pi=inv(p)
            for j in range(i+1,n):
                f=mul(B[j][i],pi)
                for l in range(i+1,n):
                    B[j][l]^=mul(f,B[i][l])
                B[j][i]=set()
        return out
    # Source s(0)=0 converted to constant1 (a=1,b=0).
    ab=[(1,0) if v in T else (s[1],s[1]^s[2])
        for v,s in enumerate(sig)]
    Q=[[set() for _ in range(n)] for _ in range(n)]
    d=one
    for u,v in E:
        eu=addexp(t,addexp(w[u],w[u]))
        ev=addexp(t,addexp(w[v],w[v]))
        U=mono(eu) if ab[u][0]^ab[u][1] else set()
        V=mono(ev) if ab[v][0]^ab[v][1] else set()
        delta=one^mul(U,V)
        di=inv(delta); d=mul(d,delta)
        Q[u][u]^=mul(mul(V,di),mono(addexp(w[u],w[u])))
        Q[v][v]^=mul(mul(U,di),mono(addexp(w[v],w[v])))
        q=mul(di,mono(addexp(w[u],w[v])))
        Q[u][v]^=q; Q[v][u]^=q
    B=[[(one if i==j else set()) ^
         (mul(mono(t),Q[i][j]) if ab[i][1] else set())
         for j in range(n)] for i in range(n)]
    P=mul(d,det(B)); out=0
    for e in P:
        assert all(a%2==0 for a in e)
        if all(sig[v][e[j+1]//2] for j,v in enumerate(T)):
            out^=1<<(e[0]//2)
    return out

def brute(n,E,sig):
    out=0
    for mask in range(1<<len(E)):
        d=[0]*n
        for i,(u,v) in enumerate(E):
            if mask>>i&1: d[u]+=1;d[v]+=1
        if all(s[d[i]] for i,s in enumerate(sig)):
            out^=1<<mask.bit_count()
    return out

def norm_table(a,b,n):
    if not b:
        return (1,)+tuple(a for _ in range(n-1))
    if not a:
        return tuple(int(i%2==0) for i in range(n))
    return tuple(int(i<=1) for i in range(n))

cases=0
# All local binary tables through degree2, exhaustive n=3.
n=3; edges=list(combinations(range(n),2))
for mask in range(1<<len(edges)):
    E=[e for i,e in enumerate(edges) if mask>>i&1]
    for sig in product(list(product(range(2),repeat=3)),repeat=n):
        assert fast(n,E,sig)==brute(n,E,sig),(n,E,sig)
        cases+=1
# Arbitrary mandatory tables plus all four normalized types at n=4/5.
rng=Random(20270101)
for n in [4,5]:
    edges=list(combinations(range(n),2))
    for _ in range(256):
        E=[e for e in edges if rng.randrange(2)]
        sig=[]
        for v in range(n):
            if rng.randrange(2):
                sig.append((0,)+tuple(rng.randrange(2) for _ in range(n-1)))
            else:
                sig.append(norm_table(rng.randrange(2),rng.randrange(2),n))
        assert fast(n,E,sig)==brute(n,E,sig),(n,E,sig)
        cases+=1
print("PASS exact multivariate marked polynomial on",cases,"graph/signature assignments")
