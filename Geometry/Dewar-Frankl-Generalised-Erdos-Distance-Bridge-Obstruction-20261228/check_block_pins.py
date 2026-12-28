"""Exact finite checks for block-pins.md. Python 3.10+, no dependencies."""
from collections import Counter
from fractions import Fraction
from itertools import product
from math import gcd
from random import Random


def add(a, b):
    return a[0] + b[0], a[1] + b[1]


def sub(a, b):
    return a[0] - b[0], a[1] - b[1]


def dot(a, b):
    return a[0] * b[0] + a[1] * b[1]


def sq(a, b):
    return dot(sub(a, b), sub(a, b))


def direction(v):
    a, b = v
    c = gcd(a, b)
    assert c
    if a < 0 or (a == 0 and b < 0):
        c = -c
    return a // c, b // c


def perp(v):
    return direction((-v[1], v[0]))


def diff(A, B):
    return {sub(a, b) for a in A for b in B}


def plus(A, B):
    return {add(a, b) for a in A for b in B}


def project(A, v):
    return {dot(x, v) for x in A}


def sd(A, v):
    # A is already a difference set.
    return sum(dot(x, perp(v)) == 0 for x in A)


def one_triple(X, Y, Z):
    U = Y | Z
    XX, YY, ZZ, UU = (diff(A, A) for A in (X, Y, Z, U))
    XY, YZ = diff(X, Y), diff(Y, Z)
    N1 = len(plus(YY, YY)) * len(plus(ZZ, ZZ))
    N2 = len(plus(XX, XX)) * len(plus(plus(UU, UU), UU))
    all_dirs, repeat = Counter(), Counter()
    singleton = 0
    for y in Y:
        for z in Z:
            if y == z:
                continue
            pins = [x for x in X if sq(x, y) == sq(x, z)]
            if not pins:
                continue
            d = direction(sub(y, z))
            for x in pins:
                assert 2 * dot(x, d) == dot(add(y, z), d)
            assert dot(y, perp(d)) == dot(z, perp(d))
            all_dirs[d] += len(pins)
            if len(pins) >= 2:
                repeat[d] += len(pins)
            else:
                singleton += 1
    assert singleton <= len(Y) * len(Z)
    assert sum(all_dirs.values()) == singleton + sum(repeat.values())
    # Test the directional bounds even on the one-pin contributions.
    for d, count in all_dirs.items():
        e = perp(d)
        sY, sZ, tX = sd(YY, d), sd(ZZ, d), sd(XX, e)
        sU, tU = sd(UU, d), sd(UU, e)
        assert count <= len(X) * len(Y)
        assert not repeat[d] or tX >= 2
        assert sU >= 2
        first = len(project(Y, e) & project(Z, e))
        p1 = len(project(YZ, e))
        assert count <= first * sY * sZ * tX
        assert first * p1 <= len(project(YY, e)) * len(project(ZZ, e))
        assert first * p1 * sY * sZ <= N1
        assert count * p1 <= N1 * tX
        C = {2 * a for a in project(X, d)}
        D = project(plus(U, U), d)
        common = len(C & D)
        p2 = len(project(XY, d))
        assert count <= common * tX * sU * tU
        assert common * p2 <= len(project(XX, d)) * len(project(plus(UU, UU), d))
        assert common * p2 * tX * tU <= N2
        assert count * p2 <= N2 * sU
    return singleton, sum(repeat.values()), len(all_dirs)


def projection_test(W):
    # Every support-changing direction of a projection occurs here.
    dirs = {perp(v) for v in diff(W, W) if v != (0, 0)}
    M = len(W)
    ps = sorted(len(project(W, d)) for d in dirs)
    for j, h in enumerate(ps, 1):
        if j >= 12 and 4 * h <= M:
            # e^3 <= 72 M^2 (jh)^2 and e >= jM/2.
            assert j * M <= 576 * h * h
    return len(ps), sum(4 * p <= M for p in ps)


def packing_test(P, parts):
    # Run the neighbor argument at *all* observed thresholds that
    # include the diagonal, independently of the formal large exponent.
    sizes = [[len(diff(A, B)) for B in parts] for A in parts]
    self_max = max(sizes[i][i] for i in range(len(parts)))
    merged = counted = 0
    for threshold in sorted({v for row in sizes for v in row if v >= self_max}):
        sets = [set().union(*(B for v, B in zip(row, parts) if v <= threshold))
                for row in sizes]
        for X, B in zip(parts, sets):
            d = sum(v <= threshold for v in sizes[parts.index(X)])
            assert len(diff(B, B)) * len(X) <= d * d * threshold**2
        if 2 * max(map(len, sets)) >= len(P):
            merged += 1
            continue
        counted += 1
        arm = Counter((x, sq(x, y)) for X, B in zip(parts, sets)
                      for x in X for y in P - B)
        assert 2 * sum(arm.values()) >= len(P)**2
        assert sum(arm.values())**2 <= len(arm) * sum(v*v for v in arm.values())
    return merged, counted


def audit(name, parts):
    P = set().union(*parts)
    assert len(P) == sum(map(len, parts))
    totals = Counter()
    for X, Y, Z in product(parts, repeat=3):
        a, b, c = one_triple(X, Y, Z)
        totals.update(singletons=a, repeated=b, directions=c)
    radii = Counter((x, sq(x, y)) for x in P for y in P if x != y)
    assert totals["singletons"] + totals["repeated"] == sum(
        a * (a - 1) for a in radii.values())
    u, v = packing_test(P, parts)
    print(name, len(P), len(parts), len(radii), totals["singletons"],
          totals["repeated"], totals["directions"], u, v)
    return totals["repeated"], v


def margins():
    assert 12 + Fraction(9, 2) + 1 - 50/2 <= -6
    assert 53 * 50 <= 2700
    assert 2 * 2700 + 1 + 2 <= 5500
    for e in (Fraction(1, 10**6), Fraction(1, 3), Fraction(2)):
        b = Fraction(5, 6) - min(e/2, Fraction(1, 6))
        r = (b + Fraction(5, 6))/2
        assert 0 < b < r < Fraction(5, 6)
        assert Fraction(3, 2) + b > Fraction(7, 3) - e


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run with assertions enabled")
    rng = Random(92493)
    grid = list(product(range(6), range(5)))
    rng.shuffle(grid)
    print("model n pieces S one-pin-triples repeated-pin-triples active-directions"
          " merge-thresholds count-thresholds")
    examples = [
        ("grid", [set(grid[i::5]) for i in range(5)]),
        ("parallel", [{(x, y) for x in range(8)} for y in (0, 1, 2, 4)]),
        ("collinear", [{(x, 2*x) for x in range(i, 35, 5)} for i in range(5)]),
        ("spokes", [{(j, (j+1)*i) for i in range(-3, 4)} for j in range(5)]),
        ("oblique", [{(30*j+i, (j*j+1)*i+11*j) for i in range(7)}
                     for j in range(6)]),
        ("tiny", [{(0, 0)}, {(2, 0)}, {(1, 2), (1, 3)}, {(2, 5)}]),
    ]
    counts = [audit(*example) for example in examples]
    assert sum(v for v, _ in counts) and sum(v for _, v in counts)
    p, q = projection_test(set(product(range(24), repeat=2)))
    assert q > 12
    print("24 by 24 grid: directions with a projected collision", p,
          "directions with <= 144 projections", q)
    margins()
    print("All finite identities, bounds and parameter checks passed.")
