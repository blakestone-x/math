#!/usr/bin/env python3
"""Verify the numerical inequalities in packing.md. Uses only Python 3.8+."""
from fractions import Fraction
from math import comb, prod


def check(condition, label):
    if not condition:
        raise ArithmeticError(label)


def points(q, j):
    return (q**j - 1) // (q - 1)


def flag_bound(q, s, n):
    t = points(q, s + 1) - 1
    # Count ordered bases directly rather than using the projective quotient formula.
    count = prod(Fraction(q**n - q**i, q**s - q**i) for i in range(s))
    check(count.denominator == 1, "Grassmann count")
    count = int(count)
    degree = points(q, s) * (points(q, n - s + 1) - 1)
    flag = prod(Fraction(points(q, j) - t, points(q, j)) for j in range(s + 1, n + 1))
    return count, degree, count * flag


def binary_degrees():
    # Nonzero quotient vectors, after choosing coordinates for one or two
    # independent evaluations. For larger t_L use the entire space minus zero.
    bad = [0, sum((x & 1) == 0 for x in range(1, 256)),
           sum((x & 1) == 0 or (x & 2) == 0 for x in range(1, 256))]
    good = sum((x & 1) == 1 for x in range(1, 256))
    check(bad == [0, 127, 191] and good == 128, "quotient counts")
    for t in range(15):
        check((bad[t] if t <= 2 else 255) <= 64 * (1 + t), ("line", t))
    lines = points(2, 3)
    a, b = 64 * (lines + 14), lines * good
    check((a, b) == (1344, 896) and 1 + Fraction(b, a) == Fraction(5, 3), "degrees")
    print("Binary cross degrees bounded by", a, "and", b)
    return a, b


def exceptional_checks():
    a, b = binary_degrees()
    N, D, G = flag_bound(2, 3, 10)
    check((N, D, G) == (6347715, 1778, Fraction(232162441553, 1594485)), "dimension ten")
    k = G // b
    check(k == 162 and G > k * b, "exponent in dimension ten")
    targets = comb(points(2, 10), 14)
    failure = targets * (Fraction(a, a + b) ** k)
    check(60000 * targets * 3**162 < 5**162 and 60000 * failure < 1, "union bound")
    print("n = 10, N =", N, "D =", D, "G =", G, "exponent floor =", k)
    print("floor(5^162 / (binom(1023,14) * 3^162)) =", 1 // failure)
    N, D, G = flag_bound(2, 3, 11)
    check((N, D, G) == (50955971, 3570, Fraction(27763896686897, 23917275)), "dimension eleven")
    check(G > 325 * D and comb(points(2, 11), 14) < 2**154 < 2**325, "union bound n=11")
    print("n = 11, N =", N, "D =", D, "G =", G, "exponent floor =", G // D)


def general_checks():
    for q, s, n, expected in ((3, 3, 10, 72), (2, 3, 12, 64), (2, 4, 13, 4096)):
        exponent = (s - 1)*n - s*s - 2*s - 3
        left = (q - 1)**3 * q**exponent
        check(left == expected and left > 4*n, (q, s, n))
        print("(q, s, n) =", (q, s, n), "inequality (4)", left, ">", 4*n)
    check((points(2, 7), points(2, 4)) == (127, 15), "binary 3-space corollary")
    check((points(2, 9), points(2, 5)) == (511, 31), "binary 4-space corollary")


if __name__ == "__main__":
    exceptional_checks()
    general_checks()
    print("All exact checks passed.")
