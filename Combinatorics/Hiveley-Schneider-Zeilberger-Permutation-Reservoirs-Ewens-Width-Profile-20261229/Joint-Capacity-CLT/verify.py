#!/usr/bin/env python3
"""Exact finite check of volume, records, width count and known mean identities."""
from itertools import permutations
from fractions import Fraction
from math import factorial

def direct(p):
    n=len(p)
    left=[max(p[:i+1]) for i in range(n)]
    right=[max(p[i:]) for i in range(n)]
    depths=[min(left[i],right[i])-v for i,v in enumerate(p)]
    count=sum(d>0 and (i==0 or depths[i-1]==0) for i,d in enumerate(depths))
    return sum(depths),sum(d==0 for d in depths),count

def spans(p):
    n=len(p)
    positions={x:i for i,x in enumerate(p)}
    lo,hi=n,-1
    deficit=lower=upper=0
    for x in range(n,0,-1):
        j=positions[x]
        if j<lo:
            lo=j
            lower+=1
        if j>hi:
            hi=j
            upper+=1
        deficit+=lo+n-1-hi
    return deficit,lower,upper

total=0
for n in range(1,9):
    sum_delta=sum_reservoirs=0
    for p in permutations(range(1,n+1)):
        cap,dry,reservoirs=direct(p)
        delta,lower,upper=spans(p)
        assert delta==n*(n-1)//2-cap
        assert dry==lower+upper-1
        sum_delta+=delta
        sum_reservoirs+=reservoirs
    H=sum(Fraction(1,j) for j in range(1,n+1))
    assert Fraction(sum_delta,factorial(n))==2*(n+1)*H-4*n
    assert Fraction(sum_reservoirs,factorial(n))==2*H+Fraction(2,n)-4
    total+=factorial(n)
    print(n,factorial(n),sum_delta,sum_reservoirs)
print("Total checked:",total)

