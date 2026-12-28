"""Reversible bridge, time reversal, and coupon window diagnostics.

Python 3.10+. The bridge and moment identities are exact. Decimal calculations
are illustrations of the complete graph formula, not asymptotic evidence for
the general theorem. No mixing assumption enters the bridge checks.
"""
from collections import Counter, defaultdict
from decimal import Decimal as Dec, localcontext
from fractions import Fraction as F
from itertools import product
from math import comb, log, prod, sqrt


def kernels(w, steps):
    n = len(w)
    v = range(n)
    weights = [sum(row) for row in w]
    p = [[F(z, total) for z in row] for total, row in zip(weights, w)]
    ps = [[[F(i == j) for j in v] for i in v]]
    for _ in range(steps):
        last = ps[-1]
        ps.append([[sum(last[i][k]*p[k][j] for k in v) for j in v] for i in v])
    return ps, [F(z, sum(weights)) for z in weights]


def chains():
    # Long line, hub, nearly disconnected cliques, nonuniform holds, and
    # conductances making the smallest and largest weights very different.
    for n in (3, 4, 5):
        yield [[int(abs(i-j) == 1) for j in range(n)] for i in range(n)]
        yield [[int((i == 0) != (j == 0)) for j in range(n)] for i in range(n)]
    yield [[101, 1, 0, 0], [1, 7, 3, 0], [0, 3, 0, 20], [0, 0, 20, 1]]
    yield [[1, 0, 0, 1], [0, 0, 10**5, 11], [0, 10**5, 0, 13], [1, 11, 13, 0]]
    yield [[0, 10**6, 0, 0], [10**6, 0, 1, 0],
           [0, 1, 0, 10**6], [0, 0, 10**6, 0]]
    yield [[int(i != j) for i in range(4)] for j in range(4)]
    yield [[1, 1, 1], [1, 8, 2], [1, 2, 11]]


def test_chain(w):
    n = len(w)
    v = range(n)
    ps, pi = kernels(w, 14)
    p = ps[1]
    stats = Counter()
    for d in range(1, 6):
        # Enumerate endpoint-conditioned bridges. The ordinary and reversed
        # laws must agree after weighting just the initial state.
        by_ends = defaultdict(list)
        for path in product(v, repeat=d+1):
            prob = prod(p[x][y] for x, y in zip(path, path[1:]))
            if not prob:
                continue
            a, b = path[0], path[-1]
            assert pi[a]*prob == pi[b]*prod(p[y][x] for x, y in zip(path, path[1:]))
            by_ends[a, b].append((path, prob/ps[d][a][b]))
            stats["paths"] += 1
        bridge_mean = {}
        for (a, b), records in by_ends.items():
            assert sum(prob for path, prob in records) == 1
            visit = [sum(prob*path.count(i) for path, prob in records) for i in v]
            hits = [sum(prob for path, prob in records if i in path) for i in v]
            assert all(z <= y for z, y in zip(hits, visit)) and sum(visit) == d+1
            bridge_mean[a, b] = visit
            for i in v:
                assert visit[i] == sum(ps[j][a][i]*ps[d-j][i][b] for j in range(d+1))/ps[d][a][b]
                if a != i != b and hits[i] == 1:
                    stats["forced interior hits"] += 1
            stats["bridge laws"] += 1
            for s in (1, 2, 3):
                shifted = [sum(visit[x]*ps[s][x][i] for x in v) for i in v]
                err = sum(abs(u-z) for u, z in zip(visit, shifted))
                # Only this final Pinsker comparison uses floating point.
                assert float(err) <= 2*s + sqrt(2*(d+1)*s*(-log(float(ps[d][a][b])))) + 1e-11
                lhs = sum(x*x for x in hits)
                upper = sum(u*u for u in shifted)+2*err
                assert lhs <= upper
                stats["smoothed comparisons"] += 1
        # Average the sum of two fine bridge means over the shared midpoint.
        # The midpoint is counted twice in the fine decomposition.
        for a, b in product(v, repeat=2):
            if not ps[2*d][a][b]:
                continue
            for i in v:
                fine = sum(ps[d][a][c]*ps[d][c][b] *
                           (bridge_mean[a, c][i]+bridge_mean[c, b][i]-int(i == c))
                           for c in v if (a, c) in bridge_mean and (c, b) in bridge_mean)
                coarse = sum(ps[j][a][i]*ps[2*d-j][i][b] for j in range(2*d+1))
                assert fine == coarse
                stats["nested means"] += 1
        for s in (1, 2, 3):
            for i in v:
                # Weighted smoothing of cross-time collisions gives the
                # diagonal return band exactly without any degree factor.
                x = sum(pi[a]*ps[s][a][i]*sum(ps[s+r][a][i] for r in range(d+1)) for a in v)
                y = pi[i]*sum(ps[2*s+r][i][i] for r in range(d+1))
                assert x == y
                stats["reversed collisions"] += 1
        for i, j in product(v, repeat=2):
            if i == j or pi[j] > pi[i]:
                continue
            g = max(sum(ps[r][k][k] for r in range(1, d+2)) for k in [i, j])
            lhs = sum(ps[r][i][j] for r in range(1, d+1))
            assert g > 1 or lhs*lhs <= 9*g
            stats["oriented pair tests"] += 1
            stats["with return sum at most one"] += int(g <= 1)
    return stats


def complete(n, z):
    """Bonferroni for the complete graph using high precision arithmetic."""
    with localcontext() as ctx:
        ctx.prec = 65
        m = int((Dec(n).ln()+z)*n)
        s = Dec(0)
        for j in range(126):
            term = Dec(comb(n-1, j))*(1-Dec(j)/(n-1))**m
            s += (-1)**j * term
            if j > 15 and term < Dec("1e-38"):
                break
        assert term < Dec("1e-38")
        return s


if __name__ == "__main__":
    assert __debug__
    tests = list(chains())
    totals = sum((test_chain(w) for w in tests), Counter())
    print("Reversible kernels:", len(tests))
    for k in sorted(totals):
        print(k, totals[k])
    assert totals["forced interior hits"] and totals["with return sum at most one"]
    print("Complete graph window (illustration only, Decimal + Bonferroni)")
    print("    n             z=-1            z=0            z=1")
    for n in (128, 1024, 8192, 65536, 524288):
        print(f"{n:6d}", *(f"{complete(n,z):14.10f}" for z in (-1, 0, 1)))
    print(" limit", *(f"{(-Dec(-z).exp()).exp():14.10f}" for z in (-1, 0, 1)))
    print("PASS finite diagnostics only")
