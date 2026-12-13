"""Exact finite identities for the offline convergence criterion (Python 3).

All eigenspace and limit claims in the proof are analytic. The calculations
below use only rational numbers and finite Gaussian moment identities.
"""
from fractions import Fraction as F
from itertools import product
from math import comb, prod


def scale(w):
    # A fixture with five sizes, some of which may be absent, and one
    # extra unit of probability weight at infinity.
    return [(F(1, i*i), F(a, sum(w)+1))
            for i, a in zip(range(2, 7), w) if a]


def rank(points, size):
    return sum((t*p for t, p in points if t <= size), F(0))


def inverse(table, v):
    # y(v) from the generalized inverse itself, not price lengths.
    return min(t for t, r in table if r >= v)


def plateaux():
    laws = intervals = shifts = flat = closed_errors = 0
    for w in product(range(3), repeat=5):
        if not any(w):
            continue
        laws += 1
        points = scale(w)
        table = sorted((t, rank(points, t)) for t, p in points)
        prices = sorted([F(1)]+[1/t for t, p in points])
        cells = [(lo, hi, rank(points, 1/hi))
                 for lo, hi in zip(prices, prices[1:])]
        # Direct integration at the midpoint and at the closed endpoint.
        for lo, hi, v in cells:
            assert rank(points, 2/(lo+hi)) == v
            assert rank(points, 1/lo) != v or lo == 1
            n = round(1/v)
            if F(1, n) > table[-1][1]:
                n += 1
            sn = inverse(table, F(1, n))
            root = next(F(1, i) for i in range(2, 7) if sn == F(1, i*i))
            assert 1/inverse(table, v) == hi
            # Any threshold inside a flat interval can be compared to
            # the inverse price by charging at most the full plateau.
            for q in (F(1, 3), F(1, 2), F(1)):
                z = lo+(hi-lo)*q
                assert 0 <= root*(1/inverse(table, v)-z) <= root*(hi-lo)
                flat += 1
            for k in (n-2, n-1, n+1, n+2, 2*n):
                if k <= 0 or F(1, k) > table[-1][1]:
                    continue
                sk = inverse(table, F(1, k))
                rk = next(F(1, i) for i in range(2, 7) if sk == F(1, i*i))
                for _, _, r in cells:
                    xn = (n*r-1)/root
                    xk = (k*r-1)/rk
                    assert xk == (F(k, n)*(1+root*xn)-1)/rk
                    shifts += 1
        ranks = [F(0)]+[v for _, v in table]
        tests = sorted(ranks[1:]+[(a+b)/2 for a, b in zip(ranks, ranks[1:])])
        for a in tests:
            for b in tests:
                if a >= b:
                    continue
                cost = 1/inverse(table, a)-1/inverse(table, b)
                assert cost == sum(hi-lo for lo, hi, r in cells if a <= r < b)
                if cost != sum(hi-lo for lo, hi, r in cells if a <= r <= b):
                    closed_errors += 1
                intervals += 1
    assert closed_errors > 0
    print("atomic laws:", laws, "inverse intervals:", intervals,
          "wrong closed-endpoint widths:", closed_errors)
    print("flat-threshold bounds:", flat, "horizon coordinate identities:", shifts)


def gaussian(c, k):
    # Raw moments with c the variance; c=0 denotes an atom at zero.
    return F(0) if k % 2 else c**(k//2)*prod(range(1, k, 2))


def psi_moment(c, k):
    # Integrate x^k (y-|x|)_+ first for the positive half of a Gaussian.
    return gaussian(c, k+2)/((k+1)*(k+2)) if k % 2 == 0 else F(0)


def moments():
    tests = convolutions = 0
    for d in (F(1, 7), F(1, 2), F(1), F(2), F(10, 3), F(5)):
        c = (d+1)/(d+2)
        gamma = 1/(d+1)
        assert psi_moment(c, 0) == c/2
        assert gamma*psi_moment(c, 0) == 1/(2*(d+2))
        for k in range(23):
            lhs = k*(k-1)*psi_moment(c, k-2) if k >= 2 else F(0)
            assert lhs == gaussian(c, k)-(k == 0)
            tests += 1
            for j in range(1, 13):
                assert gaussian((j+1)*c, k) == sum(
                    comb(k, i)*gaussian(j*c, i)*gaussian(c, k-i)
                    for i in range(k+1))
                convolutions += 1
    print("kernel second-derivative moments:", tests,
          "Gaussian semigroup identities:", convolutions)


def words():
    # x=t^(-1/2): T_h sends x to x-h/2+3h^2/(8x)+O(x^-2);
    # the inverse negates both displayed shifts. Verify the formal jets
    # and the word slopes for positive and negative lattice steps.
    steps = [F(i, 3) for i in (-3, -1, 1, 3)]
    count = lattice = 0
    for h in steps:
        b, q = -h/2, 3*h*h/8
        assert h+2*b == 0 and 2*q+b*b+2*b*h == 0
    for seq in product([(h, s) for h in steps for s in (-1, 1)], repeat=4):
        r = sum(s*h for h, s in seq)
        dx = sum(-s*h/2 for h, s in seq)
        assert -2*dx == r
        # Phases 4*pi*x/p are measured in turns; p=1/3.
        assert (2*dx/F(1, 3)).denominator == 1
        lattice += 1
        for d in (F(1, 7), F(1), F(5)):
            assert sum(s*d*h for h, s in seq) == d*r
            count += 1
    assert (2*(-F(1, 6)/2)/F(1, 3)).denominator == 2
    print("signed-word slopes:", count, "whole-turn lattice phases:", lattice)


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Assertions must be enabled")
    plateaux()
    moments()
    words()
    print("PASS: finite diagnostics only")
