#!/usr/bin/env python3
"""Exact interval and scalar certificates for the three-label selection rule (3079).

No floating point; no classification is inferred from point sampling.
Interval arithmetic adapted from 3046.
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
check(q(".9566") < g < q(".9567"))
check(q(".407") < m0 < q(".408"))
check(K2 < pi and S*m0 < 1)
check(m0/2 < a < third and (2*root(pi)-K)*root(m0/2) < 1)
check(4/pi < root(2))
print("Strip and cap scores, fit fallback and opposite quarters: pass.")

Mb = pi/3-S/2
M2b = 2*pi/9-1/(2*S)
dMb = 4-2*pi*S/3
dM2b = (S/2-pi/6)/(3*S/8)
check(q(".18") < Mb < q(".182"))
check(q(".4") < M2b < q(".41"))
check(dMb < q(".38") and dM2b < q(".53"))
check(1-q(".38")-2*q(".182")/S > 0)
ac, bc = pi/12+S/4, 7*pi/48-S/8
check(0 < bc/ac < q(".35"))
check(3*pi/4 > root(pi)*(root(ac)+root(bc)))
check(2*a < ac)
print("Corner monotonicity bounds, cost comparison at pi/6 and fit: pass.")


def corner_witness(u):
    # u = tan(theta/2), so no Taylor bounds on sine or cosine are needed.
    theta = 2*atan_small(u)
    c, s = (1-u*u)/(1+u*u), 2*u/(1+u*u)
    check(0 < theta < pi/6)
    h, j = pi/3-theta, pi/3+theta
    sh, sj = (S*c-s)/2, (S*c+s)/2
    ch, cj = (c+S*s)/2, (c-S*s)/2
    mh, mj = (h-sh*ch)/(2*sh*sh), (j-sj*cj)/(2*sj*sj)
    A = (pi/2-theta+s*c)/2-s*s*mh
    B = s*s*(mj+mh)
    L = pi/2-theta+s*(h/sh+j/sj)
    return B/A, root(pi)*(root(A)+root(B))-L


r1, d1 = corner_witness(q(".24806624446"))
r2, d2 = corner_witness(q(".24806624448"))
check(q(".2920970946") < r1 < r2 < q(".2920970947"))
check(d1 > 0 > d2)
print("Unique crossover: .2920970946 < tau < .2920970947.")

check(2*q(".38")/S < q(".44"))
check(q(".38")*(2/S+2*third) < 1)
check(2-S < q(1, 2) and 1/(12*M2b) < third)
check(root(pi*Mb) < pi/3 and K*root(Mb) < pi/3)
check(2*pi/(3*S) > 1)
print("Three-wall order, inverse, short-axis fit and endpoint bounds: pass.")

pair, w = q(".92"), q("1.38")
check(3*pair/2 == w)
check(1-third < pi/4 < pair)
check(Mb/2 > q(".09"))
check(g > pi/4 and (g-2*third)/(g-pi/4) > q("1.68"))
z, x = q(".221"), q(".543")
check(w*(1-root(q("1.68")*(1-1/w)))/2 < z)
check(2*third-q(".09")*w < x)
check(x*z+q(".182")*(z*z+x*x) < q(".183"))
check(pi/4 > pair/(w*w))
check(pair/w+w*pi/4 > 1+K*root(q(".183")))
co = q(".09")+q(1, 6)-1/(2*S)
check(co < 0 and g-pair+co > 0)
print("Long-axis exclusion: large-pair obstruction and strict derivative pass.")
