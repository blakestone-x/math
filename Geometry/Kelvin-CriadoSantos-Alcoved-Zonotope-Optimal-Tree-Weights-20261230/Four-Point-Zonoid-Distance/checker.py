#!/usr/bin/env python3
"""Exact bounded diagnostics for the four-point zonoid distance theorem.
Run with python3 checker.py. All distances and support values use integers.
"""
from itertools import product, permutations, combinations
from collections import Counter

# Scale d[i,j] by 8, so epsilon=Delta/8 is integral in scaled units.
pairs = list(combinations(range(4), 2))
match = [((0,1),(2,3)), ((0,2),(1,3)), ((0,3),(1,2))]
c = Counter()
for vals in product(range(1,6), repeat=6):
    d = {p:8*x for p,x in zip(pairs,vals)}
    get = lambda D,i,j: D[tuple(sorted((i,j)))] if i!=j else 0
    if any(get(d,i,j)>get(d,i,k)+get(d,k,j)
           for i,j,k in permutations(range(4),3)):
        continue
    c['metric'] += 1
    sums = [sum(d[p] for p in ma) for ma in match]
    order = sorted(range(3), key=lambda j:sums[j], reverse=True)
    D = (sums[order[0]]-sums[order[1]])//8
    if D:
        c['non-tree'] += 1
    m = order[0]
    a = {p:x+(-D if p in match[m] else D) for p,x in d.items()}
    assert all(v>=0 for v in a.values())
    assert all(get(a,i,j)<=get(a,i,k)+get(a,k,j)
               for i,j,k in permutations(range(4),3))
    S = [sum(a[p] for p in ma) for ma in match]
    x = [(S[m]-Si)//2 for Si in S]
    assert all((S[m]-Si)%2 == 0 for Si in S)
    assert all(v>=0 for v in x)
    # Twice each segment weight, avoiding half-integer pendant lengths.
    X = [2*v for v in x]
    T = []
    for i in range(4):
        other = next(p for p in match[m] if i not in p)
        j,k = other
        T.append(get(a,i,j)+get(a,i,k)-get(a,j,k))
    assert min(T)>=0
    for i,j in pairs:
        h2 = T[i]+T[j]+sum(X[l] for l,ma in enumerate(match)
                            if (i in ma[0])!=(j in ma[0]))
        assert h2==2*get(a,i,j)
        assert abs(h2-2*d[(i,j)])<=2*D
        c['root check'] += 1
    for l,ma in enumerate(match):
        h2 = sum(T)+2*X[l]
        target = 2*min(sums[j] for j in range(3) if j!=l)
        assert abs(h2-target)<=4*D
        c['signed center check'] += 1
print(c)
assert c == Counter({'root check':37926, 'signed center check':18963,
                     'metric':6321, 'non-tree':4212})
print("PASS")
