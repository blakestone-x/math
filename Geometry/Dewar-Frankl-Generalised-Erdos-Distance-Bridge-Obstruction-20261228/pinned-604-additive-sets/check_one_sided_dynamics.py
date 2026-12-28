"""Exact small checks for one-sided-dynamics.md. Python 3.10+, standard library."""

from collections import Counter
from fractions import Fraction
from itertools import product
from math import comb


def trim(p):
    p = list(p)
    while p and not p[-1]:
        p.pop()
    return tuple(p)


def add(p, q):
    return trim((p[i] if i < len(p) else 0) + (q[i] if i < len(q) else 0)
                for i in range(max(len(p), len(q))))


def scale(p, a):
    return trim(a * v for v in p)


def mul(p, q):
    if not p or not q:
        return ()
    out = [0] * (len(p) + len(q) - 1)
    for i, a in enumerate(p):
        for j, b in enumerate(q):
            out[i + j] += a * b
    return trim(out)


def power(p, n):
    out = (1,)
    for _ in range(n):
        out = mul(out, p)
    return out


def compose(p, q):
    out = ()
    for a in reversed(p):
        out = add(mul(out, q), (a,))
    return out


def difference(x, y):
    a, b = x
    c, d = y
    return add(mul(a, d), scale(mul(c, b), -1)), mul(b, d)


def at_infinity(frac):
    p, q = frac
    assert p and q
    return len(q) - len(p)


def at_one(p):
    # Re-expand in X-1 via the binomial formula.
    assert p
    for j in range(len(p)):
        if sum(a * comb(i, j) for i, a in enumerate(p) if i >= j):
            assert j < sum(bool(v) for v in p)
            return j
    raise AssertionError("zero polynomial")


def characters():
    min_probability = 1
    for r in range(2, 8):
        for a in range(1, 1 << r):
            fixed = sum((a & h).bit_count() % 2 == 0 for h in range(1, 1 << r))
            assert fixed == (1 << (r - 1)) - 1
            min_probability = min(min_probability, Fraction(fixed, (1 << r) - 1))
    assert min_probability == Fraction(1, 3)
    print("Nonzero sign characters, ranks 2 to 7, minimum fixed fraction", min_probability)
    for m in (8, 12, 16, 27, 32, 64):
        # Support differences (2,1),(1,2), determinant three.
        phases = {((2*a+b) % m, (a+2*b) % m) for a, b in product(range(m), repeat=2)}
        assert 9*len(phases) >= m*m
        if m > 9:
            assert len(phases) > m
        rank_one = {((a+b) % m, 3*(a+b) % m) for a, b in product(range(m), repeat=2)}
        assert len(rank_one) == m
    print("Root-of-unity translates, rank one and determinant-three rank two checked")


def valuation_example():
    # Formally take |t-1|=1 and t transcendental. Then conjugation
    # sends t to t/(t-1), a unit with residue one at infinity.
    x = (0, 1)
    functions = [
        ((2, 1, 1), (-1, 1), -1),
        ((1,), (-1, 1), 1),
        ((1, -2, 1), (1, 0, 1), 1),
    ]
    for numerator, denominator, slope in functions:
        e = max(len(numerator), len(denominator)) - 1
        data = {}
        for a in range(1, 11):
            for sign in (1, -1):
                u = scale(power(x, a), sign)
                p, q = compose(numerator, u), compose(denominator, u)
                data[a, sign] = p, q
        orders = Counter()
        for (a, s), (b, r) in product(data, repeat=2):
            if slope * (a - b) <= 0:
                continue
            frac = difference(data[b, r], data[a, s])
            p, q = frac
            assert at_infinity(frac) == slope * b
            assert sum(bool(v) for v in p) <= 2 * (e + 1)**2
            vbar = at_one(p) - at_one(q)
            assert -2*e <= vbar <= 2*(e+1)**2
            # Independent substitution t -> t/(t-1), clearing
            # with the same exponent even for unequal p,q degrees.
            def conjugate(poly):
                result = ()
                for j, value in enumerate(poly):
                    if value:
                        term = mul(power(x, j), power((-1, 1), max(len(p), len(q)) - j))
                        result = add(result, scale(term, value))
                return result

            assert vbar == at_infinity((conjugate(p), conjugate(q)))
            orders[vbar] += 1
        print(f"Degree {e}, first-factor slope {slope}, conjugate orders {dict(sorted(orders.items()))}")


