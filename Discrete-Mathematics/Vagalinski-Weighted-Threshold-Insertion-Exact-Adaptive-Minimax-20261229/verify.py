#!/usr/bin/env python3
# Exact rational check of all adaptive pivots and all two-round first-batch
# length patterns at n=6, K=3, from the proved recurrences.
from fractions import Fraction as F
from itertools import product
from functools import lru_cache
from math import inf

def v(m, mix):
    return F(m,4) if mix else F((m+1)**2//4,m+1)

@lru_cache(None)
def cap(m,k,mix):
    if k>=m: return inf
    if k==0: return 1/v(m,mix)
    vals=[]
    for l in range(m):
        r=m-1-l
        bounds=[cap(l,k-1,mix),cap(r,k-1,mix)]
        bounds.extend(cap(l,a,mix)+cap(r,k-2-a,mix) for a in range(k-1))
        vals.append(min(bounds))
    return max(vals)

def fixed(m,k,mix):
    if k>=m: return inf
    gap=(m-k+k)//(k+1) # ceil((m-k)/(k+1)) = floor(m/(k+1)).
    return 1/v(gap,mix)

def two(pattern,r,mix):
    return min(sum((fixed(m,q-1,mix) for m,q in zip(pattern,qs) if q), F(0))
               for qs in product(*(range(m+1) for m in pattern))
               if sum(qs)==4-r)

def all_patterns(r):
    return (p for p in product(range(7),repeat=r+1)
            if sum(p)==6-r and tuple(sorted(p))==p)

for mix in (False,True):
    scale=4 if mix else 1
    print("mixed" if mix else "deterministic", "display divisor",scale)
    for m in range(1,7):
        print(m, ' '.join(str(cap(m,k,mix)/scale) for k in range(min(3,m-1)+1)))
    best=F(0)
    for r in range(4):
        for p in all_patterns(r):
            c=two(p,r,mix);best=max(best,c)
            print(r,p,c/scale)
    print("adaptive regret",1/cap(6,3,mix),"two-round regret",1/best)
    assert 1/cap(6,3,mix)==(F(3,16) if mix else F(1,3))
    assert 1/best==(F(1,4) if mix else F(1,2))

