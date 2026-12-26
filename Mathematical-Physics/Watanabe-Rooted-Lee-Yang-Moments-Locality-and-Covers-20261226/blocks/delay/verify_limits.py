"""Outward rational bounds for angular ratios in Section 4.

These use the proved formulas, independently of the grouped spin sums.
All displayed decimals round outward. No floating point or trigonometric library.
"""

from fractions import Fraction as Q
from math import isqrt


def root_bounds(z):
    assert z > 0
    scale = 10**25
    a = isqrt((z.numerator * scale**2) // z.denominator)
    lo, hi = Q(a, scale), Q(a + 1, scale)
    assert lo**2 <= z < hi**2
    return lo, hi


def atan_sum(z, n):
    assert 0 < z < 1
    return sum((-1) ** j * z ** (2 * j + 1) / (2 * j + 1) for j in range(n))


def angle(xlo, xhi):
    a = root_bounds(xlo)[0]
    b = root_bounds(xhi)[1]
    return atan_sum(a, 10), atan_sum(b, 11)


def ratio(k, c, h, signed=False):
    m = 2 * k**3 + 1
    u, v = 2 * k, k * k
    assert 0 < c < 1 and 0 < h < 1
    assert 1 - c - Q(v, m - 1) > 0
    assert 1 + c - Q(v, m - 1) - Q(u * u * (m - 1), 4 * v * m) > 0
    x = 1 / (c + u + v)
    if signed:
        A, B, C = Q(v), Q(1 + u), c
    else:
        A, B, C = h * v, c + h + (1 + h) * u + v, 1 + h * c
    # Smaller positive root, using the rationalized formula.
    left, right = root_bounds(B * B - 4 * A * C)
    old_lo, old_hi = angle(x, x)
    new_lo, new_hi = angle(2 * C / (B + right), 2 * C / (B + left))
    low, high = new_lo / old_hi, new_hi / old_lo
    assert 1 < low < high
    if not signed:
        assert high**2 < 1 + h * c
    return low, high


def certified(bounds):
    lo, hi = bounds

    def decimal(n):
        return f"{n//10**6}.{n%10**6:06d}"

    return "[" + decimal(int(lo * 10**6)) + ", " + decimal(int(hi * 10**6) + 1) + "]"


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Enable assertions")
    print("k  spins  bond ratio (c=h=1-1/k)  signed insertion ratio (c=1/2)")
    for k in [10, 100, 1000, 10000]:
        c = Q(k - 1, k)
        # h has no effect on the signed sum.
        print(
            k,
            2 * k**3 + 3,
            certified(ratio(k, c, c)),
            certified(ratio(k, Q(1, 2), Q(1, 2), signed=True)),
        )
