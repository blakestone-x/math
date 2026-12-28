"""Exact finite checks for rotated-squares.md. Requires Python 3.10+."""

from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import combinations, product
from math import gcd, isqrt
from pathlib import Path
from runpy import run_path

if not __debug__:
    raise RuntimeError("Use assertions")

helpers = run_path(str(Path(__file__).with_name("check_translated_squares.py")))
add, sub, mul, bar, norm, scale, div, den, height, mod, rotations = (
    helpers[k] for k in "add sub mul bar norm scale div den height mod rotations".split()
)
O, I = (0, 0), (1, 0)


def gaussian_q(u):
    """Compute the squared norm of the reduced Gaussian denominator."""
    d = den(u)
    z = tuple(map(int, scale(u, d)))
    a, b = z, (d, 0)
    while b != O:
        quotient = tuple(map(round, div(a, b)))
        a, b = b, sub(a, mul(b, quotient))
        assert norm(b) < norm(a)
    assert d*d % norm(a) == 0
    q = d*d // norm(a)
    assert q == d*d // gcd(norm(z), d)
    return q


def denominator_counts():
    M = 17
    counts = Counter()
    for factor in (I, (F(1, 2), 0), (F(2, 3), 0), (F(1, 2), F(1, 2))):
        by_q = {mul(factor, z): gaussian_q(mul(factor, z)) for z in rotations(25)}
        shells = Counter()
        for u, q in by_q.items():
            d = den(u)
            a = tuple(map(int, scale(u, d)))
            assert norm(u) == norm(factor) <= 1
            inverse = div(I, u)
            assert gaussian_q(inverse) == norm(u)*q
            # Count residue classes in the image of the multiplication
            # matrix, and test spacing in its integral-input sublattice.
            image = set()
            for v in product(range(d), repeat=2):
                r = mod(mul(a, v), d)
                image.add(r)
                if r == O:
                    assert norm(v) % q == 0
            assert len(image) == q
            counts["multipliers"] += 1
            counts["q differs from d"] += q != d
            D = 1 << (q.bit_length()-1)
            shells[D] += 1
            for v in (O, (1, 5), (M-1, M-1)):
                n = sum(mod(mul(a, sub(w, v)), d) == O
                        for w in product(range(M), repeat=2))
                assert 1 <= n and n*q <= 2*q+16*M*M
                counts["cosets"] += 1
        for D, size in shells.items():
            assert size <= 13*D
            counts["shells"] += 1
        for u, v in combinations(by_q, 2):
            assert norm(sub(u, v))*by_q[u]*by_q[v] >= 1
            counts["separations"] += 1
    assert counts["q differs from d"] > 0
    print("Gaussian fractions", dict(counts))


# Elements of Q(i,sqrt(3)) are A + B sqrt(3), A and B Gaussian rationals.
def embed(z):
    return z, O


def plus(x, y):
    return add(x[0], y[0]), add(x[1], y[1])


def minus(x, y):
    return sub(x[0], y[0]), sub(x[1], y[1])


def times(x, y):
    a, b = x
    c, d = y
    return add(mul(a, c), scale(mul(b, d), 3)), add(mul(a, d), mul(b, c))


def adj(x):
    return bar(x[0]), bar(x[1])


def quotient(x, y):
    # Conjugate just sqrt(3) to reduce to Gaussian division.
    other = y[0], scale(y[1], -1)
    d, zero = times(y, other)
    assert zero == O
    a, b = times(x, other)
    return div(a, d), div(b, d)


def squared(x):
    return times(x, adj(x))


R = ((F(1, 2), 0), (0, F(1, 2)))
assert squared(R) == embed(I)


def affine_alternative():
    M = 8
    grid = set(product(range(M), repeat=2))
    coeff = {(F(a, d), F(b, d)) for d in range(1, 8)
             for a, b in product(range(-8, 9), repeat=2)}
    winners = set()
    for c in coeff:
        A, B = times(embed(c), R)
        if (A[0], B[0]) == (F(1, 2), 0):
            winners.add(c)
    assert winners == {I}
    physical = set()
    counts = []
    for factor in (F(1), F(1, 2), F(2)):
        t = times(embed((factor, 0)), adj(R))
        u = (-factor, 0)
        tr = minus(t, times(embed(u), R))
        assert tr == embed((factor, 0))
        c = div(scale(u, -1), tr[0])
        assert c == I
        U = quotient(times(embed(u), R), t)
        assert U == adj(R)
        physical.add(U)
        pins, pairs = set(), 0
        # Fixed shifts A_j=A_k=0. The physical pin is s, as b_h=1.
        # b_j=1/R, b_k=1/t, so L_j=1, L_k=1/factor^2.
        for s, v in product(grid, repeat=2):
            if s == O:
                continue
            w = scale(sub(s, v), factor)
            if w not in grid:
                continue
            D = minus(embed(v), times(R, embed(s)))
            E = minus(embed(w), times(t, embed(s)))
            assert D[1] != O
            assert E == times(embed(u), D)
            assert squared(E) == times(embed((factor**2, 0)), squared(D))
            assert times(tr, embed(s)) == embed(sub(w, mul(u, v)))
            assert quotient(E, t) == times(U, quotient(D, R))
            pins.add(s)
            pairs += 1
        assert 1 < len(pins) < pairs
        counts.append((len(pins), pairs))
    assert len(physical) == 1
    print("Affine alternative", len(coeff), "coefficients,", len(winners),
          "winner, (pins, pairs) by scale", counts)