def chebyshev():
    def value(n, t):
        u, v = 2, t
        for _ in range(n):
            u, v = v, t*v - u
        return u

    count = 0
    for m, sign, direction, u in product(range(2, 8), (-1, 1), (-1, 1),
                                         (Fraction(2, 3), Fraction(-4, 7))):
        image = sign * u**(m * direction)
        assert image + 1/image == sign * value(m, u + 1/u)
        assert (sign * image**(m * direction))**2 == (u**2)**(m*m)
        count += 1
    print(count, "signed Chebyshev lift identities")


def composition():
    # f fixes 0 with multiplier -1. Iterating twice gives a
    # tangent-to-identity map with higher multiplicity. Track jets
    # through degree 8. Truncation is exact at this order since all
    # inner series have zero constant coefficient.
    ident = (0, 1)
    for f in [(0, 1, 1), (0, -1, 1), (0, 1, 0, 0, 2), (0, -1, 0, 0, 1)]:
        def step(g):
            return compose(f, g)[:9]

        base = f if f[1] == 1 else step(f)
        h = min(i for i, a in enumerate(base) if i > 1 and a)
        g = ident
        orders = set()
        for j in range(1, 13):
            g = step(g)
            diff = add(g, scale(ident, -1))
            order = min(i for i, a in enumerate(diff) if a)
            orders.add(order)
            if order > 1:
                assert order == h
                assert diff[h] == j * base[h] // (1 if f[1] == 1 else 2)
        assert len(orders - {1}) == 1
        print(f"12 iterates of {f}, multiplicities {sorted(orders)}")


def preperiodic():
    # The pair (a,b) denotes a+bi. Iterate z^2+i on a forward-closed set.
    points = {(0, 0), (0, 1), (0, -1), (-1, 1), (1, -1)}
    assert {(a*a-b*b, 2*a*b+1) for a, b in points} <= points

    def d(x, y):
        return sum((a-b)**2 for a, b in zip(x, y))

    largest = 0
    for x, u, z in product(points, repeat=3):
        if x != u:
            hits = sum(d(x, y) == d(x, z) and d(u, y) == d(u, z) for y in points)
            largest = max(largest, hits)
    assert largest <= 2
    records = Counter((x, d(x, y)) for x, y in product(points, repeat=2) if x != y)
    ties = sum(h*h for h in records.values())
    assert len(records)*ties >= (len(points)*(len(points)-1))**2
    print(f"Preperiodic example, {len(points)} points, {ties} positive ties including diagonal, "
          f"largest two-center intersection {largest}")


def hyperbolas():
    # Translate (Z,Z') to (0,0). Use two independent coordinates
    # over finite fields in place of conjugate coordinates.
    for p in (5, 7, 11, 13):
        curves = {}
        for a, b in product(range(1, p), repeat=2):
            curves[a,b] = {(u, v) for u, v in product(range(p), repeat=2)
                           if ((u-a)*(v-b)-a*b) % p == 0}
            assert len(curves[a,b]) == p - 1
        largest = max(len(curves[s] & curves[t])
                      for s, t in product(curves, repeat=2) if s != t)
        assert largest <= 2
        print(f"Split-coordinate hyperbolas modulo {p}, maximum intersection {largest}")


if __name__ == "__main__":
    characters()
    valuation_example()
    chebyshev()
    composition()
    preperiodic()
    hyperbolas()
