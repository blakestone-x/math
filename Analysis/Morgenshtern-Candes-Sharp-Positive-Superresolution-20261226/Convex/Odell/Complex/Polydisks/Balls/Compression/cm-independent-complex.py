"""Exact arithmetic checks on two real axial variables and the complex patch."""
from fractions import Fraction as F
from math import prod, comb
from collections import defaultdict
from itertools import product


def contraction(order, pairs):
    return comb(order, 2 * pairs) * prod(range(1, 2 * pairs, 2))


def check_two_axes(q, i, j, l):
    # Formal variables A,B,D,S stand for Re rho, Im rho, 1-|rho|^2, variance.
    # At the end the monomial should be A^i B^j D^l independent of S.
    a = F(q - 1)
    coeff = defaultdict(F)
    for u in range(i // 2 + 1):
        for v in range(j // 2 + 1):
            j0 = l + u + v
            inverse_multiplier = a ** j0 / prod(a + x for x in range(j0))
            gain = prod(1 + F(x) / a for x in range(j0))
            term = (-1) ** (u + v) * contraction(i, u) * contraction(j, v)
            for r in range((i - 2 * u) // 2 + 1):
                for s in range((j - 2 * v) // 2 + 1):
                    p = u + r
                    t = v + s
                    tmp = term * contraction(i - 2 * u, r) * contraction(j - 2 * v, s)
                    coeff[i - 2 * p, j - 2 * t, l + p + t, p + t] += inverse_multiplier * gain * tmp
    assert {mon: val for mon, val in coeff.items() if val} == {(i, j, l, 0): 1}
    return len(coeff)


def check_patch(x, r, h, theta):
    # Check (1, conj w_r) on W(w_x), real and imaginary parts separately.
    numerator_re = 1 - ((theta * x) ** 2 + h ** 2) / 2 + theta ** 2 * r * x + h ** 2
    numerator_im = h * theta * (r - x)
    m = 1 + ((theta * r) ** 2 + h ** 2) / 2
    assert numerator_re == m - theta ** 2 * (x - r) ** 2 / 2
    assert numerator_im == -h * theta * (x - r)


if __name__ == "__main__":
    cases = [check_two_axes(q, i, j, l)
             for q in (3, 7, 125)
             for i in range(14)
             for j in range(14 - i)
             for l in range((13 - i - j) // 2 + 1)]
    samples = [F(x, 4) for x in range(-4, 5)]
    patch_cases = [check_patch(x, r, h, theta)
                   for x, r in product(samples, repeat=2)
                   for h in (F(1, 100), F(-1, 100))
                   for theta in (F(1, 1000), F(1, 10))]
    print(len(cases), "two-axis monomial tests")
    print(sum(cases), "rational monomial coefficients")
    print(len(patch_cases), "complex support evaluations")