def isolated_pins():
    M = 13
    grid = set(product(range(M), repeat=2))
    a, b = (2, 4), (8, 4)
    counts = []
    for ratio in ((F(3, 5), F(4, 5)), (F(1, 2), F(1, 2))):
        t = times(R, embed(ratio))
        A = times(R, embed(a))
        B = times(t, embed(b))
        upins, pinus = defaultdict(set), defaultdict(set)
        pairs = 0
        for s in grid:
            f = minus(A, times(R, embed(s)))
            g = minus(B, times(t, embed(s)))
            assert (f[1] == O) == (s == a)
            assert (g[1] == O) == (s == b)
            if s in (a, b):
                continue
            # The sqrt(3) coefficient determines u before v,w are known.
            u = div(g[1], f[1])
            assert (norm(u) == norm(ratio)) == (s[0] == 5)
            if norm(u) != norm(ratio):
                continue
            tr = minus(t, times(embed(u), R))
            assert tr[1] != O
            successes = 0
            for v in grid:
                D = plus(f, embed(v))
                E = times(embed(u), D)
                w, zero = minus(E, g)
                assert zero == O and w == mul(u, v)
                if w not in grid:
                    continue
                assert times(tr, embed(s)) == plus(
                    minus(B, times(embed(u), A)), embed(sub(w, mul(u, v))))
                assert squared(E) == times(embed((norm(ratio), 0)), squared(D))
                assert div(E[1], D[1]) == u
                assert norm(v) % gaussian_q(u) == 0
                upins[u].add(s)
                pinus[s].add(u)
                successes += 1
            assert successes*gaussian_q(u) <= 2*gaussian_q(u)+16*M*M
            pairs += successes
        assert all(len(t) == 1 for t in (*upins.values(), *pinus.values()))
        assert len(upins) == len(pinus) == M
        counts.append((len(upins), pairs))
    print("Isolated pins (multipliers, pairs) by scale", counts)


def rational_recovery():
    N = 10**20
    high = (F(N*N-1, N*N+1), F(2*N, N*N+1))
    count = 0
    for z, factor, U in product([*rotations(25), high], (F(1), F(2, 3)),
                                [u for u in rotations(5) if u != I]):
        r = scale(z, factor)
        c = div(scale(U, -1), mul(r, sub(I, U)))
        assert mul(c, r)[0] == F(1, 2)
        value = norm(c)*norm(r)-F(1, 4)
        root = F(isqrt(value.numerator), isqrt(value.denominator))
        assert root**2 == value
        assert r in {div((F(1, 2), h), c) for h in (root, -root)}
        if z == high:
            assert height(c) > N
        count += 1
    print("Rational ratio recoveries", count)


def weighted_bases():
    # Directions on the radical satisfy L_j |d|^2 = L_k |d'|^2.
    # The other direction in these bases is (0,e_1,0,e_2).
    d, e = (1, 1), I
    assert norm(d) == 2*norm(e)
    count = 0
    for t, h, sign in product(range(-7, 8), (1, 2, 3), (-1, 1)):
        v = (t, h)
        w = (t, sign*h)
        y, z = mul(v, d), mul(w, e)
        assert norm(y) == 2*norm(z)
        assert div(z, e) == (div(y, d) if sign == 1 else bar(div(y, d)))
        count += 1
    # A parabolic family, exponents e_1=1, e_2=2 for the second direction.
    # At any match X'=X+1 and Y'=2Y, hence 2X=-1-3Y^2.
    for t in range(-11, 12, 2):
        X = (-1-3*t*t)//2
        y = mul(d, (X, t))
        z = mul(e, (X+1, 2*t))
        assert norm(y) == 2*norm(z)
        for s, r in product(range(-3, 4), repeat=2):
            left = add(y, mul(d, (s, r)))
            right = add(z, mul(e, (s, 2*r)))
            assert norm(left)-2*norm(right) == 2*(-2*s-6*t*r-3*r*r)
            count += 1
    print("Weighted basis identities", count)


def prime_records():
    # At a pair of conjugate primes the local data are scale order e,
    # and the two fixed negative parts A,B for a given piece.
    pieces = defaultdict(list)
    for e, a, b in product(range(-2, 3), repeat=3):
        if a*b < 0 or (e and max(a, b) > 0):
            continue
        pieces[e, min(a, 0), min(b, 0)].append((e+a+b, a, b))
    counts = Counter()
    for left, right in product(pieces.values(), repeat=2):
        differences = set()
        for (n, a, b), (m, c, d) in product(left, right):
            if n != m:
                continue
            if n and (a, b) != (c, d):
                counts["separated"] += 1
                continue
            differences.add((c-a, d-b))
            counts["kept"] += 1
            if (a, b) != (c, d):
                assert not n
                counts["nonzero ratio order"] += 1
        assert len(differences) <= 1
    assert counts["nonzero ratio order"] and counts["separated"]
    print("Large-prime comparisons", dict(counts))


if __name__ == "__main__":
    denominator_counts()
    affine_alternative()
    isolated_pins()
    rational_recovery()
    weighted_bases()
    prime_records()
    print("All checks passed.")
