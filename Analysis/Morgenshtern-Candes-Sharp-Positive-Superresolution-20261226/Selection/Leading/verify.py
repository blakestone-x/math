#!/usr/bin/env python3
"""Independent checks for the constants in paper.tex. Standard library only."""

from fractions import Fraction as F
from math import comb, factorial, sqrt


def solve(matrix, data):
    """Gauss-Jordan over the rationals."""
    n = len(data)
    a = [list(map(F, row)) + [F(b)] for row, b in zip(matrix, data)]
    for i in range(n):
        j = next(j for j in range(i, n) if a[j][i])
        a[i], a[j] = a[j], a[i]
        a[i] = [x / a[i][i] for x in a[i]]
        for k in range(n):
            if k != i:
                a[k] = [x - a[k][i] * c for x, c in zip(a[k], a[i])]
    return [row[-1] for row in a]


def increasing_zero(f):
    """Bisection in [0,1] using signs of exact rational evaluations."""
    lo, hi = F(0), F(1)
    assert f(lo) < 0 < f(hi)
    for _ in range(140):
        mid = (lo + hi) / 2
        if f(mid) > 0:
            hi = mid
        else:
            lo = mid
    return (lo + hi) / 2


def circle(r):
    """Use the sine basis, in local coordinates t = pi times the circle coordinate."""
    j = 2 * r - 1
    rows = [[F((-1) ** i * (2 * k) ** (2 * i + 1), factorial(2 * i + 1))
             for k in range(1, r + 1)] for i in range(r)]
    coeff = solve(rows, [0] * (r - 1) + [1])
    # sin(2kt) = 2 sin(t)cos(t) U_{k-1}(1 - 2 sin^2(t)).
    prev, u = [0] * r, [1] + [0] * (r - 1)
    poly = [0] * r
    for b in coeff:
        poly = [x + 2 * b * z for x, z in zip(poly, u)]
        prev, u = u, [2 * z - 4 * w - v
                      for z, w, v in zip(u, [0] + u, prev)]
    assert poly == [0] * (r - 1) + [1]
    # Square the column, differentiate and use its only interior critical point.
    y = F(j, j + 1)
    square = y * (1 - y) * sum(c * y**i for i, c in enumerate(poly))**2
    assert square == y**j / (j + 1)
    return F(2**j, factorial(j))**2 * square


def column_norm(n, s):
    """Largest absolute value of the interval inverse column at +1.

    Use x monomials with moments of the arcsine and endpoint mixture.
    """
    rows = [[comb(l, k) for l in range(n + 1)] for k in range(n)]
    rows.append([0 if l % 2 else 1 - s + s * F(comb(l, l // 2), 2**l)
                 for l in range(n + 1)])
    coeff = solve(rows, [0] * (n - 1) + [1, 0])
    # Expand the solved column in y = 1 - x.
    poly = [(-1)**k * sum(c * comb(l, k) for l, c in enumerate(coeff))
            for k in range(n + 1)]
    assert not any(poly[:-2])
    a, b = poly[-2:]
    assert a == (-1)**(n - 1) and b != 0
    candidates = [F(0), F(2)]
    y = -(n - 1) * a / (n * b)
    if 0 < y < 2:
        candidates.append(y)
    return max(abs(sum(c * y**i for i, c in enumerate(poly)))
               for y in candidates)


def interval(n):
    """Independent lower bound from two evaluations, upper from a matrix solve."""
    arc = F(2**(n - 1), factorial(2 * n - 2)) * column_norm(n, F(1))
    assert arc == F(4**(n - 1), factorial(2 * n - 1))
    z = increasing_zero(lambda x: x**n + n * x - (n - 1))
    lower = z**(n - 1) * (1 - z) / (1 + z**n)
    delta = increasing_zero(
        lambda x: n**n * x * (1 + x)**(n - 1) - (n - 1)**(n - 1))
    a, a_arc = (1 + delta) / 2, F(n, 2 * n - 1)
    b = 2**(n - 1) * (a - F(1, 2))
    s = b / (b + F(comb(2 * n, n), 2**n) * (a_arc - a))
    assert 0 < s < 1
    upper = column_norm(n, s) / 2**(n - 1)
    assert lower <= upper and upper - lower < F(1, 2**100)
    assert abs(lower - delta) < F(1, 2**100)
    return F(4**(n - 1), factorial(2 * n - 2)) * delta, arc, s


if __name__ == "__main__":
    print("r   circle constant    exact square")
    for r in range(1, 9):
        q = circle(r)
        print(f"{r}   {sqrt(q):.10g}   {q}")
    print("n   optimal interval   arcsine interval    arcsine weight")
    for n in range(2, 11):
        opt, arc, s = interval(n)
        print(f"{n:2}  {float(opt):16.10g}  {float(arc):16.10g}  {float(s):16.10g}")
