"""Finite checks of the direct curve and both sides of the price fold."""
import itertools
import math
import random
from fractions import Fraction as R

import numpy as np
from scipy.optimize import minimize_scalar
from scipy.special import expit, roots_legendre

if not __debug__:
    raise RuntimeError("Keep assertions enabled")


def fold(x, h):
    if x < h:
        return h + min((h-x)/3, R(1, 6))
    return min(x, h+1)


def coefficients(x, y, h, q):
    assert 0 < x < y
    low, high = fold(x, h), fold(y, h)
    a = (q+h)*(q+h+1)
    k = a/(q+low)-a/(q+high)
    if not k:
        return 0, 0.
    slope = (y*a/(q+high)-x*a/(q+low))/abs(k)
    if k < 0:
        assert slope >= 4*max(h, y)+3*q
        assert 3*(low-high) <= y-x
        assert 6*(low-high) <= 1
        return -1, float(slope)
    assert slope >= q
    if h <= x and y <= h+1:
        assert slope == q
    if x < h-R(1, 2) and y <= h+1:
        assert 3*slope >= 2*y
    return 1, float(slope)


def nodes(n):
    z, weights = roots_legendre(n)
    return (z+1)/2, weights/2


def integrate(rule, x, y, sign, slope, crossing):
    # Units g=1. Integrate on the winning interval, breaking up stiff tails.
    end = crossing/slope if slope else math.inf
    if sign == 1:
        end = min(end, 55/x)
    tmax = min(end, 2/y)
    start = 0.
    total = np.zeros(3)
    while start < end:
        t = start+(tmax-start)*rule[0]
        gap = expit(-(crossing+sign*x*t))*expit(crossing+sign*y*t)
        gap *= -sign*np.expm1(-sign*(y-x)*t)
        j = (tmax-start)*rule[1]*gap
        total += (j @ (crossing-slope*t), np.sum(j), j @ t)
        start, tmax = tmax, min(tmax*4, end)
    return total


def main():
    rng = random.Random(20261220)
    coarse, fine = nodes(32), nodes(64)
    counts = {s: 0 for s in [-1, 0, 1]}
    peak = {-1: 0., 1: 0.}
    tiny = R(1, 100)
    print("TH/TC   q    crossing   deficit    power/Delta^2")
    for h in [R(1, 100), R(1, 4), R(1, 2), R(7, 10), R(1), R(2), R(10), R(100)]:
        last = 1
        for q in [R(0), tiny*h, h/10, h/2, h, h+2, 20*(1+h), 1000*(1+h)]:
            lead = (float(h), float(h+1), 1, float(q))

            def cost(X):
                return -integrate(coarse, *lead, X)[0]

            sol = minimize_scalar(cost, bounds=(.5, 4), method="bounded",
                                  options={"xatol": 1e-12})
            assert sol.success and 1 < sol.x < 3.3
            bound, current, entropy = integrate(fine, *lead, sol.x)
            assert abs(bound+sol.fun) < 2e-11*bound
            assert abs(sol.x*current-float(q)*entropy-bound) < 1e-11*bound
            scale = float(h*(1+h))
            if not q:
                assert abs(bound*scale-0.316346711370) < 1e-10
            deficit = float(h)*entropy/(sol.x*current+float(h)*entropy)
            assert 0 < deficit < last
            last = deficit
            if h == 1 or not q:
                print(f"{float(1+1/h):7.3f} {float(q):7.2f} {sol.x:.6f} "
                      f"{deficit:.7f} {sol.x*current*scale:.9g}")
            slopes = sorted({h/1000, h/10, h/2, h*99/100, h,
                             h+tiny, h+R(1, 6), h+R(1, 2), h+1,
                             h+2, 8*(h+1), 100*(h+1),
                             max(h-R(1, 2), h/100), max(h-R(49, 100), h/100)})
            for x, y in itertools.combinations(slopes, 2):
                sign, coeff = coefficients(x, y, h, q)
                counts[sign] += 1
                if not sign:
                    continue
                for X in (sol.x, rng.uniform(.05, 9)):
                    args = float(x), float(y), sign, coeff, X
                    a = integrate(coarse, *args)[0]
                    b = integrate(fine, *args)[0]
                    assert abs(a-b) < 1e-10*bound
                    ratio = b/bound
                    assert ratio <= (1 if sign == 1 else 35/72)+2e-11
                    peak[sign] = max(peak[sign], ratio)
    print("reversed, tied, ordered pair counts", *counts.values())
    print("largest ratio to direct support, reversed and ordered",
          *(f"{v:.7f}" for v in peak.values()))


if __name__ == "__main__":
    main()
