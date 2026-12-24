#!/usr/bin/env python3
"""Exact integer Bareiss check of the all-dimensional mutation at d=4,5,6."""
from itertools import combinations
from math import factorial

def determinant(rows):
    a = [r.copy() for r in rows]
    n = len(a)
    prev, sign = 1, 1
    for k in range(n-1):
        if a[k][k] == 0:
            i = next((i for i in range(k+1,n) if a[i][k]),None)
            if i is None:
                return 0
            a[k],a[i] = a[i],a[k]
            sign = -sign
        pivot = a[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):
                z = a[i][j]*pivot-a[i][k]*a[k][j]
                assert z % prev == 0
                a[i][j] = z//prev
            a[i][k] = 0
        prev = pivot
    return sign*a[-1][-1]

def check(d, mutated):
    n, N = 2*d, 2*d-1
    labels = range(n)
    D = 4*(N-1)
    columns = [[1]+[i**k*(D if k>=d-1 else 1) for k in range(1,d+1)]
               for i in labels]
    if mutated:
        a = (-1)**d*factorial(d-1)*(2*N-1)
        columns[0][-2:] = [2*a, (d*(d-1)+1)*a]
    minors = {I: determinant([[columns[i][j] for i in I]
                              for j in range(d+1)])
              for I in combinations(labels,d+1)}
    assert all(minors.values())
    target = tuple(range(d))+(N,)
    negatives = [I for I,value in minors.items() if value<0]
    assert negatives == ([target] if mutated else [])
    circuits = {}
    for C in combinations(labels,d+2):
        circ = tuple((-1)**k*minors[C[:k]+C[k+1:]] for k in range(d+2))
        assert all(sum(coef*columns[i][j] for i,coef in zip(C,circ))==0
                   for j in range(d+1))
        assert all(circ)
        circuits[C] = circ
    minsize = min(min(sum(c>0 for c in v),sum(c<0 for c in v))
                  for v in circuits.values())
    assert minsize == d//2 + (0 if mutated else 1)
    parts = []
    for A in combinations(labels,d):
        if 0 not in A:
            continue
        for C,coef in circuits.items():
            signs = [v*(1 if i in A else -1) for i,v in zip(C,coef)]
            if all(v>0 for v in signs) or all(v<0 for v in signs):
                parts.append(A)
                break
    return parts

for d, expected in [(4,13),(5,45),(6,181)]:
    a,b = check(d,False),check(d,True)
    assert a == b and len(a)==expected
    print("PASS d=%d: exact unique flipped minor, circuit sums, minimum class, and %d identical crossing partitions"%(d,len(a)))
