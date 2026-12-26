"""Rational enclosure of the complete layout-to-history affinity exponent.

No floating point. Each cell stores bounds for integral sqrt(s)*p(s) and
s*sqrt(s)*p(s), with p(s) the mark probability at true sensor width s.
Bracket 1/(s+t) by its tangent at the midpoint and its endpoint secant.
"""

from fractions import Fraction as F
from math import isqrt
from functools import lru_cache

S = 1 << 64
D = 1 << 24
LIMIT = 48
MESH = 16


def ceil(x):
    return -((-x) // 1)


def W(s, i, j, theta):
    # W(s)=s times the joint mark probability. Phase integral of the
    # intersection length of [0,s] and [i-theta-l,i+1-theta-l].
    f = i + j - 2 * theta - s
    l, r = max(0, f), min(1, f + 1)
    if r <= l:
        return F(0)

    def P(a):
        return F(max(0, a) ** 2 - max(0, a - 1) ** 2) / 2

    def Q(x):
        return P(x + theta - i + s) - P(x + theta - i)

    return Q(r) - Q(l)


def quadratic(x, y, i, j, t):
    h = (y - x) / 2
    l, m, r = [W(s, i, j, t) for s in (x, x + h, y)]
    c = (l - 2 * m + r) / (2 * h * h)
    b = (r - l) / (2 * h) - c * (x + y)
    a = l - b * x - c * x * x
    for s in (x + h / 2, y - h / 2):
        assert W(s, i, j, t) == a + b * s + c * s * s
    return a, b, c


@lru_cache(None)
def log_bounds(x, y):
    z = (y - x) / (y + x)
    assert 0 <= z <= F(1, 3)
    n = 25
    lo = 2 * sum(z ** (2 * k + 1) / (2 * k + 1) for k in range(n))
    return lo, lo + 2 * z ** (2 * n + 1) / ((2 * n + 1) * (1 - z * z))


def mass(a, b, c, x, y):
    base = b * (y - x) + c * (y * y - x * x) / 2
    if a == 0:
        return base, base
    lo, hi = log_bounds(x, y)
    return base + min(a * lo, a * hi), base + max(a * lo, a * hi)


def weighted(a, b, c, x, k):
    # Primitive at x, weighted by sqrt(s) s^k. Return lower/upper
    # integers in units of 1/S by bracketing the square root directly.
    v = 2 * S * x**k * (a / (2 * k + 1) + b * x / (2 * k + 3) + c * x * x / (2 * k + 5))
    n = isqrt((v * v * x) // 1)
    return (n, n + 1) if v >= 0 else (-n - 1, -n)


def cells(i, j, t):
    # All changes to the quadratic occur on the quarter grid here.
    lo = max(F(0), i + j - 2 * t - 1)
    hi = i + j - 2 * t + 1
    intervals = []
    ml = mh = F(0)
    for n in range(int(4 * lo), int(4 * hi)):
        x, y = F(n, 4), F(n + 1, 4)
        a, b, c = quadratic(x, y, i, j, t)
        if a == b == c == 0:
            continue
        l, h = mass(a, b, c, x, y)
        ml += l
        mh += h
        points = [x + (y - x) * F(k, MESH) for k in range(MESH + 1)]
        if x == 0:
            points = sorted(
                set(
                    points
                    + [F(1, 2**k) for k in range(1, 25) if F(1, 2**k) < points[1]]
                )
            )
        prev = None
        for z in points:
            now = [weighted(a, b, c, z, k) for k in (0, 1)]
            if prev is not None:
                w = []
                for (g, h), (u, v) in zip(now, prev):
                    w.extend((max(0, g - v), h - u))
                intervals.append((int(D * last), int(D * z), *w))
            prev = now
            last = z
    return intervals, ml, mh


def score(i, j, t):
    intervals, ml, mh = cells(i, j, t)
    # Accumulate bounds on the squared norm in units of 1/S^2.
    lo = hi = 0
    for n, (x, y, al, ah, bl, bh) in enumerate(intervals):
        for k in range(n + 1):
            u, v, cl, ch, dl, dh = intervals[k]
            A, B = x + u, y + v
            # W/s is at most one. Two widths in [0,1/D] cost <=D^-2.
            if A == 0:
                assert n == k == 0 and y == v == 1
                hi += (S // D) ** 2
                continue
            factor = 2 if n == k else 4
            lower = D * (A + B) * al * cl - D * D * (bh * ch + ah * dh)
            upper = D * (A + B) * ah * ch - D * D * (bl * cl + al * dl)
            lo += max(0, 4 * factor * lower // ((A + B) ** 2))
            hi += -((-factor * upper) // (A * B))
    assert 0 <= lo <= hi
    return max(0, (ml * S) // 1 - isqrt(hi) - 1), ceil(mh * S) - isqrt(lo)


def bound(theta):
    total_low = total_high = 0
    for n in range(LIMIT + 1):
        for i in range(min(n // 2, 2) + 1):
            j = n - i
            copies = n - 3 if i == 2 else 1 + (i != j)
            l, h = score(i, j, theta)
            assert 0 <= l <= h
            total_low += copies * l
            total_high += copies * h
    # Omitted marks have s >= LIMIT - 2theta. Rounding the outer
    # span has mean square error <=1/4 at each s.
    tail = F(1, 32) / (LIMIT - 2 * theta - 1)
    print(
        "theta",
        theta,
        "partial",
        total_low * 10**8 // S,
        ceil(F(total_high * 10**8, S)),
        "tail_bound",
        ceil(tail * 10**8),
    )
    bot = total_low * 10**8 // S
    top = ceil((F(total_high, S) + tail) * 10**8)
    print("full enclosure", bot, top, "units 1e-8")
    return bot, top


if __name__ == "__main__":
    print("sum cutoff", LIMIT, "mesh per quarter", MESH)
    a, b = bound(F(0))
    half_low, half_high = bound(F(1, 2))
    c, d = bound(F(3, 4))
    assert half_high < a
    print(
        "certified J(0,phase 0) minus J(0,phase 1/2) at least",
        a - half_high,
        "units 1e-8",
    )
    assert d < a
    print("certified J(0,phase 0) minus J(0,phase 3/4) at least", a - d, "units 1e-8")
