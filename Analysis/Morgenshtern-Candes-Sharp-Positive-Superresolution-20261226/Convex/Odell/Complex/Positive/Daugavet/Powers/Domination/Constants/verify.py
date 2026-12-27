"""Exact finite checks for the one-state and two-functional lower bounds."""
from fractions import Fraction as F
from itertools import combinations, product
from math import comb
from collections import Counter


def wedges(m):
    n = 2*m+1
    source = list(combinations(range(n), m))
    target = list(combinations(range(n), m+1))
    incoming, outgoing = Counter(), Counter()
    gram = Counter()
    # Every nonzero entry of C_j is an ordered wedge with coefficient ±1.
    for sub in source:
        images = []
        for j in range(n):
            if j in sub:
                continue
            row = tuple(sorted(sub + (j,)))
            images.append((row, j, (-1)**row.index(j)))
            incoming[sub] += 1
            outgoing[row] += 1
        for (r, j, a), (s, k, b) in product(images, repeat=2):
            if r == s:
                gram[j, k] += a*b
    assert set(incoming) == set(source) and set(outgoing) == set(target)
    assert set(incoming.values()) == set(outgoing.values()) == {m+1}
    assert gram == Counter({(j, j): comb(2*m, m) for j in range(n)})
    assert len(source) == len(target)
    print(f"m={m}, matrix side={2*len(source)}, K² >= {F(2*n, m+1)}")


def compositions(n, k):
    if k == 1:
        yield (n,)
    else:
        for i in range(n+1):
            for tail in compositions(n-i, k-1):
                yield (i,) + tail


def cost(x, y):
    # Two diagonal right densities of rank at most m. For left densities
    # also check every permutation of their eigenvectors in a common basis.
    from itertools import permutations
    m = len(x)-1
    beta = sorted((u+v for u, v in zip(x, y)), reverse=True)
    best = 0
    for z in set(permutations(sorted(y)[1:])):
        alpha = sorted((u+v for u, v in zip(sorted(x)[1:], z)), reverse=True)
        # Twice the parameter t, at the boundary and all breakpoints.
        low = 2*beta[m]
        trials = {low} | {max(low, b-a) for a, b in zip(alpha, beta)}
        dv = min(sum(max(2*a+t, 2*b-t) for a, b in zip(alpha, beta))
                 for t in trials)
        best = max(best, F(dv, 2))
    return best


for m in range(1, 8):
    wedges(m)
for m in range(1, 4):
    s = 2*(m+1)
    ls = {a: [x for x in compositions(a, m+1) if min(x) == 0]
          for a in range(s+1)}
    for a in range(s+1):
        b = s-a
        val = max(cost(x, y) for x in ls[a] for y in ls[b])
        assert val == min(s+m*a, s+m*b, 2*s-F(s, m+1))
    print(f"m={m}, diagonal grids, every split of trace {s} passed")
