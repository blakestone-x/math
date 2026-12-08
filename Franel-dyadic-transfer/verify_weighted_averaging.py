#!/usr/bin/env python3
"""Independent finite checks of weighted averaging using explicit binomial translation."""
from math import comb
from random import Random


def coeff(p, d):
    return p[d] if d < len(p) else 0


def combine(p, q, sign=1):
    return [coeff(p,d)+sign*coeff(q,d) for d in range(max(len(p),len(q)))]


def affine(p, a, b):
    """Coefficients of p(a*x+b), expanding the powers by the binomial theorem."""
    return [a**j * sum(comb(i,j)*b**(i-j)*p[i] for i in range(j,len(p)))
            for j in range(len(p))]


def val_power(d, h=0):
    return 1 << ((d+1)//2+h)


def filtered(p, h):
    return all(c % val_power(i,h) == 0 for i,c in enumerate(p))


def odd(p):
    return affine(p,-1,-1) == [-c for c in p]


def numerator(p):
    return combine(affine(p,2,0), affine(p,2,1))


def construct_odd(h, weights):
    # y * (x(x+1))^j is odd for y=1+2x. The factor 2^j is tight
    # at the top degree when a weight is odd.
    p = []
    for j, w in enumerate(weights):
        q = [0]*j + [w * (1 << (j+h)) * comb(j,k) for k in range(j+1)]
        p = combine(p, combine(q, [0]+[2*c for c in q]))
    return p


def main():
    rng = Random(496222)
    for h in range(6):
        for degree_pair in range(14):
            p = construct_odd(h,[rng.randrange(-9,10) for _ in range(degree_pair+1)])
            assert filtered(p,h) and odd(p)
            u = numerator(p)
            assert all(c % 4 == 0 for c in u)
            avg = [c//4 for c in u]
            assert filtered(avg,h) and odd(avg)
            slope_num = coeff(p,1)+sum(i*c for i,c in enumerate(p))
            assert slope_num % 4 == 0
            slope = slope_num//4
            assert slope % (1 << h) == 0
            assert filtered(combine(avg, [slope,2*slope], -1),h+1)

            v = [val_power(d,h+1) * rng.randrange(-9,10) for d in range(2*degree_pair+1)]
            twice = combine(v, affine(v,-1,-1), -1)
            assert all(c % 2 == 0 for c in twice)
            projection = [c//2 for c in twice]
            assert filtered(projection,h) and odd(projection)

    a = [val_power(d)*((-1)**d)*(d+1) for d in range(60)]
    for n in range(41):
        for c in (-5,-1,0,1,4):
            assert all(x % val_power(n) == 0
                       for x in combine(affine(a,1,c),affine(a[:n],1,c),-1))
        assert all(x % val_power(n) == 0
                   for x in combine(numerator(a),numerator(a[:n]),-1))
    print("84 weighted averages; 84 odd projections; 246 truncation checks passed.")


if __name__ == "__main__":
    main()
