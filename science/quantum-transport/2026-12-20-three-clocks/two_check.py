"""Exact mixed-coefficient checks for the four-state slowdown example."""

from fractions import Fraction as F
from itertools import permutations, product


def determinant(rows):
    terms = []
    for perm in permutations(range(4)):
        term = F(1)
        for i, j in enumerate(perm):
            term *= rows[i][j]
            for k in perm[:i]:
                if k > j:
                    term *= -1
        terms.append(term)
    return sum(terms)


def pencil(t, i, j, alpha, beta):
    a, b = F(-5, 4), F(-3, 4)
    rows = [[5, -3, a, b], [-3, 5, b, a],
            [b, a, 5, -3], [a, b, -3, 5]]
    for k in range(4):
        rows[k][k] -= t
    rows[i][i] -= t * alpha
    rows[j][j] -= t * beta
    return determinant(rows)


if not __debug__:
    raise RuntimeError("Use Python with assertions enabled")

# Degree one in each multiplier, degree four in t.
for i, j, alpha, beta in product((0, 1), (2, 3), (0, 1), (0, 1)):
    assert pencil(2, i, j, alpha, beta) == (
        -145 + 24 * (alpha + beta) + F(129, 4) * alpha * beta
    )
    assert pencil(4, i, j, alpha, beta) == (
        65 * (alpha + beta) + alpha * beta
    )
for t in range(5):
    assert pencil(t, 0, 2, 0, 0) == (
        -t * (4 - t) * ((8 - t) ** 2 + F(1, 4))
    )
assert -145 + F(129, 4) * 16 > 0
print("Unscaled spectrum and all two-clock test coefficients verified.")
