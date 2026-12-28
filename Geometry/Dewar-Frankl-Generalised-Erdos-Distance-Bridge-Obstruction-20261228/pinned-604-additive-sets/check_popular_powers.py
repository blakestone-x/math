"""Finite tests for popular-powers.md. Python 3.10+, standard library."""

from collections import Counter
from fractions import Fraction as F
from itertools import product
from math import gcd, lcm, prod

if not __debug__:
    raise RuntimeError("Run with assertions")


def frequent():
    # Powers are counted by layer. A popular prime may still divide r_j.
    parents = []
    large = (7, 11, 13, 17, 19, 23, 29, 31, 37, 41, 43)
    for i in range(55):
        parents.append(2**(i % 5)*3**(1+i % 3)*5**(1+(i == 2)) *
                       7**(1+(i % 11 == 0))*large[(i+1) % 11])
    small = (2, 3)
    alpha = F(1, 4)
    layers = []
    for p in small + (5,) + large:
        layer = p
        while True:
            freq = F(sum(a % layer == 0 for a in parents), len(parents))
            if not freq or (p not in small and freq < alpha):
                break
            layers.append(p)
            layer *= p
    common = prod(layers)
    residual = [a//gcd(a, common) for a in parents]
    assert all(common*r == lcm(common, a) for r, a in zip(residual, parents))
    assert all(r % 2 and r % 3 for r in residual)
    assert common % 7 == 0 and any(r % 7 == 0 for r in residual)
    assert prod(p for p in layers if p not in small)**55 <= prod(parents)**4
    rows = []
    for r in residual:
        degree = sum(gcd(r, s) > 1 for s in residual)
        support = [p for p in (5,)+large if r % p == 0]
        assert degree <= alpha*len(support)*len(parents)
        rows.append(degree)
    print("frequent layers", common, "residual row counts", sorted(Counter(rows).items()))


def tiling():
    # C^{-1} may have fractional entries. Moved origins are also allowed.
    matrices = [((F(1, 2), 0), (0, F(1, 3))),
                ((0, F(1, 4)), (F(-1, 2), F(1, 2))),
                ((F(1, 5), F(1, 5)), (0, F(1, 5)))]
    D, M, N = 6, 70, 4
    counts = []
    for (a, b), (c, d) in matrices:
        den = lcm(*(v.denominator for v in (a, b, c, d)))
        step = lcm(den, D)
        det = a*d-b*c
        indices = set()
        for x, y in product(range(M), repeat=2):
            u, v = (d*x-b*y)/det, (a*y-c*x)/det
            indices.add((u//(N*step), v//(N*step), u % step, v % step))
        enlarged = set()
        for i, j, h, k in indices:
            for s, t in product(range(N), repeat=2):
                u, v = h+step*(i*N+s), k+step*(j*N+t)
                x, y = a*u+b*v, c*u+d*v
                assert x.denominator == y.denominator == 1
                assert -2*M <= x < 3*M and -2*M <= y < 3*M
                enlarged.add((x, y))
        assert len(enlarged) == N*N*len(indices)
        assert set(product(range(M), repeat=2)) <= enlarged
        counts.append((step, len(indices)))
    print("different affine matrices (clearing step, tiles)", counts)


def mixed_lifts():
    # The primitive input switches with the prime. Neither single lift suffices.
    for a, b, q in ((5, 13, 65), (25, 13, 325), (5, 169, 845)):
        left = Counter(a*s % q for s in range(q))
        right = Counter((b*t+7) % q for t in range(q))
        union = Counter()
        for s, t in product(left, right):
            union[(s+t) % q] += left[s]*right[t]
        assert len(left) < q and len(right) < q
        assert len(union) == q and set(union.values()) == {q}
        print("lift image sizes", len(left), len(right), len(union))


def selected():
    # Two uniform tests. Bad neighbors share a residual support.
    # Duplicated labels are deliberately given different supports.
    labels = list(product(range(5), range(13), range(2)))
    n = len(labels)
    supports = [((a+3*b+7*c) % 29, (b+4*c) % 17+29) for a, b, c in labels]
    bad = [[int(a != d and b != e and not set(supports[i]).isdisjoint(supports[j]))
            for j, (d, e, _) in enumerate(labels)] for i, (a, b, _) in enumerate(labels)]
    peak = F(5*13, 4*12)
    row = F(max(map(sum, bad)), n)*peak
    assert row < F(1, 5)
    cuts = 0
    for modulus in (3, 7, 11, 19, 43, 65):
        for r in range(modulus):
            small = {i for i in range(n) if i % modulus == r}
            big = set(range(n))-small
            raw = sum(labels[i][0] != labels[j][0] and labels[i][1] != labels[j][1]
                      for i, j in product(small, big))*peak
            loss = sum(bad[i][j] for i, j in product(small, big))*peak
            assert loss <= n*len(small)*row
            assert raw-loss >= F(len(small)*len(big), 2)
            cuts += 1
    print("weighted cut rectangles", cuts, "maximum lost row mass", row)


if __name__ == "__main__":
    frequent()
    tiling()
    mixed_lifts()
    selected()
