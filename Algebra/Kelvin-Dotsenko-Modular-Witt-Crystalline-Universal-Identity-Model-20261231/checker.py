#!/usr/bin/env python3
"""Exact modular finite-model checks, no external dependencies."""
from itertools import product, permutations
from math import factorial

def add(A,B,p): return tuple((a+b)%p for a,b in zip(A,B))
def scale(A,k,p): return tuple(k*a%p for a in A)
def mul(A,B,N,p):
    return tuple(sum(A[i*N+k]*B[k*N+j] for k in range(N))%p for i in range(N) for j in range(N))
def comm(A,B,N,p): return add(mul(A,B,N,p),scale(mul(B,A,N,p),-1,p),p)
def rank(rows,p):
    piv={}
    for row in rows:
        v=list(row)
        for i in range(len(v)):
            if not v[i]: continue
            if i in piv:
                q=v[i]; v=[(a-q*b)%p for a,b in zip(v,piv[i])]
            else:
                s=pow(v[i],-1,p); piv[i]=[x*s%p for x in v]; break
    return len(piv)
def model(n,p):
    mon=list(product(range(p),repeat=n)); N=len(mon); pos={a:i for i,a in enumerate(mon)}
    def op(action):
        M=[0]*(N*N)
        for j,a in enumerate(mon):
            for b,c in action(a):
                if b in pos: M[pos[b]*N+j]=(M[pos[b]*N+j]+c)%p
        return tuple(M)
    I=op(lambda a:[(a,1)])
    X=[op(lambda a,i=i:[(tuple(x+(j==i) for j,x in enumerate(a)),1)]) for i in range(n)]
    D=[op(lambda a,i=i:[(tuple(x-(j==i) for j,x in enumerate(a)),a[i])]) for i in range(n)]
    M=[op(lambda a,b=b:[(tuple(x+y for x,y in zip(a,b)),1)]) for b in mon]
    U=[mul(m,add(d,I,p),N,p) for m in M for d in D]
    W=[mul(m,d,N,p) for m in M for d in D]
    Z=(0,)*(N*N)
    assert rank(U,p)==rank(W,p)==n*N
    for i in range(n):
        for j in range(n):
            assert comm(D[i],X[j],N,p)==(I if i==j else Z)
            assert comm(D[i],D[j],N,p)==comm(X[i],X[j],N,p)==Z
        q=I
        for _ in range(p): q=mul(q,add(D[i],I,p),N,p)
        assert q==I
    ix={(a,i):k for k,(a,i) in enumerate(product(mon,range(n)))}
    for a,i in ix:
        for b,j in ix:
            rhs=[Z,Z]
            c=tuple(x+y-(k==i) for k,(x,y) in enumerate(zip(a,b)))
            if b[i] and (c,j) in ix: rhs[0]=scale(U[ix[c,j]],b[i],p)
            c=tuple(x+y-(k==j) for k,(x,y) in enumerate(zip(a,b)))
            if a[j] and (c,i) in ix: rhs[1]=scale(U[ix[c,i]],-a[j],p)
            assert comm(U[ix[a,i]],U[ix[b,j]],N,p)==add(*rhs,p)
    # Exact multilinear weak codimensions: rows of the joint evaluation
    # map on all tuples of basis elements and all matrix coordinates.
    codims=[]
    for d in range(1,5 if n==1 else 4):
        perms=list(permutations(range(d)))
        def rows():
            for tup in product(U,repeat=d):
                vals=[]
                for order in perms:
                    v=I
                    for i in order: v=mul(v,tup[i],N,p)
                    vals.append(v)
                yield from zip(*vals)
        codims.append(rank(rows(),p))
    print(f"p={p}, n={n}: dim={N}, W=U={n*N}, bracket pairs={(n*N)**2}, weak multilinear codimensions={codims}")
for n,p in [(1,2),(1,3),(1,5),(2,2),(2,3)]:
    model(n,p)
print("PASS")

