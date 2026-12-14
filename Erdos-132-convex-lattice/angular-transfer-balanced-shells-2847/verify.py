#!/usr/bin/env python3
"""Exact scalar inequalities and finite diagnostics for 2847."""
from collections import Counter
from fractions import Fraction as F
from itertools import combinations, combinations_with_replacement, product
from math import comb

if not __debug__:
    raise RuntimeError("Run with assertions enabled")


def B(k):
    return 3*k*k + 4*k + 8


def U(k):
    return k*k + F(4*k, 9) + F(2, 5)


def rho(k):
    return F(4*(k-1)*(4*k+1), 3*k*(k+1)**2)


def bound(k):
    J = k*(k+1)//2
    good = (k+1)*comb(k, 2) + comb(k, 3)
    assert rho(k) == F(2*good, J*J)
    mass = F(4, 5*k)
    n = 16*k*k*B(k)
    assert n*mass**2 == F(256*B(k), 25)
    d = F(5, k+1)*(F(2, 3)+F(25, 16*B(k)))
    assert d == 2/(J*mass)*(F(2, 3)+16/(n*mass**2))
    end = (1-F(1, J))*F(25, 64*B(k))
    assert end == (1-F(1, J))*4/(n*mass**2)

    def phi(c):
        z = c*k*k/U(k)
        assert 0 < mass*z/6 < 1
        return z*(2+(1-mass*z/6)**3)/3
    return (d + end + rho(k)*phi(F(771, 500))
            + (1-F(1, J)-rho(k))*phi(F(1943, 1000)))


def certificate(f, degree):
    # Newton coefficients of the polynomial in the binomial basis at 2.
    v = [f(k) for k in range(2, degree+4)]
    first = []
    for _ in range(degree+1):
        first.append(v[0])
        v = [b-a for a, b in zip(v, v[1:])]
    assert v == [0]
    assert first[0] > 0 and min(first) >= 0
    return ''.join('+' if x else '0' for x in first)


def check_all_k():
    assert F(771, 500)**3 > F(1875, 512)
    assert F(1943, 1000)**3 > F(1875, 256)
    f = lambda k: B(k)*k**4 - 3*U(k)**3
    g = lambda k: (F(1943, 1000)-bound(k))*k*(k+1)**2*B(k)*U(k)**4
    print("Newton signs at 2:", certificate(f, 6), certificate(g, 13))
    n = 16*4**2*B(4)
    assert n == 18432
    assert 16*2**2*B(2) == 1792
    assert F(1000, 1943)-F(1, 2)-F(1, 1792*1793) > F(1, 75)
    print("all-k comparison PASS; k=4 cutoff:", n)


def span(t):
    return (t[1]-t[0])**2, (t[1]+t[0])**2


def comparable(x, y):
    a, b = span(x)
    c, d = span(y)
    return (a-c)*(b-d) >= 0


def check_inventory():
    # Descending gaps: no extra pairs forced by interval comparison.
    pairs = 0
    for k in range(2, 16):
        radii = [2**k-2**(k-i) for i in range(1, k+1)]
        tags = list(combinations_with_replacement(radii, 2))
        seen = sum(bool(set(x) & set(y)) or comparable(x, y)
                   for x, y in combinations(tags, 2))
        assert seen == (k+1)*comb(k, 2) + comb(k, 3)
        pairs += seen
    print("tag-control totals, k=2..15:", pairs)


# Twice the cosine of j*pi/6 in the basis (1,sqrt(3)).
COS2 = [(2, 0), (0, 1), (1, 0), (0, 0), (-1, 0), (0, -1), (-2, 0)]


def label(t, i):
    r, s = t
    i = min(i % 12, (-i) % 12)
    a, b = COS2[i]
    return r*r+s*s-r*s*a, -r*s*b


def angle_pairs(test):
    # (minor angular gap, shorter cyclic rank gap) on a subset of Z/12.
    return Counter((min(abs(a-b), 12-abs(a-b)), min(j-i, len(test)-j+i))
                   for (i, a), (j, b) in combinations(enumerate(test), 2))


def check_cosines():
    grid = range(7)
    targets = [(0,), (0, 6), (0, 1, 6), (0, 2, 3, 5, 9, 11), tuple(range(12))]
    shifts = [tuple(sorted((2-i) % 12 for i in a)) for a in targets]
    for a, c in zip(targets, shifts):
        assert angle_pairs(a) == angle_pairs(c)
    tags = list(combinations_with_replacement(range(1, 9), 2))
    counts = Counter()
    unique = 0
    for x, y in combinations(tags, 2):
        good = comparable(x, y)
        agree = [(i, j) for i, j in product(grid, grid)
                 if label(x, i) == label(y, j)]
        gaps = Counter()
        for (i, j), (ii, jj) in combinations(agree, 2):
            assert i < ii and j < jj
            d, e = ii-i, jj-j
            gaps[d, e] += 1
            if not good:
                assert (d > e if span(x)[0] > span(y)[0] else d < e)
        assert max(gaps.values(), default=0) <= (1 if good else 2)
        unique += int(bool(gaps))
        for pick in range(len(targets)):
            A = targets[pick]
            C = shifts[pick] if pick % 2 == 0 else targets[pick+1]
            B0, D0 = targets[4], shifts[3]
            m, p, h, q = map(len, (A, B0, C, D0))
            # Ordered equal-distance quadruples, including zero.
            left = Counter(label(x, i-j) for i, j in product(A, B0))
            right = Counter(label(y, i-j) for i, j in product(C, D0))
            E = sum(left[key]*right[key] for key in left)
            same = m == h and angle_pairs(A) == angle_pairs(C)
            omega = 1 if good or same else 2
            S, T = (F(9, 2), F(9, 2) if same else F(7, 2))
            z = max(F(0), 1-1/(2*S)-1/(2*T))
            upper = p*q*(4+2*m/S+2*h/T)+4*omega*m*h*S*T*z**3/6
            assert E <= upper
            counts[omega] += 1
    print("12-grid tag pairs with a positive gap:", unique)
    print("exact grid comparisons, omega=1,2:", counts[1], counts[2])


def check_midpoints():
    count = 0
    for a, b in product(range(1, 31), repeat=2):
        S, T = F(a, 3), F(b, 4)
        exact = sum(max(0, 1-i/S-j/T) for i in range(1, 11) for j in range(1, 9))
        z = max(0, 1-1/(2*S)-1/(2*T))
        assert exact <= S*T*z**3/6
        count += 1
    print("midpoint tent checks:", count)


check_all_k()
check_inventory()
check_cosines()
check_midpoints()
