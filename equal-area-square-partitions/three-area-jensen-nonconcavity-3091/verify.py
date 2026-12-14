#!/usr/bin/env python3
"""Exact interval and scalar certificates for the three-label analytic saddle (3091).

No floating point; no classification is inferred from point sampling.
Interval and witness arithmetic adapted from 3046 and 3053.
"""
from fractions import Fraction as Q
from math import isqrt


def check(test):
    if not test:
        raise ArithmeticError("certificate failed")


class Box:
    def __init__(self, lo, hi=None):
        self.lo = Q(lo)
        self.hi = self.lo if hi is None else Q(hi)
        check(self.lo <= self.hi)

    def __add__(self, o):
        o = box(o)
        return Box(self.lo + o.lo, self.hi + o.hi)

    __radd__ = __add__

    def __neg__(self):
        return Box(-self.hi, -self.lo)

    def __sub__(self, o):
        return self + (-box(o))

    def __rsub__(self, o):
        return box(o) - self

    def __mul__(self, o):
        o = box(o)
        values = [s*t for s in (self.lo, self.hi) for t in (o.lo, o.hi)]
        return Box(min(values), max(values))

    __rmul__ = __mul__

    def reciprocal(self):
        check(self.lo > 0)
        return Box(1/self.hi, 1/self.lo)

    def __truediv__(self, o):
        return self * box(o).reciprocal()

    def __rtruediv__(self, o):
        return box(o) * self.reciprocal()

    def __lt__(self, o):
        return self.hi < box(o).lo

    def __gt__(self, o):
        return box(o).hi < self.lo


def box(x):
    return x if isinstance(x, Box) else Box(x)


def root(x):
    x = box(x)
    check(x.lo >= 0)
    scale = 10**25

    def down(q):
        return isqrt(q.numerator * scale**2 // q.denominator)

    return Box(Q(down(x.lo), scale), Q(down(x.hi)+1, scale))


def atan_small(x):
    x = box(x)
    check(0 <= x.lo <= x.hi <= Q(1, 4))

    def lower(z):
        return sum((-1)**k*z**(2*k+1)/(2*k+1) for k in range(18))

    # Increasing argument; even partial sum is low for nonnegative z.
    return Box(lower(x.lo), lower(x.hi) + x.hi**37/37)


pi = 16*atan_small(Q(1, 5)) - 4*atan_small(Q(1, 239))
S = root(3)
check(Q("3.14159265358979323") < pi < Q("3.14159265358979324"))
check(Q("1.73205080756887729") < S < Q("1.73205080756887730"))
g = pi/6 + S/4
K2 = 4*pi/3 - S
K = root(K2)
a = 1/pi
m0 = 1/K2
q = Q
third = q(1, 3)
check(a < third < m0 and third < (2-g)/2)
check(2*third+g < 1+K*root(a))
check((pi/3-S/2)/2 > q(".09"))
check(2*third-q(".09") < 1/S)
print("Strict three-wall phase, chamber order and x < 1/sqrt(3): pass.")

# u = 1-t^2, c = sqrt(3) + u/(2*x). Check coefficients of
# sqrt(3)*(c^2 + 1-u) - 4*c in the monomials
# (sqrt(3), sqrt(3)*u, u/x, sqrt(3)*u^2/x^2).
lhs = (3+1-4, -1, 3-2, q(1,4))
rhs = (0, -1, 1, q(1,4))
check(lhs == rhs)
print("Angular numerator polynomial coefficients: pass.")


def three(x, y):
    check(q(".435") < x < 1 and q(".5") < y < q(".75"))
    w = (2*y-1)/(S+2*y*(1-y)/x)
    check(0 < w < Q(1, 4))
    delta = atan_small(w)
    co = 1/root(1+w*w)
    si = w*co

    def arc(t, s, h):
        check(0 < s and 0 < h)
        return (t-s*h)/(2*s*s), t/s

    M0, J0 = arc(delta, si, co)
    Mp, Jp = arc(pi/6+delta, (co+S*si)/2, (S*co-si)/2)
    Mm, Jm = arc(pi/6-delta, (co-S*si)/2, (S*co+si)/2)
    A = x*y+y*y*Mp-x*x*M0
    B = x*(1-y)+(1-y)**2*Mm+x*x*M0
    D = x*J0+y*Jp+(1-y)*Jm
    return B, A, D


def wedge(m, n):
    check(a < m < n < third)


rows = [
    (".319", ".3249", ".55329830611", ".504053938265"),
    (".323", ".3290", ".56139797452", ".504090211342"),
    (".327", ".3331", ".56949764158", ".504126225936"),
]
for j in (0, 1):
    check(q(rows[0][j])+q(rows[2][j]) == 2*q(rows[1][j]))
lengths = []
for i, row in enumerate(rows):
    m, n, x, y = map(q, row)
    B, A, length = three(x, y)
    wedge(m, n)
    wedge(B, A)
    if i == 1:
        check(B > m and A > n)
    else:
        check(B < m and A < n)
    lengths.append(length)
print("All six ordered area pairs in the wedge; strict coordinate bounds: pass.")
lo, mid, hi = lengths
check((lo+hi)/2-mid > q("0.00000000028"))
print("Endpoint mean minus midpoint > 2.8e-10: pass.")
