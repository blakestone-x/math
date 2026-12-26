"""Evaluate first-transition formulas and choose round two (standard library).

The functions that evaluate limiting formulas are not finite-n guarantees.
The panels are all subsets of size at most k. Loads are noise variances.
"""
from bisect import bisect_right
from math import isfinite, log, sqrt


def grid(k):
    """Exact d_k, returned as a Fraction. k=None uses the dense-grid limit."""
    from fractions import Fraction
    from math import isqrt
    if k is None:
        return 3 - 2*sqrt(2)
    if not isinstance(k, int) or k < 2:
        raise ValueError("k must be an integer at least two")
    i = isqrt(2*k*k) - k
    return max(Fraction(j*(k-j), k*(k+j)) for j in (i, i+1))


def mean_allowance(b, c, k=None, relative=False):
    """Allowed horizontal gap before clipping to the spectral band.

    Relative applies to independent profiles, the adaptive rule, and
    the bounded signal-per-sensor class in Theorem 1.1.
    """
    if not (b > 0 and c >= 0):
        raise ValueError("require b positive and c nonnegative")
    d = grid(k)
    h = 1 if k is None else 1-1/k
    return 2*b*c/h if relative else c*b*b/d


def reciprocal(a, b, D):
    if not 0 < a < b or D < 0:
        raise ValueError("require 0 < a < b and D nonnegative")
    D = min(b-a, D)
    u = max(a, sqrt(a*b)-D)
    return (a+b-u)/(a*b) - 1/(u+D)


def diameter(knots, D):
    """G for a piecewise linear function by a finite dual slope scan.

    Uses the supplied numeric types. With Fraction inputs the result is exact.
    All breakpoints of the convex objective lie among zero and secant slopes.
    Takes cubic time and linear auxiliary space.
    """
    points = sorted(knots)
    if len(points) < 2 or D < 0:
        raise ValueError("require at least two knots and D nonnegative")
    if any(x == y for (x, _), (y, _) in zip(points, points[1:])):
        raise ValueError("duplicate abscissa")

    def cost(slope):
        vals = [f - slope*x for x, f in points]
        return max(vals)-min(vals) + D*abs(slope)

    ans = cost(0)
    for j, (x, f) in enumerate(points):
        for y, g in points[:j]:
            ans = min(ans, cost((f-g)/(x-y)))
    return ans


def second_profile(reports, b, k):
    """Adaptive round two. Input order is label order. Returns (M, loads).

    Reports are the zero-load singleton readings, in gain units. This
    implements Theorem 6.1 in floating point. It assumes relative accuracy.
    """
    n = len(reports)
    if not (b > 0 and 2 <= k < n) or any(
            not isfinite(s) or s < 0 for s in reports):
        raise ValueError("require b > 0, 2 <= k < n and nonnegative readings")
    q = k/n
    low, high = q**(-1/16), q**(-1/8)
    values = [n*b*s for s in reports]
    ordered = sorted(values)
    candidates = [low] + [v for v in ordered if low <= v <= high]
    M = min(candidates, key=lambda t: (t*(n-bisect_right(ordered, t)), t))
    scale = log(n/k)
    return M, [b*scale if x > M else b/scale for x in values]


if __name__ == "__main__":
    print("Band [1,4] with growing k, k/n tending to zero")
    print("Small-c relative slopes with common settings 0,1 or 0,4√2")
    print(45, 4*(3+2*sqrt(2)))
    print("Independent and adaptive relative slope", mean_allowance(4, 1, relative=True))
    for D in (0, 0.5, 1, 2, 3):
        print(f"Mean allowance {D:g} => conditional variance diameter {reciprocal(1,4,D):.6f}")
