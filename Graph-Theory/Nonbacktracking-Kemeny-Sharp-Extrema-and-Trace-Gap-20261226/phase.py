"""Exact endpoint tests for the continuum bound, no symbolic dependencies."""
from fractions import Fraction as Q
from itertools import product


def t(d, x):
    return (d - 2 + d*x)/(d + (d-2)*x)


def rates(x):
    a, b = t(3, x), t(4, x)
    return x, (a + a*(a+x)/(2*a+x))/3, (b + b*(a+b)/(a+3*b))/4


def diff43(x):
    return 66*x**6+747*x**5+2467*x**4+2953*x**3+1171*x**2+96*x-12


def diff23(x):
    return 3*x**4+30*x**3+40*x**2-6*x-3


def small(M, u):
    # Half-split with e <= u. Maximize by balancing the terminal increments.
    return (Q(3, 4)*(t(3+u//2, Q(0))+t(3+(u+1)//2, Q(0)))
            + Q(M, 4)*t(1+M+u, Q(0)))


def check_knot(x, L):
    path, triangle, four = rates(x)
    if x <= Q(1, 15):
        assert four >= L
    if Q(1, 15) <= x <= Q(1, 3):
        assert triangle >= L
    if x >= Q(1, 3):
        assert path >= L
    # Each affine region has a minimum at a listed corner.
    assert L > Q(3, 20)+x/4 and L > Q(31, 200)
    large = min((M+u+2)*L - (Q(42, 100) + Q(15*M, 100)
                - Q(int(M == 3), 50) + Q(155*u, 1000)
                + Q(min(u, 2), 20) + (Q(M, 4)+Q(4, 3))*x)
                for M, u in product((3, 4), (0, 2)))
    smalls = min((M+u+2)*L - small(M, u) - (Q(M, 4)+Q(4, 3))*x
                 for M, u in ((1, 2), (2, 0), (2, 1), (2, 2)))
    # The 2/3,1/3 split on a triangle when u=1 and e<=1.
    special = 4*L - Q(37, 54) - Q(3, 2)*x
    common1 = 5*L - Q(328, 121)*Q(3, 10) - Q(36, 121)*Q(1, 4) - Q(117, 100)*x
    common2 = 5*L - Q(5, 6) - Q(5, 4)*x
    assert min(large, smalls, special, common1, common2) > 0
    print(x, L, large, smalls, special, common1, common2)


if __name__ == '__main__':
    print('x L large small special common1 common2 (minimum total slacks)')
    for pair in [(Q(0), Q(2, 11)), (Q(1, 15), Q(1, 5)),
                 (Q(1, 3), Q(37, 115)), (Q(1), Q(1))]:
        check_knot(*pair)
    # Check normalized polynomial identities at more points than their degrees.
    for i in range(11):
        x = Q(i, 10)
        path, T, F = rates(x)
        assert (T-F)*6*(x+2)*(x+3)*(x*x+9*x+2)*(9*x*x+28*x+11) == diff43(x)
        assert (path-T)*3*(x+3)*(x*x+9*x+2) == diff23(x)
    for polynomial in [diff43, diff23]:
        lo, hi = Q(0), Q(1)
        for _ in range(70):
            mid = (lo+hi)/2
            if polynomial(mid) < 0:
                lo = mid
            else:
                hi = mid
        assert polynomial(lo) < 0 < polynomial(hi)
        print('transition x and forgetting probability (decimal approximations)',
              float(lo), float(2*lo/(1+lo)))
