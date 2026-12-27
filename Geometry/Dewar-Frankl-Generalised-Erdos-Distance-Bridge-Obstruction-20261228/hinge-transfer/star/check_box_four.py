"""Small exact checks for box-local.md and box-four.md. Run with Python 3.10+.

These exercises check particular counting identities and exponent margins.
They do not test the cited asymptotic imports.
"""
from collections import Counter, defaultdict
from decimal import Decimal, localcontext
from fractions import Fraction as F
from itertools import product
from math import isqrt


def margins():
    # Dyadic rectangle exponents, always listing the smaller set first.
    tiny = F(19, 20) - F(3, 20), F(19, 20) - F(15, 20)
    assert tiny == (F(4, 5), F(1, 5))
    assert min(tiny[0] - t for t in (F(3, 4), F(1, 4))) == F(1, 20)
    assert F(19, 20) - F(4, 5) == F(3, 20)
    assert F(1, 2) - F(1, 4) == F(1, 4)
    # beta^1/4 is in l^(4/3) over dyadic densities. The O(V) band
    # costs an additional V^1/4 by Holder on the row coefficients.
    exponent = F("0.21") * F(5, 4)
    gap = F("0.4") - exponent - F("0.04")
    spare = gap - F("2.02") * F("0.045")
    assert (exponent, gap, spare) == (F("0.2625"), F("0.0975"), F("0.0066"))
    # Check the parameter inequalities by coefficient domination in B_1, k.
    assert 2 < F("0.001") * 10**8 and 650 < F("0.001") * 10**8
    assert F("0.001") - F("0.6") / 5 < -F("0.04")
    assert F("0.001") - F("0.015") * 10**6 < -F("0.04")
    with localcontext() as ctx:
        ctx.prec = 40
        # log 2 > 0.69314 by the first 6 terms of 2 atanh(1/3).
        lb = sum(F(2, (2*j + 1) * 3**(2*j + 1)) for j in range(6))
        assert lb > F("0.69314")
        ratio = Decimal("0.495") * Decimal("0.69314")
        assert Decimal("0.33") - ratio < Decimal("-0.013")
        assert Decimal("1.67") - 2 * ratio < Decimal("0.985")
    print("L4 exponent", exponent, "gap", gap, "spare", spare)


def sub(a, b):
    return a[0] - b[0], a[1] - b[1]


def add(a, b):
    return a[0] + b[0], a[1] + b[1]


def norm(a):
    return a[0]**2 + a[1]**2


def residue(a, pi):
    # Divisibility by a split Gaussian prime pi with norm p.
    return (a[0] * pi[0] + a[1] * pi[1]) % norm(pi)


def prime(p):
    return p > 1 and all(p % j for j in range(2, isqrt(p) + 1))


def classes(points):
    # The largest squared norm is 98 < 13**2. Retain one side at each
    # split prime p>=13 and test the complete residue classes modulo pi.
    primes = [(a, b) for a in range(1, 10) for b in range(1, a)
              if 13 <= norm((a, b)) <= 98 and prime(norm((a, b)))]
    assert len({norm(g) for g in primes}) == len(primes)
    classes_used = Counter()
    direct = set()
    pins = Counter()
    block_pairs = set()
    for x, y in product(points, repeat=2):
        if x == y:
            continue
        v = sub(y, x)
        if any(residue(v, pi) == 0 for pi in primes):
            direct.add((x, y))
    for pi in primes:
        p = norm(pi)
        blocks = defaultdict(list)
        for x in points:
            blocks[residue(x, pi)].append(x)
        for block in blocks.values():
            if len(block) < 2:
                continue
            classes_used[len(block)] += 1
            for x in block:
                lengths = set()
                for y in block:
                    if x == y:
                        continue
                    v = sub(y, x)
                    assert norm(v) % p == 0 and norm(v) < 13**2
                    assert residue(v, (pi[0], -pi[1])) != 0
                    assert (x, y) not in block_pairs
                    block_pairs.add((x, y))
                    lengths.add(norm(v))
                pins.update((x, d) for d in lengths)
    assert max(pins.values()) == 1
    assert direct == block_pairs and len(pins) < len(direct)
    assert set(pins) == {(x, norm(sub(y, x))) for x, y in direct}
    print("complete classes by size", dict(sorted(classes_used.items())))
    print("ordered pairs", len(direct), "distinct pin-length pairs", len(pins))


def translate(points):
    # Rotation z -> (3+4i)z/5. Store the coset values scaled by 5.
    def five_rot(v):
        a, b = v
        return 3*a - 4*b, 4*a + 3*b

    def five(v):
        return 5*v[0], 5*v[1]

    U = {sub(x, y) for x in points for y in points}
    scaled = {five(v) for v in U}
    H = {v for v in U if five_rot(v) in scaled}
    two_H = {add(v, w) for v in H for w in H}
    assert (0, 0) in H
    cosets = Counter(sub(five(y), five_rot(x)) for x in points for y in points)
    assert max(cosets.values()) <= len(H)
    two_U = {add(v, w) for v in U for w in U}
    body = {add(x, y) for x in points for y in two_U}
    assert len(two_H)*len(cosets) <= len(body)**2
    checked = 0
    for a in ((1, 0), (0, 0), (-2, 7)):
        V = {add(a, h) for h in H} & U
        A = {add(a, h) for h in two_H}
        eligible = {v for v in V if residue(v, (3, 2)) != 0}
        represented = {(add(v, w), w) for v in eligible for w in H}
        permitted = {(x, w) for x in A for w in H if residue(sub(x, w), (3, 2)) != 0}
        assert len(eligible) * len(H) == len(represented)
        assert represented <= permitted
        checked += len(represented)
    print("translated representations", checked, "fiber size", len(H),
          "sumset size", len(two_H))


def paired_counts():
    # Independent enumeration on a small point set including a square.
    points = [(0, 0), (1, 0), (1, 1), (0, 1), (2, 0)]
    n = len(points)
    S = list(product(range(n), repeat=2))
    d = [[norm(sub(p, q)) for q in points] for p in points]
    K = [[int(d[x][y] == d[u][v] > 0) for y, v in S] for x, u in S]
    D = [sum(row) for row in K]
    KD = [sum(a*b for a, b in zip(row, D)) for row in K]
    star = sum(z**4 for z in D)
    double = sum(D[i]**2 * K[i][j] * D[j]**2
                 for i, j in product(range(len(S)), repeat=2))
    divided = sum(z**3 * w for z, w in zip(D, KD))
    for edges, count in [
        ([(0,1), (0,2), (0,3), (0,4)], star),
        ([(0,1), (0,2), (0,3), (1,4), (1,5)], double),
        ([(0,1), (0,2), (0,3), (0,4), (4,5)], divided),
    ]:
        freq = Counter()
        for assignment in product(range(n), repeat=len(edges)+1):
            record = tuple(d[assignment[i]][assignment[j]] for i, j in edges)
            if all(record):
                freq[record] += 1
        assert sum(t*t for t in freq.values()) == count
    print("relaxed labeled pair counts", star, double, divided)


if __name__ == "__main__":
    margins()
    square = list(product(range(8), repeat=2))
    classes(square)
    translate(square)
    paired_counts()
