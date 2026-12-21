"""Exact arithmetic checks for the filtering and body-force addendum.

These verify implications of stated estimates and finite test instances.
They do not verify PDE solutions or independently derive the estimates.
"""
from fractions import Fraction as Q
from itertools import product
from math import floor


def check(p, label):
    if not p:
        raise AssertionError(label)


def multiplier(n, j):
    return max(0, 1-Q(abs(j), n+1))


def main():
    g = Q(5, 6)
    eps = Q(1, 1024)
    exponents = (2-3*g, 2-5*g, 2*(1-g)+2-3*g, g-1)
    check(exponents == (Q(-1,2),Q(-13,6),Q(-1,6),Q(-1,6)), 'costs')
    check(Q(9,10)**6 > Q(1,2), 'ratio')
    check((1-8*eps)/16-20*eps > Q(1,32), 'handoff margin')
    print('EXACT  gradient, Hessian, weighted gradient and seam powers', *exponents)
    print('EXACT  net load after handoffs > 1/32')
    count = 0
    for x,t in product([Q(1,7), Q(1), Q(17,6), Q(6), Q(501,32)], repeat=2):
        for j,k in product(range(-20,21), repeat=2):
            m = multiplier(floor(x),j)*multiplier(floor(t),k)
            check(0 <= 1-m <= abs(j)/x+abs(k)/t, 'product residual')
            if abs(j)>x or abs(k)>t:
                check(m == 0, 'cutoffs')
            count += 1
    print(f'EXACT  {count} tensor Fejer multiplier and residual checks')
    # Vertical forcing identity in the pressure convention of forcing.md.
    # Use m(w^2)=z^n and its derivative as m(f2). RMS and peak checks
    # use the exact polynomial integrals, with no quadrature or simulation.
    for h,n in product([Q(1,16),Q(1,2),Q(1)],range(4,11)):
        w2 = h**(n+1)/(n+1)
        paired = n*(h*h**n/n-h**(n+1)/(n+1))
        energy = n*n*h**(2*n-1)/(2*n-1)
        peak = n*h**(n-1)
        check(w2 == paired and paired**2 <= h**3*energy/3, 'force identity')
        check(paired <= h*h*peak/2, 'peak bound')
    print('EXACT  21 polynomial checks of mean vertical forcing identity and norm bounds')


if __name__=='__main__':
    main()
