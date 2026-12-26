"""Rational checks of the sharp uniform-field family, using symmetry counts."""

from fractions import Fraction as F
from math import comb
from itertools import product


def family(k, c, h):
    m, u, v = 2 * k**3 + 1, 2 * k, k**2
    assert 0 < c < 1 and 0 < h < 1 and u * u > 4 * c * v
    ordinary = [1, -(c + u + v)]
    after = [1 + h * c, -(c + h + (1 + h) * u + v), h * v]
    by_minus = [[F(0)] * (m + 3) for _ in range(2)]
    for a, b in product([-1, 1], repeat=2):
        for j in range(m + 1):
            s = m - 2 * j
            w = (
                1
                + c * a * b
                + F(u * (a + b) * s, 2 * m)
                + F(v * (s * s - m), m * (m - 1))
            )
            assert w > 0
            d = j + (a < 0) + (b < 0)
            n = w * comb(m, j)
            by_minus[0][d] += n
            by_minus[1][d] += n * (1 + h * a * b)
    assert v > (1 - c) * (c + u + v)
    for weights, expected in zip(by_minus, [ordinary, after]):
        # Normalized t-polynomial via Krawtchouk recurrence, x=tan^2 t.
        N = m + 2
        last, curr = [0] * (N + 1), [1] * (N + 1)
        for i in range(N + 1):
            coeff = sum(w * p for w, p in zip(weights, curr)) / 2**N
            target = (
                expected[i // 2] * (-1) ** (i // 2)
                if i % 2 == 0 and i // 2 < len(expected)
                else 0
            )
            assert coeff == target
            last, curr = curr, [
                ((N - 2 * j) * q - (N - i + 1) * p) // (i + 1)
                for j, (p, q) in enumerate(zip(last, curr))
            ]
    print("exact polynomial comparison", m + 2, "spins, c =", c, "h =", h)


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Enable assertions")
    for k in (3, 4, 5):
        family(k, F(k - 1, k), F(k - 1, k))
    family(5, F(1, 2), F(3, 4))


def forest(p, k, edges):
    """Cross-check Section 5 by grouped spin sums at rational arguments."""
    from math import isqrt, prod

    C = (p - 1) // 2
    assert 2 * C + 1 == p and isqrt(C) ** 2 == C
    m, V, U = 4 * k * k + 1, k * k, 2 * k * isqrt(C)
    norm = pair_average = F(0)
    group = {}
    for a in product((-1, 1), repeat=p):
        A = sum(a)
        B = prod(1 + h * a[i] * a[j] for i, j, h in edges)
        group[A] = group.get(A, 0) + B
        norm += B
        pair_average += B * F(A * A - p, p * (p - 1))
    assert norm == 2**p
    pair_average /= norm
    n = p + m
    by_minus = [F(0)] * (n + 1)
    for A, B in group.items():
        for j in range(m + 1):
            S = m - 2 * j
            w = (
                1
                + C * F(A * A - p, p * (p - 1))
                + U * F(A * S, p * m)
                + V * F(S * S - m, m * (m - 1))
            )
            assert w > 0
            by_minus[(p - A) // 2 + j] += B * w * comb(m, j)
    assert sum(by_minus) / 2**n == 1 + C * pair_average

    # At tan t = 1 the contribution of all m hidden sites
    # reduces to integer powers of (1+i) and (1-i).
    def phase(power, offset=0):
        return (1, 1, 0, -1, -1, -1, 0, 1)[(power + 2 * offset) % 8] * 2 ** (
            abs(power) // 2
        )

    def part(plus, minus, offset=0):
        return 2 ** min(plus, minus) * phase(plus - minus, offset)

    direct = sum(weight * part(n - j, j) for j, weight in enumerate(by_minus)) / 2**n
    expected = (
        sum(
            B
            * (
                (1 + C * F(A * A - p, p * (p - 1)) - V)
                * part((p + A) // 2, (p - A) // 2)
                + U * F(A, p) * part((p + A) // 2, (p - A) // 2, 1)
            )
            for A, B in group.items()
        )
        / 2**p
    )
    assert direct == expected
    print("exact forest check", n, "spins, p =", p, "pair average", pair_average)


if __name__ == "__main__":
    forest(3, 4, [(0, i, F(2, 3)) for i in range(1, 3)])
    forest(9, 3, [(0, i, F(1, 2)) for i in range(1, 9)])
    forest(9, 3, [(i - 1, i, F(1, 2)) for i in range(1, 9)])
