"""Finite material contrasts in the solid unit ball. Exact arithmetic."""
from collections import defaultdict
from fractions import Fraction as Q
from math import comb
from tensor_check import (mul, add, div, der, poisson, t, wall, w0y, w0z,
                          w1y, w1z)


def rhs(p, d, eta):
    # div(H grad p), H=4*w*w^T
    g = add(w0y, mul(eta, w1y))
    j = add(w0z, mul(eta, w1z))
    dot = add(mul(2, t, g, der(p, 0)), mul(j, der(p, 1)))
    return mul(4, div(mul(g, dot), mul(j, dot), d))


def bernstein_min(r):
    # Homogenize the residual on (|y|^2,z^2,1-|x|^2) to degree n.
    assert all(j % 2 == 0 for i,j in r)
    n = max(i+j//2 for i, j in r)+10
    c = defaultdict(Q)
    for (i, j), v in r.items():
        j //= 2
        for k in range(n-i-j+1):
            for m in range(n-i-j-k+1):
                c[i+k,j+m] += v*comb(n-i-j, k)*comb(n-i-j-k, m)
    return min(Q(0), min(x/(comb(n,i)*comb(n-i,j))
                         for (i,j), x in c.items()))


def certify(eta, s, ppm):
    assert 0 < eta <= 4 and s > 0
    d = 3
    u0 = mul(Q(1, 2)/(d+eta), wall)
    u1 = poisson(rhs(u0, d, eta), d, eta)
    u2 = poisson(rhs(u1, d, eta), d, eta)
    v = add(u0, mul(s, u1), mul(s*s, u2))
    m = bernstein_min(rhs(u2, d, eta))
    gap = v[0,0]/(1-s**3*m)/u0[0,0]-1
    assert 10**6*gap > ppm
    print(f'eta={eta}  s={s}  residual minimum bound={float(m):.10g}')
    print(f'  lower bound in parts per million = {float(10**6*gap):.7f}')
    print(f'  rational inequality verified above {ppm} parts per million')


if __name__ == '__main__':
    certify(Q(1,2), Q(1,2), 12)
    certify(Q(1), Q(1,2), 38)
    certify(Q(2), Q(1), 92)
