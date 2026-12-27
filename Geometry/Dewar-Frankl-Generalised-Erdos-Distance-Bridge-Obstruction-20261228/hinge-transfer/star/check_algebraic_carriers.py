"""Exact tests of the Laurent coefficient argument in algebraic-carriers.md.

Python 3.10+, SymPy 1.14. These do not test the analytic reduction, incidence
theorem, or geometry of a generic irreducible curve.
"""
from itertools import product

from sympy import I, Rational, Symbol, conjugate, expand, simplify


def lag(r, j):
    return expand(sum(r[k]*conjugate(r[k-j]) for k in range(j+1, len(r))))


def signs(r, t):
    return (sum(c*t**j for j, c in enumerate(r)),
            sum(conjugate(c)*t**(-j) for j, c in enumerate(r)))


def coefficient_test():
    a, lam = Symbol("a"), Symbol("lam")
    low, high = Symbol("L"), Symbol("H")
    total = 0
    for d in range(2, 8):
        r = (0,)+tuple((j*j % 5)-2+I*(j % 3) for j in range(1, d+1))
        s = (0,)+tuple((j % 5)-1+I*((j*j % 3)+1) for j in range(1, d+1))
        yr, yr_bar = signs(r, a)
        zr, zr_bar = signs(s, 1/(lam*a))
        diff = expand((yr-low)*(yr_bar-high)-(zr-low)*(zr_bar-high))
        for j in range(1, d+1):
            u, v = lag(r, j), lag(s, j)
            left = u-r[j]*high
            right = conjugate(v)-conjugate(s[j])*low
            left_opp = conjugate(u)-conjugate(r[j])*low
            right_opp = v-s[j]*high
            assert expand(diff.coeff(a, j)-left+lam**j*right) == 0
            assert expand(diff.coeff(a, -j)-left_opp+lam**(-j)*right_opp) == 0
            p = expand(left*left_opp-right*right_opp)
            assert expand(p.coeff(low).coeff(high)-r[j]*conjugate(r[j])
                          +s[j]*conjugate(s[j])) == 0
            total += 2
    print("Opposite Laurent coefficient identities:", total)


def support_test():
    # Once (9) allows only one lower index, an unsupported nonzero
    # autocorrelation is impossible. Check every two-term support here.
    checked = 0
    possible = 0
    for d in range(2, 25):
        for m in range(1, d):
            r = [0]*(d+1)
            r[d], r[m] = 2+I, 3-2*I
            ok = all(r[j] != 0 or lag(r, j) == 0 for j in range(1, d+1))
            assert ok == (d == 2*m)
            checked += 1
            possible += int(ok)
    print("Two-term support tests, surviving supports:", checked, possible)


def coincidence_test():
    # Use exact Gaussian rationals, including non-root-of-unity phases.
    a = Symbol("a")
    checked = 0
    phases = [I, -1, (3+4*I)*Rational(1, 5), (-5+12*I)*Rational(1, 13)]
    for m, tau, u, v in product(range(1, 5), phases, [1+I, 2-I], [3-I, -1+2*I]):
        eta = expand(tau**m)
        r, s = [0]*(2*m+1), [0]*(2*m+1)
        r[m], r[2*m] = u, v
        s[m], s[2*m] = expand(u*eta), expand(v*eta**2)
        assert expand(lag(r, m)*s[m]-lag(s, m)*r[m]) == 0
        for yr, zr in zip(signs(r, a), signs(s, a/tau)):
            assert simplify(yr-zr) == 0
        checked += 1
    print("Coincidences after parameter inversion:", checked)


if __name__ == "__main__":
    coefficient_test()
    support_test()
    coincidence_test()
