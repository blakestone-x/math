#!/usr/bin/env python3
"""Deterministic finite certificates for all dimensions k-1, k<29, admissible by divisibility.
Binary polynomial encodings: integer bit i is coefficient of X^i.
No search, randomness, external package, or floating-point computation.
"""
from functools import reduce
from operator import xor

DATA = {
    3: (0x7,0x2,[0x1,0x2,0x3]),
    5: (0x13,0x8,[0x1,0xe,0x4,0x8,0x3]),
    7: (0x43,0x18,[0x1,0x28,0x18,0x1b,0xf,0x2f,0xa]),
    11: (0x409,0x2c9,[0x132,0x6,0x3e2,0x34c,0x3a7,0x352,0x3b7,0x1c3,0x109,0x209,0x1b]),
    13: (0x1009,0x7b9,[0x112,0x463,0x3a7,0xbbc,0xac3,0x96f,0x63a,0xb01,0xb77,0xed3,0x85,0x63c,0xe0]),
    17: (0x1002b,0xe17a,[0x126,0x5e50,0xfefc,0x4349,0xf43c,0x933a,0x779d,0x8d52,0xd835,0xa5c9,0x5bf4,0xe67c,0x11fc,0x7a41,0x17c1,0x3e62,0xfd60]),
    19: (0x40009,0x1edf8,[0x1b1fd,0x2c77d,0x189e1,0x3f77e,0x37836,0x10afd,0xf9cf,0x25831,0x14f99,0x2ea25,0x3ff1c,0x4d29,0x148d0,0x27f40,0x3dbe4,0x302fd,0x341de,0x388fe,0x2eb0a]),
    23: (0x400003,0x137d1a,[0x263687,0x20ccd,0x17e7be,0x175963,0x112600,0x169b59,0x423b5,0x192765,0x372970,0x215ad4,0x2ecef5,0x212f1a,0x14cd23,0x166717,0x1ddefb,0x17f53,0x1f0ac,0x1ba885,0x1660f6,0x114920,0x68dbf,0xf65a1,0x2d3d28]),
}

def mod(a,b):
    while a.bit_length()>=b.bit_length():
        a ^= b<<(a.bit_length()-b.bit_length())
    return a

def gcd(a,b):
    while b:a,b=b,mod(a,b)
    return a

def mul(a,b,P):
    z=0
    while b:
        if b&1:z^=a
        a<<=1;b>>=1
    return mod(z,P)

def power(a,e,P):
    z=1
    while e:
        if e&1:z=mul(z,a,P)
        a=mul(a,a,P);e>>=1
    return z

def irreducible(P,n):
    assert P.bit_length()==n+1 and P&1
    x=2
    for i in range(1,n+1):
        x=mul(x,x,P)
        if i<=n//2 and gcd(P,x^2)!=1:
            return False
    return x==2

def rank(vectors):
    piv={}
    for x in vectors:
        while x:
            t=x.bit_length()-1
            if t in piv:x^=piv[t]
            else:piv[t]=x;break
    return len(piv)

assert set(DATA)=={k for k in range(2,29) if pow(2,k-1,k)==1}
assert (1<<14)>16*29*29
assert 2*29*29>31*31 # monotonic threshold ratio for odd k>=29
for k,(P,r,C) in DATA.items():
    n=k-1;Q=1<<n
    assert (Q-1)%k==0 and irreducible(P,n)
    assert len(C)==k and all(0<c<Q for c in C)
    assert len(set(C))==k
    assert rank(C[:-1])==n and reduce(xor,C,0)==0
    assert power(r,k,P)==1 and len({power(r,j,P) for j in range(k)})==k
    assert [power(c,(Q-1)//k,P) for c in C]==[power(r,j,P) for j in range(k)]
    # The exact-order map x -> x^((Q-1)/k) labels cosets of its kernel.
    # Each circuit has rank n and sum zero; multiplying by each kernel
    # element then yields a partition of all nonzero field vectors.
    print(f"PASS k={k} n={n} polynomial={P:#x} rank={rank(C[:-1])} coset_labels={k}")
print("PASS all admissible k below 29 and monotonic threshold")
