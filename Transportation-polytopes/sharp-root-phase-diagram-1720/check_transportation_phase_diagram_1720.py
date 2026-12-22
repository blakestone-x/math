#!/usr/bin/env python3
"""Exact finite integer root counts for B_m(z)-s*z (stdlib only).

Nonreal roots counted with multiplicity. Uses signed primitive pseudo-
remainders, squarefree quotients and Sturm variation at 0 and +infinity.
No floating-point arithmetic is used for the certified counts. The
asymptotic phase diagram is proved separately in the manuscript.

Usage:
  python check_transportation_phase_diagram_1720.py
  python check_transportation_phase_diagram_1720.py --m 100 --s 65
"""
from math import comb, gcd
from functools import reduce
import argparse


def trim(p):
    p = list(p)
    while p and p[-1] == 0:
        p.pop()
    return p


def primitive(p):
    """Divide by positive coefficient content only: preserve sign."""
    p = trim(p)
    if not p:
        return p
    g = reduce(gcd, (abs(x) for x in p))
    return [x // g for x in p]


def derivative(p):
    return trim([i*p[i] for i in range(1,len(p))])


def prem(a, b):
    """Positive multiple of rational remainder of a modulo b.

    Each step cancels leading term using |lc(b)|, so the result preserves
    the sign of the rational remainder even if lc(b)<0. Removing positive
    coefficient content leaves the same positive-multiple property.
    """
    b = primitive(b)
    assert b
    r = primitive(a)
    lead = b[-1]
    scale = abs(lead)
    sign = 1 if lead > 0 else -1
    while r and len(r) >= len(b):
        k = len(r) - len(b)
        factor = sign * r[-1]
        r = [scale * x for x in r]
        for i, bi in enumerate(b):
            r[i+k] -= factor*bi
        r = primitive(r)
    return r


def poly_gcd(a,b):
    a, b = primitive(a), primitive(b)
    while b:
        a,b = b,prem(a,b)
    return [-x for x in a] if a and a[-1]<0 else a


def exact_div(a,b):
    """Integral quotient by primitive gcd (Gauss lemma)."""
    assert b
    a=trim(a)
    q=[0]*max(0,len(a)-len(b)+1)
    while a and len(a)>=len(b):
        k=len(a)-len(b)
        coeff,remainder=divmod(a[-1],b[-1])
        assert remainder==0
        q[k]=coeff
        for i,bi in enumerate(b):
            a[i+k]-=coeff*bi
        a=trim(a)
    assert not a
    return trim(q)


def variation(values):
    signs = [1 if x>0 else -1 for x in values if x]
    return sum(a!=b for a,b in zip(signs,signs[1:]))


def positive_distinct_squarefree(p):
    """Sturm count for squarefree p on (0,+infinity), p(0) != 0."""
    p=primitive(p)
    if len(p)<=1:
        return 0
    assert p[0]!=0
    chain=[p,primitive(derivative(p))]
    while True:
        r=prem(chain[-2],chain[-1])
        if not r:
            break
        chain.append([-x for x in r])
    assert len(chain[-1])==1, "expected squarefree polynomial"
    return variation(q[0] for q in chain)-variation(q[-1] for q in chain)


def positive_roots_with_multiplicity(p):
    """Each successive gcd removes one copy of every root."""
    p=primitive(p)
    count=0
    while len(p)>1:
        assert p[0]!=0
        g=poly_gcd(p,derivative(p))
        squarefree=exact_div(p,g)
        count+=positive_distinct_squarefree(squarefree)
        p=g
    return count


def nonreal_count(m,s):
    assert m>=2 and 0<=s<=m
    # H(-y)=B_m(-y)+s*y; all H coefficients positive.
    p=[(-1)**j*comb(m,j)**2 for j in range(m+1)]
    p[1]+=s
    count=m-positive_roots_with_multiplicity(p)
    assert 0<=count<=m and count%2==0
    return count


def integer_threshold(m):
    # Monotone by the exact negative-lobe capacity theorem.
    lo,hi=0,m+1
    while hi-lo>1:
        mid=(lo+hi)//2
        if nonreal_count(m,mid)==0:
            lo=mid
        else:
            hi=mid
    assert nonreal_count(m,lo)==0
    if lo<m:
        assert nonreal_count(m,lo+1)>0
    return lo


def self_test():
    # Roots 1 (triple), 2 (double), -1 (simple):
    # (y-1)^3 (y-2)^2 (y+1)
    def mul(a,b):
        c=[0]*(len(a)+len(b)-1)
        for i,ai in enumerate(a):
            for j,bj in enumerate(b):
                c[i+j]+=ai*bj
        return c
    p=[1]
    for factor in [[-1,1]]*3+[[-2,1]]*2+[[1,1]]:
        p=mul(p,factor)
    assert positive_roots_with_multiplicity(p)==5
    assert positive_roots_with_multiplicity([-x for x in p])==5
    assert positive_roots_with_multiplicity([1,0,1])==0
    assert positive_roots_with_multiplicity([-1,0,1])==1
    for m in range(2,12):
        assert integer_threshold(m)==m
    assert nonreal_count(12,12)==2
    for m,expected in [(12,11),(20,13),(30,20),(40,24),(64,34)]:
        actual=integer_threshold(m)
        assert actual==expected,(m,actual,expected)
        print(f"m={m:2d}: integer threshold {actual:2d}; "
              f"nonreal roots at s=m: {nonreal_count(m,m)}")
    print("exact Sturm/gcd checks PASS")


if __name__=="__main__":
    parser=argparse.ArgumentParser()
    parser.add_argument("--m",type=int)
    parser.add_argument("--s",type=int)
    args=parser.parse_args()
    if args.m is None:
        if args.s is not None:
            parser.error("--s requires --m")
        self_test()
    elif args.s is None:
        print(f"m={args.m}: exact integer threshold {integer_threshold(args.m)}")
    else:
        print(f"m={args.m}, s={args.s}: nonreal roots "
              f"{nonreal_count(args.m,args.s)}")

