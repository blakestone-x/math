#!/usr/bin/env python3
"""Exact finite diagnostics for 2690. No imports outside the standard library."""
from collections import Counter
from functools import lru_cache
from itertools import combinations, combinations_with_replacement
from random import Random

if not __debug__:
    raise RuntimeError("Enable assertions")

def divide(a, b):
    assert a[-1] == b[-1] == 1
    a = list(a)
    q = [0]*(len(a)-len(b)+1)
    for i in reversed(range(len(q))):
        q[i] = a[i+len(b)-1]
        for j,v in enumerate(b):
            a[i+j] -= q[i]*v
    assert not any(a)
    return tuple(q)

@lru_cache(None)
def phi(M):
    f = (-1,)+(0,)*(M-1)+(1,)
    for d in range(1,M):
        if M%d == 0:
            f = divide(f,phi(d))
    return f

def traces(M):
    f = phi(M)
    v = (1,)+(0,)*(len(f)-2)
    powers = []
    for _ in range(M):
        powers.append(v)
        w = (0,)+v
        v = tuple(w[j]-w[-1]*f[j] for j in range(len(v)))
    assert v == powers[0] and len(set(powers))==M
    return [tuple(x+y for x,y in zip(powers[j],powers[-j])) for j in range(M)]

# Use a common overgroup of order 12h. This realizes self-inverse
# phase classes, generic inverse pairs, and both parities of h.
seen = eq_sum = eq_prod = endpoint = 0
largest = [0,0]
for h in range(3,22):
    M = 12*h
    T = traces(M)
    radii = tuple(combinations_with_replacement(range(1,9),2))
    D = {}
    for a,b in radii:
        ab = a*b
        for j in range(12):
            vals = []
            for i in range(h):
                tau = T[j+12*i]
                vals.append((a*a+b*b-ab*tau[0],)+tuple(-ab*x for x in tau[1:]))
            count = Counter(vals)
            assert max(count.values()) <= (2 if 2*j%12==0 else 1)
            key = (a,b,min(j,-j%12))
            if key in D:
                assert D[key]==set(vals)
            else:
                D[key]=set(vals)
    for A,B in combinations(D,2):
        a,b,i = A
        c,d,j = B
        n = len(D[A]&D[B])
        if (a,b)==(c,d):
            assert n==0
        else:
            eq_sum += a*a+b*b==c*c+d*d
            eq_prod += a*b==c*d
            endpoint += bool({a+b,b-a}&{c+d,d-c})
            assert n <= (8 if h%2 else 44)
            largest[h%2] = max(largest[h%2],n)
        seen += 1
assert min(eq_sum,eq_prod,endpoint)>0
print("type comparisons",seen,"equal sum of squares",eq_sum,
      "equal product",eq_prod,"shared endpoint",endpoint)
print("sample maximum overlaps, even and odd",*largest)

# Independently identify phase groups for each reference.
def kind(p,q,M):
    a,i = p
    b,j = q
    return (min(a,b),max(a,b),min((i-j)%M,(j-i)%M))

rng = Random(2690)
tests = 0
for M in range(1,25):
    domain = [(r,i) for r in range(1,5) for i in range(M)]
    for _ in range(100):
        ref = (1,0)
        X = {p for p in domain if rng.randrange(4)==0}
        alt = rng.choice([p for p in domain if p[0]!=1])
        X.update([ref,alt])
        A = Counter(kind(ref,p,M) for p in X)
        B = Counter(kind(alt,p,M) for p in X)
        b = sum(r!=1 for r,i in X)
        new = [p for p in X if kind(alt,p,M) not in A]
        assert max(A.values())<=2 and max(B.values())<=2
        assert len(new)>=max(b,len(X)-2*b)
        assert len(new)>=(len(X)+2)//3
        tests+=1
print("reference tests",tests)

large = small = 0
for B in (8,44):
    for u in range(8*B,8193):
        k0 = (u+6*B-1)//(6*B)
        assert 36*B*(u*k0-B*k0*(k0-1)) > 5*u*u
        assert 5*u*u*9 >= 36*B*10*(u*u//(8*B))
        large+=1
        for k in range(2,k0):
            l = (k+2)//3
            assert 9*(l*u-B*(k+l)*(k+l-1)-1) > u
            small+=1
print("large and small threshold checks",large,small)
print("all diagnostics passed")
