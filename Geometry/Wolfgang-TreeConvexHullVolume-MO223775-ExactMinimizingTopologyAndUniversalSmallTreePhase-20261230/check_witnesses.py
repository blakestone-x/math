#!/usr/bin/env python3
"""Exact integer verification of the five strict lower witnesses."""
from itertools import combinations
from math import isqrt

CASES = [
    ("path", [(0,1),(1,2),(2,3),(3,4),(4,5)],
     [(4,0,0),(2,3,0),(-1,3,2),(-1,0,4),(2,-2,2)],
     "012 015 023 034 045 125 235 345",356,1897),
    ("4,2", [(0,1),(0,2),(0,3),(0,4),(4,5)],
     [(4,0,0),(-1,4,0),(-2,-2,-3),(-1,-3,3),(-1,1,2)],
     "123 125 134 145 235 345",336,1908),
    ("3,3", [(0,1),(0,2),(0,3),(3,4),(3,5)],
     [(4,0,0),(-2,4,0),(-1,-2,-4),(1,2,-4),(-1,-2,0)],
     "012 015 025 124 145 245",384,1991),
    ("3,1,1", [(0,1),(0,2),(0,3),(3,4),(4,5)],
     [(5,0,0),(-1,3,0),(-2,-3,3),(1,0,3),(0,3,3)],
     "012 013 023 125 134 145 235 345",423,2030),
    ("2,2,1", [(0,1),(0,2),(0,3),(2,4),(3,5)],
     [(5,0,0),(-1,3,0),(-2,-3,-3),(0,3,-3),(1,0,-3)],
     "012 013 023 124 135 145 234 345",423,2030),
]

def add(a,b):
    return tuple(x+y for x,y in zip(a,b))

def sub(a,b):
    return tuple(x-y for x,y in zip(a,b))

def det(a,b,c):
    return (a[0]*(b[1]*c[2]-b[2]*c[1])
            -a[1]*(b[0]*c[2]-b[2]*c[0])
            +a[2]*(b[0]*c[1]-b[1]*c[0]))

for name, edges, increments, expected, D, L in CASES:
    x = {0:(0,0,0)}
    for (i,j), a in zip(edges,increments):
        assert i in x and j not in x
        x[j] = add(x[i],a)
    assert len(set(x.values())) == 6
    facets = []
    for i,j,k in combinations(range(6),3):
        signs = [det(sub(x[j],x[i]),sub(x[k],x[i]),sub(x[t],x[i]))
                 for t in range(6) if t not in (i,j,k)]
        if min(signs)>=0 or max(signs)<=0:
            assert 0 not in signs, "nontriangular supporting facet"
            facets.append((i,j,k))
    assert " ".join("".join(map(str,t)) for t in facets) == expected
    assert sum(abs(det(x[i],x[j],x[k])) for i,j,k in facets) == D
    assert sum(isqrt(10000*sum(z*z for z in a))+1 for a in increments) == L
    assert (36*10**6*D)**2 > 3*L**6
    # uniform lower bound 0.0080621 checked as exact fraction
    assert D*10**6*10**7 > 80621*6*L**3
    print(name, "PASS", f"D={D}, L={L}")

