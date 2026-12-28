"""Finite checks for cluster-rank.md. Python 3.10+, standard library only."""

from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import combinations, product
from math import comb, gcd

if not __debug__:
    raise RuntimeError("Run with assertions enabled")


def bisector(x, y):
    a, b = (2*(v-u) for u, v in zip(x, y))
    c = sum(v*v-u*u for u, v in zip(x, y))
    g = gcd(a, b, c)
    if a < 0 or (a == 0 and b < 0):
        g = -g
    return a//g, b//g, c//g


def witnesses():
    # Enumerate samples and count only unique hits at the new target.
    points = list(product(range(7), repeat=2))
    n = len(points)
    old = {points.index(x) for x in ((2, 2), (3, 3), (4, 3))}
    groups = defaultdict(list)
    for a, b in combinations(range(n), 2):
        groups[bisector(points[a], points[b])].append((a, b))
    W, s, t = 3, 3, len(old)
    p = F(s, n)
    loss = t*(2*p+W*p*p)
    assert loss <= F(1, 2)
    attempts = []
    by_edge = defaultdict(list)
    by_z = defaultdict(list)
    for (a, b, c), pairs in groups.items():
        if len(pairs) <= W:
            continue
        if sum(a*x+b*y == c for x, y in points) < 2:
            continue
        assert len({v for e in pairs for v in e}) == 2*len(pairs)
        for e in pairs:
            if len(set(e) & old) != 1:
                continue
            y, = set(e) & old
            z, = set(e) - old
            for witness in [f for f in pairs if f != e][:W]:
                idx = len(attempts)
                attempts.append((y, z, witness))
                by_edge[witness].append(idx)
                by_z[z].append(idx)
    shared = disjoint = 0
    for y, z, edge in attempts:
        competitors = Counter()
        for idx in by_z[z]:
            u, _, other = attempts[idx]
            if u == y and other == edge:
                continue
            overlap = len(set(edge) & set(other))
            assert overlap <= 1
            if overlap:
                competitors[u] += 1
                shared += 1
            else:
                disjoint += 1
        assert all(a <= 2 for a in competitors.values())
    assert shared and disjoint
    hits = [0]*len(attempts)
    total = [0]*len(attempts)
    best = 0
    for sample in combinations(range(n), s):
        raw = defaultdict(list)
        for edge in combinations(sample, 2):
            for idx in by_edge.get(edge, ()):
                raw[attempts[idx][1]].append(idx)
                total[idx] += 1
        successes = [v[0] for v in raw.values() if len(v) == 1]
        best = max(best, len(successes))
        for idx in successes:
            hits[idx] += 1
    assert set(total) == {comb(n-2, s-2)}
    successes = F(sum(hits), comb(n, s))
    assert min(hits) >= (1-loss)*total[0]
    assert min(hits) >= p*p*comb(n, s)/4
    assert successes <= best
    print("grid samples", comb(n, s), "attempts", len(attempts),
          "shared/disjoint competitor counts", shared, disjoint)
    print("minimum conditional retention", F(min(hits), total[0]),
          "expected distinct successes", successes, "maximum", best)


def squared(x):
    return sum(t*t for t in x)


def localize(D, blocks, unused, b):
    # F is the normalized adjacency on disjoint copies of K_{D,D},
    # tensored with I_2, with zero blocks on unused sites. I-F is a
    # Gram matrix of normalized edge differences and identity blocks.
    # Select F_H by removing a perfect matching in every component.
    n = 2*D*blocks + unused
    r = 2*blocks
    H = F(n, D)
    edges = []
    for start in range(0, 2*D*blocks, 2*D):
        for x, y in product(range(D), repeat=2):
            if x != y:
                edges.append((start+x, start+D+y))
                edges.append((start+D+y, start+x))
    # The kernel projection is I_2/(2D) on each component square.
    projected_trace = sum(F(2, 2*D*D) for _ in edges)
    assert projected_trace == F((D-1)*r, D)
    assert projected_trace >= F(r, b)
    j = 2
    while b**(2*(j-1))*r < H*b*b:
        j += 1
    assert b**(2*j)*r <= b**6*H
    # By transitivity the nonzero columns have equal squared norm.
    x = [1]+[0]*(n-1)
    powers = []
    norms = []
    for i in range(1, max(j, 5)+1):
        y = [0]*n
        for v, w in edges:
            y[v] += x[w]
        x = y
        powers.append(x)
        norms.append(F(squared(x), D**(2*i)))
        trace = 2*D*blocks*norms[-1]
        assert 2*trace >= r*(projected_trace/r)**(2*i)
        assert trace >= F(r, b**(2*i))
    assert norms[0] <= H/n
    assert norms[j-1] >= F(r, n*b**(2*j))
    i = next(i for i in range(j-1) if norms[i+1]*b**4 >= norms[i])
    x, y = powers[i], powers[i+1]
    xx, yy = squared(x), squared(y)
    cap2 = F(n*b**(2*j), r)
    assert sum(x)**2 <= cap2*xx and sum(y)**2 <= cap2*yy
    # The consecutive normalized columns have disjoint supports by
    # bipartiteness, so the squares of their sum are rational.
    assert not any(t*u for t, u in zip(x, y))
    a2 = [F(t*t, xx)+F(u*u, yy) for t, u in zip(x, y)]
    assert sum(a2) == 2
    threshold = 1/(200**2*cap2*b**8)
    cut = [t if t >= threshold else F(0) for t in a2]
    assert sum(a2)-sum(cut) <= F(1, 100*b**4)
    lower = sum(min(cut[v], cut[w]) for v, w in edges)/D
    upper = sum(max(cut[v], cut[w]) for v, w in edges)/D
    assert lower*upper >= F(1, b**4) and upper <= 8
    sizes = []
    integral = prev = F(0)
    for t in sorted(set(cut)-{0}):
        U = {v for v in range(n) if cut[v] >= t}
        weight = F(sum(v in U and w in U for v, w in edges), D)
        integral += (t-prev)*weight
        prev = t
        if weight*32*b**4 >= len(U):
            sizes.append(len(U))
    assert integral == lower
    assert sizes and max(sizes) <= min(2*D, 400*b**10*n*H/(r*r))
    print("spectral example", (n, D, r), "moment", 2*j,
          "selected step", i+1, "level sizes", sorted(sizes))


def exponents():
    # Discrete scale check, with b=L and the absolute constants stripped
    # off. Exponents of two are used to avoid large logarithms.
    cases = 0
    for ell in range(9, 13):
        n = 2**ell
        threshold = n//2-6*ell
        rank = n//4+5*ell
        for H in range(rank-2*ell, threshold+1):
            j = 2
            while 2*(j-1)*ell < H+2*ell-rank:
                j += 1
            assert 2*j*ell <= 6*ell+H-rank
            for N in (n-H-4*ell, min(n, 10*ell+n+H-2*rank)):
                twice_p = 8*ell-N-H
                w = -4*ell+N+2*H-n
                assert N >= threshold and w >= 0
                assert threshold*2+twice_p <= 0
                assert threshold+w+twice_p <= 0
                assert 2*(N+ell)+twice_p <= 2*rank
                cases += 1
    print("scale endpoints", cases)


if __name__ == "__main__":
    witnesses()
    localize(8, 2, 32, 3)
    localize(6, 1, 372, 2)
    exponents()
