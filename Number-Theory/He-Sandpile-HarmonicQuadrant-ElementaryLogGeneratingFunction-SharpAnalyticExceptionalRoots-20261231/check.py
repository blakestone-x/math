#!/usr/bin/env python3
"""Exact coefficientwise certificate for the harmonic exceptional-root congruence.

All arithmetic is fractions.Fraction; no floating point, symbolic solver,
or platform-dependent input. Run with Python 3.
"""
from fractions import Fraction as F
from math import comb, factorial

N = 10
MOD = 256

# Gamma_infty=(1+4*g-4*g^2)/[(1+2*g)^3 * log(1+4*g)/(4*g)].
lam = [F((-4)**j, j+1) for j in range(N+1)]
den = [sum(lam[j-i]*comb(3,i)*2**i for i in range(min(j,3)+1))
       for j in range(N+1)]
G = []
for j in range(N+1):
    numerator = (1,4,-4)[j] if j <= 2 else 0
    G.append(numerator - sum(den[i]*G[j-i] for i in range(1,j+1)))

# Polynomials in one variable, low-to-high coefficients.
def add(P,Q):
    return [(P[i] if i<len(P) else F(0)) + (Q[i] if i<len(Q) else F(0))
            for i in range(max(len(P),len(Q)))]

def mul(P,Q):
    R=[F(0)]*(len(P)+len(Q)-1)
    for i,a in enumerate(P):
        for j,b in enumerate(Q):
            R[i+j] += a*b
    return R

def binpoly(c,b,m):
    """binom(c+b*x,m), as an exact rational polynomial."""
    P=[F(1)]
    for j in range(m):
        P=mul(P,[c-j,b])
    return [t/factorial(m) for t in P]

def polyA(n):
    P=[F(0)]
    for i in range(n+1):
        P=add(P,[G[n-i]*4**i*t for t in binpoly(F(-1,2),F(-1,2),i)])
    return P

def polyQ(n):
    return add(binpoly(F(n),F(1),2*n),binpoly(F(n-1),F(1),2*n))

# Polynomials in u,v, represented as sparse dicts indexed by (u-degree,v-degree).
def substitute(P,l0,sgn):
    R={}
    for i,c in enumerate(P):
        if not c: continue
        for j in range(i+1):
            b=c*comb(i,j)*l0**(i-j)*8**j
            for h in range(j+1):
                key=(h,j-h)
                R[key]=R.get(key,F(0))+b*comb(j,h)*sgn**h
    return {k:c for k,c in R.items() if c}

def mul2(P,Q):
    R={}
    for (i,j),a in P.items():
        for (k,l),b in Q.items():
            key=(i+k,j+l)
            R[key]=R.get(key,F(0))+a*b
    return {k:c for k,c in R.items() if c}

def modQ(q):
    assert q.denominator % 2 == 1
    return q.numerator * pow(q.denominator,-1,MOD) % MOD

for l0 in (1,3):
    T={}
    for n in range(1,N+1):
        A,Q=polyA(n),polyQ(n)
        R=mul2(substitute(A,l0,-1),substitute(Q,l0,+1))
        S=mul2(substitute(A,l0,+1),substitute(Q,l0,-1))
        for (i,j) in R.keys()|S.keys():
            c=R.get((i,j),F(0))-S.get((i,j),F(0))
            if not c: continue
            assert i>=1 and i%2==1  # D_n is odd in k=8u.
            key=(i-1,j)
            T[key]=T.get(key,F(0))+c/8  # exact division by k.
    observed={k:modQ(c) for k,c in T.items() if modQ(c)}
    expected={(0,2):128,(0,1):192,(2,0):128}
    if l0==1: expected[(0,0)]=128
    assert observed==expected,(l0,observed)
    print(f"l0={l0}: coefficientwise residue of sum D_n/k modulo 256 = {sorted(observed.items())}")
print("PASS: exact harmonic-root congruence (n=1..10, every polynomial coefficient)")
