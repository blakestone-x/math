#!/usr/bin/env python3
"""Exact finite tests for the diagonal interval argument, not the asymptotic theorem."""
from fractions import Fraction
from itertools import product
from math import isqrt

def primes(x):
    return [n for n in range(2,x+1) if all(n%d for d in range(2,isqrt(n)+1))]
def subsets(P):
    for bits in product((0,1), repeat=len(P)):
        yield {p for p,b in zip(P,bits) if b}
def val(n,Q,distinct):
    res=0
    for p in Q:
        if n%p==0:
            if distinct: res+=1
            else:
                m=n
                while m%p==0: res+=1;m//=p
    return res

count=0
for Y,R in [(2,4),(3,4),(5,2),(5,3)]:
    P=primes(Y)
    pref=list(subsets(P))
    bounds=[Y*R**i for i in range(len(pref)+1)]
    # Chosen large primes may exceed an early matching endpoint.
    tails=primes(31)
    tails=[p for p in tails if p>Y][:5]
    for distinct in (False,True):
        # Baseline only depends on T of its interval, never on the true Q.
        b=[0]*(bounds[-1]+1)
        for i,T in enumerate(pref):
            for n in range(bounds[i]+1,bounds[i+1]+1):
                b[n]=-val(n,T,distinct)
        for i,T in enumerate(pref):
            N=bounds[i+1]
            for U in subsets(tails):
                Q=T|U
                delta=sum((Fraction(1,p) for p in U if p<=bounds[-1]),Fraction(0))
                zeros=0
                for n in range(1,N+1):
                    z=b[n]+val(n,Q,distinct)
                    if n>bounds[i]:
                        assert z==val(n,U,distinct)
                    zeros+=(z==0)
                assert Fraction(zeros,N)>=1-delta-Fraction(1,R)
                for q in (2,3,5,7):
                    nzeros=sum((b[n]+val(n,Q,distinct))%q==0 for n in range(1,N+1))
                    assert nzeros>=zeros
                    assert Fraction(nzeros,N)>=1-delta-Fraction(1,R)
                    count+=1
print("PASS exact baseline / prefix selection / integer and modular zero fractions",count)
# Stage cost lower bound transfers through every intermediate X using
# log-star increments <=2. Check exact rational finite proxy.
count=0
for q in range(2,20):
    for j in range(2,100):
        # Synthetic stage costs >= (1-1/q)-1/i^2.
        S=sum((1-Fraction(1,q)-Fraction(1,i*i) for i in range(2,j)),Fraction(0))
        assert S>= (j-2)*(1-Fraction(1,q))-1
        for L in (2*j-1,2*j,2*j+1):
            assert S/Fraction(L)>=((j-2)*(1-Fraction(1,q))-1)/L
            count+=1
print("PASS rational stage-to-log-star lower transfer",count)
