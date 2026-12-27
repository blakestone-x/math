"""Exact checks for longer.md. Run with Python 3.10+ from this directory."""
from fractions import Fraction as Q
from itertools import permutations
from collections import Counter
from check_series import core, edges, matrix, sum_product, brute


def margins():
    # (k+2)/(3k) = 1/3 + 2/(3k) <= 1/2 < 5/9 for k >= 4.
    assert Q(1, 3) + Q(2, 12) == Q(1, 2) < Q(5, 9)
    assert Q("2.002")*Q(9, 5) == Q("3.6036")
    assert Q(1, 18)*Q(9, 5) == Q("0.1")
    assert Q(1, 1999) < Q(1, 1000)
    assert Q("0.1")-Q("3.6036")*Q(".02") > Q(".024") > Q(".015") > Q(".0095")
    assert Q("0.1")-Q("3.6036")*Q(".012") > Q(".02")
    assert Q(".02")-Q(".005") == Q(".015") > Q(".002")
    assert Q(4, 100000) < Q(".02") and Q(2, 100000) < Q(1, 2000)
    assert Q(3, 4)*Q(".01") < Q(".1")
    assert Q(6, 100000)+Q(1, 10**14) < Q(".05")
    assert Q(1, 18) > Q(1, 1000)+Q("5.04")/100000
    # Lower bound increasing for all k >= 4 by a positive coefficient on 1-1/k.
    assert (Q(2, 3)-Q(".195"))*Q(3, 4)-Q(".09")/400000 > Q(".17")*Q("2.002")
    for k in [4, 5, 6, 10, 100]:
        limiting = Q(2*(k-1), 3)
        assert limiting - Q(k, 2) == Q(k-4, 6)
        for power in [1, 2, 10, 10**6]:
            lam = Q(1, power)
            exponent = limiting + lam*k/18
            assert exponent < Q(4*k-3, 5)
            assert exponent/k > Q(1, 2) + lam/1000 + Q("5.04")*lam/100000
            assert (exponent-limiting)/lam == Q(k, 18)
        print("k, limiting exponent, gap to k/2", k, limiting, limiting-Q(k, 2))


def uniform_marginals():
    count = 0
    for mask in range(1, 1 << 6):
        family = [e for i, e in enumerate(permutations(range(3), 2)) if mask >> i & 1]
        m = len(family)
        prob = {e: Q(1, m) for e in family}
        for j in range(18):
            family = [(y, x) for x, y in family]
            heads = Counter()
            for (x, y), mass in prob.items():
                heads[y] += mass
            degree = Counter(x for x, y in family)
            prob = {(x, y): heads[x]/degree[x] for x, y in family}
            assert set(prob.values()) == {Q(1, m)}
        count += 1
    print("Alternating directed marginals checked for", count, "families, 18 steps each")


def period():
    pts = [(0, 0), (1, 0), (1, 1), (0, 1), (2, 0), (2, 1), (3, 0)]
    # One triangle followed by two shared-vertex steps. A 4-arm copy
    # uses all seven vertices. Both starting phases occur in the long walk.
    xy = [(0, 1), (4, 3), (4, 5), (6, 5), (1, 2), (4, 0),
          (5, 3), (5, 6), (3, 6), (2, 0), (2, 1), (3, 4)]
    for reverse in (False, True):
        if reverse:
            xy = [(b, a) for a, b in xy]
        arm = edges(pts, xy)
        back = edges(pts, [(b, a) for a, b in xy])
        x, y = (set(c) for c in zip(*xy))
        parts = [arm, core(pts, y, 3), back, core(pts, x, 1),
                 arm, core(pts, y, 1), back]
        relaxed, injective = brute(parts)
        paired = sum_product([matrix(r) for r in parts])
        kernel = sum_product([matrix(r, "ordinary" if i % 2 else "groups")
                              for i, r in enumerate(parts)])
        assert sum(v*v for v in relaxed.values()) == paired <= kernel
        assert sum(injective.values())**2 <= len(injective)*paired
        print("Phase, injective records, paired count, kernel count",
              int(reverse), len(injective), paired, kernel)


if __name__ == "__main__":
    margins()
    uniform_marginals()
    period()

