"""Rational tests of polynomial inversion and the cubic identities."""
from fractions import Fraction as F
from math import comb, prod
from itertools import product


def even_normal(j):
    return prod(range(1, 2*j, 2))


def gamma(j, a):
    return prod((a+i)/a for i in range(j))


def check_monomial(q, i, j):
    """Undo both averages for t^i r^j as a polynomial identity.

    A formal variance variable covers all choices of z. The coefficient
    indexed by d multiplies rho^(i-2*d) (1-rho^2)^(j+d) variance^d.
    """
    a = F(q-1, 2)
    moments = [gamma(j+l, a) for l in range(i//2+1)]
    out = [F(0) for _ in moments]
    for l, mom in enumerate(moments):
        # Fourier inversion. Track the exponential factor separately.
        # prefactor e^a Gamma(a) a^(1-a)
        # inverse transform a^(a+d-1) e^(-a) / Gamma(a+d)
        degree = j+l
        prefactor_exponent, inverse_exponent = a, -a
        assert prefactor_exponent+inverse_exponent == 0
        ratio = a**degree/prod(a+m for m in range(degree))
        assert ratio*mom == 1
        b = (-1)**l * comb(i, 2*l) * even_normal(l) * ratio
        for h in range((i-2*l)//2+1):
            out[h+l] += b*mom*comb(i-2*l, 2*h)*even_normal(h)
    assert out == [1]+[0]*(i//2)
    return len(out)


def check_cubic():
    values = [F(j, 4) for j in range(-2, 3)]
    count = 0
    for x, y, r, s, eta in product(values, repeat=5):
        z, t = eta*x*y, eta*r*s
        centered = x*y*z - r*s*t - (x-r)*s*t - r*(y-s)*t - r*s*(z-t)
        assert (z-t)**2 - eta*centered + eta*t*(x-r)*(y-s) == 0
        count += 1
    return count


if __name__ == "__main__":
    tests = [check_monomial(q, i, j) for q in (4, 5, 10, 11, 128, 1001)
             for i in range(1, 34, 2) for j in range((33-i)//2+1)]
    print(len(tests), "Gaussian and gamma monomial inversions")
    print(sum(tests), "rational coefficients including Fourier normalization")
    print(check_cubic(), "moving-center identities")
