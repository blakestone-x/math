"""Finite diagnostics for row-denominators.md. Python 3.10+, no packages."""

from collections import Counter
from fractions import Fraction
from itertools import combinations, product
from math import prod


def order(x, p):
    assert x
    a, b = x.as_integer_ratio()
    n = 0
    while a % p == 0:
        a //= p
        n += 1
    while b % p == 0:
        b //= p
        n -= 1
    return n


def digit(x, p):
    # Clear the possible pole, reduce modulo p^(depth+1), read its top digit.
    depth = max(0, -order(x, p)) if x else 0
    a, b = (x * p**depth).as_integer_ratio()
    modulus = p ** (depth + 1)
    return a * pow(b, -1, modulus) % modulus // p**depth


def passes(z, p):
    side = int(z[0].denominator % p == 0 and z[1].denominator % p != 0)
    return digit(z[side], p) != 0


def plus(x, z):
    return x[0] + z[0], x[1] + z[1]


def integrality(x, p):
    return all(t.denominator % p != 0 for t in x)


def fractional_tests():
    counts = Counter()
    for p in (5, 13, 17):
        for i, j in product(range(-3, 3), repeat=2):
            z = Fraction(p)**i * 2, Fraction(p)**j * 3
            banned = [h for h in range(p) if not passes(plus(z, (h, h)), p)]
            assert len(banned) == 1
            counts["digit_tests"] += 1
            for power, unit in product((-2, -1, 1, 2), (1, 2, 3)):
                u = unit * Fraction(p)**power
                other = u * z[0], z[1] / u
                assert z[0] * z[1] == other[0] * other[1]
                active = passes(z, p) and passes(other, p)
                h = abs(order(other[0], p) - i)
                assert h == abs(power)
                if active:
                    assert i + j < 0
                    counts["tested_changes"] += 1
                cost = sum(max(0, order(t, p)) for t in z + other)
                for x in ((0, 0), (-z[0], -z[1]), (-other[0], -other[1]),
                          (Fraction(1, p), Fraction(1, p**2))):
                    points = x, plus(x, z), plus(x, other)
                    marks = sum(not integrality(q, p) for q in points)
                    if marks < 2:
                        assert not active and h <= cost
                        counts["single_mark"] += 1
                    if active:
                        assert marks >= 2
                        counts["copied_changes"] += 1
    return dict(sorted(counts.items()))


def walk_forms(p, u, omit):
    # Columns are the independent variations of eight output indices.
    # Set both endpoint variations equal to zero.
    forms = [[] for _ in range(9)]
    for col in range(9):
        if col == omit:
            continue
        b = [0] * 9
        b[col] = 1
        b[omit] = -(-1)**(col + omit)
        assert sum((-1)**k * t for k, t in enumerate(b)) == 0
        current = 0
        for k in range(9):
            if k % 2 == 0:
                following = (b[k] - (1 - u) * current) * pow(u, -1, p) % p
                forms[k].append((following - current) % p)
            else:
                following = (b[k] - u * current) * pow(1 - u, -1, p) % p
                forms[k].append((current - following) % p)
            current = following
        assert current == 0
    return forms


def mixed_projection_tests():
    count = 0
    for p in (5, 13, 17):
        for u, omit in product(range(2, p), range(9)):
            forms = [walk_forms(p, v, omit) for v in (u, pow(u, -1, p))]
            for i, j in combinations(range(9), 2):
                for a, b in product(range(2), repeat=2):
                    f, g = forms[a][i], forms[b][j]
                    assert any((f[r] * g[s] - f[s] * g[r]) % p
                               for r, s in combinations(range(8), 2))
                    count += 1
    return count


def copy_tests():
    # Six independent edge variables. A nonempty variable puts a prime in
    # both incident lists. Use square masses to compare the bounds exactly.
    edges = list(combinations(range(4), 2))
    choices = (0, 5, 13)
    families = (set(), {5}, {13}, {5, 13})
    weights = ((1, 2, 3, 4), (3, 3, 2, 2), (5, 1, 2, 2), (2, 3, 3, 2))
    # Use counts on a product row space to make actual masses squares:
    # each of two independent draws must contain every required prime.
    def root_mass(i, record):
        wanted = [p for p in record if p]
        if len(wanted) != len(set(wanted)):
            return Fraction(0)
        return Fraction(sum(w for w, group in zip(weights[i], families)
                            if set(wanted) <= group), sum(weights[i]))

    total = 0
    for assignment in product(choices, repeat=len(edges)):
        records = [[x for x, edge in zip(assignment, edges) if i in edge]
                   for i in range(4)]
        roots = [root_mass(i, record) for i, record in enumerate(records)]
        a, b, c, d = sorted(roots)
        assert (a * b)**3 * d**2 <= prod(roots)**2
        total += prod(roots)
    bound_squared = prod(sum(root_mass(i, record)**2
                             for record in product(choices, repeat=3))
                         for i in range(4))
    assert 1 < total and total**2 <= bound_squared
    return len(choices)**len(edges), total**2, bound_squared


if __name__ == "__main__":
    assert __debug__
    print("Split local data:", fractional_tests())
    print("Independent walk row pairs with mixed projections:", mixed_projection_tests())
    size, lhs, rhs = copy_tests()
    print("Copied record assignments:", size)
    print("Squared sum and upper bound:", lhs, "<=", rhs)
