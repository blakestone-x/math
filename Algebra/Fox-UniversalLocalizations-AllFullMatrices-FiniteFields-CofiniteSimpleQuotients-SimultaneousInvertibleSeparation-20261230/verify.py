#!/usr/bin/env python3
"""Exact illustrative rank-one bridge over F_2, with no scalar specialization.
The inverted polynomials are x_1, x_2, and x_1*x_2-x_2*x_1.
This tests the construction, not the universal theorem.
"""
from itertools import combinations

def degree(a):
    return a.bit_length()-1

def mod(a,b):
    while a and degree(a)>=degree(b):
        a ^= b << (degree(a)-degree(b))
    return a

def irreducible(n):
    for p in range((1<<n)|1,1<<(n+1),2):
        if all(mod(p,d) for k in range(1,n//2+1)
               for d in range((1<<k)|1,1<<(k+1),2)):
            return p
    raise AssertionError("irreducible not found")

def mul(a,b,p):
    c=0
    while b:
        if b&1:c^=a
        a<<=1;b>>=1
    return mod(c,p)

# Matrices encoded as tuples of column bitvectors.
def apply(A,v):
    w=0
    while v:
        bit=v&-v; w^=A[bit.bit_length()-1];v^=bit
    return w

def prod(A,B):return tuple(apply(A,v) for v in B)
def plus(A,B):return tuple(a^b for a,b in zip(A,B))
def ident(n):return tuple(1<<i for i in range(n))

def rank(vecs):
    basis={}
    for v in vecs:
        while v:
            p=degree(v)
            if p not in basis:
                basis[p]=v;break
            v^=basis[p]
    return len(basis)

def field_block(n):
    p=irreducible(n)
    # x is multiplication by primitive *degree* element root of p.
    A=tuple(mul(2,1<<i,p) for i in range(n))
    B=tuple(mul(1<<i,1<<i,p) for i in range(n))
    return p,A,B

def diagonal(A,B):
    n=len(A)
    return A+tuple(v<<n for v in B)

def comm(A,B):return plus(prod(A,B),prod(B,A))

def perturb(B,u,phi):
    return tuple(v^(u if (phi>>i)&1 else 0) for i,v in enumerate(B))

def is_good(A,B):
    n=len(A)
    return rank(A)==rank(B)==rank(comm(A,B))==n

def algebra_dimension(A,B):
    n=len(A); basis={}; queue=[]
    mask=(1<<n)-1
    def encode(M):return sum(v<<(n*i) for i,v in enumerate(M))
    def decode(v):return tuple((v>>(n*i))&mask for i in range(n))
    def add(M):
        v=encode(M)
        while v:
            p=degree(v)
            if p not in basis:
                basis[p]=v;queue.append(decode(v));return
            v^=basis[p]
    add(ident(n))
    for M in queue:
        add(prod(M,A));add(prod(M,B))
    return len(basis)

def test(a,b):
    p,A1,B1=field_block(a);q,A2,B2=field_block(b)
    A=diagonal(A1,A2);B=diagonal(B1,B2);n=a+b
    assert is_good(A,B)
    u=1|(1<<a)
    phi1=next(f for f in range(1,1<<a) if is_good(A,perturb(B,u,f)))
    phi2=next(f for f in range(1,1<<b) if is_good(A,perturb(B,u,phi1|(f<<a))))
    C=perturb(B,u,phi1|(phi2<<a))
    assert is_good(A,C)
    dim=algebra_dimension(A,C)
    assert dim==n*n
    print(f"blocks=({a},{b}) N={n} polys=({p:#x},{q:#x}) phi=({phi1:#x},{phi2:#x}) rank(x1,x2,[x1,x2])=({rank(A)},{rank(C)},{rank(comm(A,C))}) algebra_dimension={dim}")

if __name__=="__main__":
    for a,b in combinations(range(6,10),2):
        test(a,b)

