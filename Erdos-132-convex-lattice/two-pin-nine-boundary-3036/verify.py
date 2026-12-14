"""3036: exact scalar guards and the full nine-mark boundary test."""
from fractions import Fraction as Q
from itertools import combinations, product
from math import isqrt, comb
from collections import Counter

if not __debug__:
    raise RuntimeError("Assertions must be enabled.")

S = 10**11


def down(x):
    assert x >= 0
    return Q(isqrt(x.numerator*S*S//x.denominator), S)


def up(x):
    return down(x) + Q(1, S)


def lower_cos(t):
    assert 0 < t < 1
    return 1-t*t/2+t**4/24-t**6/720


lo, hi = Q(16, 15), Q("1.117")
t, p = Q(".325"), Q(".4617")
assert lower_cos(t) > (hi+1)/(2*hi) and lower_cos(p) > 1/hi
assert down(Q(48))*t + 2*p > Q(22, 7)
print("seven-turn diameter cap D<1.117")

# Two-pin contact guards, intentionally also valid in the eight-vertex band.
D, m, r = Q("1.143"), Q(".162"), Q(".97")
assert D < Q(4, 3) and (D+3*m)**2 < 3
assert 1-m/7 > r and 1/(7*r) < Q(1, 6)
assert (D+2*m)**2 < 1+r*r+2*r/8
assert (D+m)**2 < 2*r*r
assert Q(1, 6)-Q(1, 6)**3/6 > Q(1, 8)
assert (Q(7, 6))**2*3 > 4
print("two-pin normal guards: D<1.143, m<.162")

N = 512
slacks = []
for j in range(N):
    d = lo + (hi-lo)*j/N
    e = lo + (hi-lo)*(j+1)/N
    X = 2-d
    M = up(e*e-X*X/4)-down(1-X*X/4)
    assert d > 2*M > 0
    C = 1/M - 1/d
    L, U = (1+X/d)/C, (2+X/d)/C
    J = 2*(d-2*M)*down(1-1/d**2)/M - 2*X/d
    row = Q(".13")-M, d-8*M, J-4, d*(d-1)-L*U, d*(d-1)/L-Q(".45")
    assert all(v > 0 for v in row)
    slacks.append(row)
assert 3*Q(".13") < Q(".45")
print(N, "closed bins, slack floors at 10^-6 for .13-m, D-8m, J-4, product, quotient")
print([int(min(col)*10**6) for col in zip(*slacks)])

# A positive cost per interval; code 100 is an unrestricted (broken) link.
def compositions(n, k):
    if k == 1:
        assert n >= 1
        yield (n,)
        return
    for j in range(1, n-k+2):
        for tail in compositions(n-j, k-1):
            yield (j,)+tail


def cost_rows(k, f):
    for bad in combinations(range(k), f):
        for costs in compositions(11-f, k-f):
            parts = iter(costs)
            yield tuple(100 if j in bad else next(parts) for j in range(k))


def test(keep, costs):
    # All directed interval distances in the cyclic order of marked partners.
    dist = {}
    for k, u in enumerate(keep):
        j, length = k, 0
        while True:
            length += costs[j]
            j = (j+1) % len(keep)
            if j == k:
                break
            dist[u, keep[j]] = length

    edges = [i for i in range(8) if i in keep and i+1 in keep]
    for i in edges:
        if min(dist[i, i+1], dist[i+1, i]) < 7:
            return "diameter"

    turns = [dist.get((j-1, j+1), 100) for j in range(1, 8)]
    if any(a+b < 4 for a, b in zip(turns, turns[1:])):
        return "adjacent"

    # Edge i points from even e_i to odd o_i. Reverse j to i+half-period
    # uses e_j -> o_i and o_j -> e_i. Omit the forward gap-two test.
    for i, j in combinations(edges, 2):
        if j-i == 1:
            continue
        ei, oi = i+(i % 2), i+1-(i % 2)
        ej, oj = j+(j % 2), j+1-(j % 2)
        assert not ei % 2 and not ej % 2 and oi % 2 and oj % 2
        if j-i >= 3 and dist[ei, ej]+dist[oi, oj] < 5:
            return "forward"
        if dist[ej, oi]+dist[oj, ei] < 5:
            return "reverse"
    return "last"


order = (0, 2, 4, 6, 8, 1, 3, 5, 7)
last = []
for h in range(3):
    report = Counter()
    k, f = 9-h, 3-h
    for missing in combinations(range(9), h):
        keep = tuple(i for i in order if i not in missing)
        for costs in cost_rows(k, f):
            reason = test(keep, costs)
            report[reason] += 1
            if reason == "last":
                last.append((missing, costs))
    count = comb(9, h)*comb(k, f)*comb(11-f-1, k-f-1)
    assert sum(report.values()) == count
    print("h", h, "rows", count, sorted(report.items()))

assert last == [((3,), (1, 4, 1, 1, 100, 1, 100, 1)),
                ((5,), (1, 1, 4, 1, 1, 100, 1, 100))]
for missing, costs in last:
    keep = tuple(i for i in order if i not in missing)
    edges = {(a, b): c for a, b, c in zip(keep, keep[1:]+keep[:1], costs)}
    if missing == (5,):
        edges = {(8-b, 8-a): v for (a, b), v in edges.items()}
    assert edges[0, 2] == edges[4, 6] == edges[1, 5] == 1
    print("last", missing, costs, "skipped-chord contradiction")
