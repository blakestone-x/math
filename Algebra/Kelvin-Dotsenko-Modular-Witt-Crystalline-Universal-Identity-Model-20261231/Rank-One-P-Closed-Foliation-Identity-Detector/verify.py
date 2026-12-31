#!/usr/bin/env python3
from math import factorial
from itertools import product
# Polynomials in u,v represented by coefficient dictionaries (i,j):a mod p.
def plus(a,b,p):
    c=dict(a)
    for k,v in b.items():
        c[k]=(c.get(k,0)+v)%p
        if not c[k]: del c[k]
    return c
def scale(a,k,p):return {ij:(v*k)%p for ij,v in a.items() if (v*k)%p}
def times(a,b,p):
    c={}
    for (i,j),x in a.items():
        for (k,l),y in b.items(): c=plus(c,{(i+k,j+l):x*y},p)
    return c
def delta(a,p,twist=True):
    c={}
    for (i,j),x in a.items():
        if i: c=plus(c,{(i-1,j):i*x},p)
        if twist and j: c=plus(c,{(i+p-1,j-1):j*x},p)
    return c
def bracket(a,b,p,twist=True):return plus(times(a,delta(b,p,twist),p),scale(times(b,delta(a,p,twist),p),-1,p),p)
def ad(a,b,n,p,twist=True):
    for _ in range(n): b=bracket(a,b,p,twist)
    return b
def L(a,b,c,p,twist=True):
    return plus(bracket(ad(a,b,p,p,twist),ad(a,c,1,p,twist),p,twist),scale(bracket(ad(a,b,1,p,twist),ad(a,c,p,p,twist),p,twist),-1,p),p)
tests=0
for p in [2,3,5,7,11]:
    one={(0,0):1}; u={(1,0):1};v={(0,1):1};u2={(2,0):1};uv={(1,1):1}
    assert ad(one,v,p,p)=={(0,0):(p-1)}
    assert L(one,v,uv if p==2 else u2,p)==({(1,0):1} if p==2 else {(0,0):p-2})
    # Nonconstant X multiples, generic p-closed delta=partial_u.
    mons=[{(i,j):1} for i in range(3) for j in range(2)]
    fs=mons+[plus(one,u,p),plus(u,v,p)]
    for a,b,c in product(fs,mons,mons):
        assert not L(a,b,c,p,False)
        tests+=1
print("PASS",tests,"p-closed evaluations; five exact nonclosed witnesses")

