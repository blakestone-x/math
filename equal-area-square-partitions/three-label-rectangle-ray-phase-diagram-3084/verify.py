#!/usr/bin/env python3
"""Exact interval and scalar certificates for the three-label phase diagram (3084).

No floating point; no classification is inferred from point sampling.
Interval and witness arithmetic adapted from 3046, 3053 and 3079.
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
mu, nu = pi/3-S/2, 2*pi/9-1/(2*S)
check(q(".18") < mu < q(".182"))
check(q(".4") < nu < q(".41"))
corner1 = 2*root(pi)-K
b1 = 1/(corner1*corner1)
check(q(".25") < b1 < a < m0)
check(2*a < q(".637") < 1+mu/2)
check(nu-a > q(".08") and mu*(q(".637")-nu)*(q(".637")-nu) < q(".011"))
check(root(pi*mu) < pi/3 and K*root(mu) < pi/3 and 2*pi/(3*S) > 1)
check(a+pi/4 > 1)
check(2*b1+g < 1+K*root(b1))
print("Inverse interval, central chart admission and endpoint inequalities: pass.")

# Coefficients of (P(s)-P(0))/s with the formal bound from section 3.
r = q(".866")
check(r < S/2)
p0 = q(1,2)-r+mu*(2-r)
p1 = -r+mu*(r*r+4)
p2 = 2*mu
check(p2 > 0 and p0 < 0 and p0+p1/2+p2/4 < 0)
check(q(1,2)+mu/4 < K2/4)
print("Uniform chart pressure bound: pass.")


def corner(u):
    # u = tan(theta/2).
    theta = 2*atan_small(u)
    c, s = (1-u*u)/(1+u*u), 2*u/(1+u*u)
    check(0 < theta < pi/6)
    h, j = pi/3-theta, pi/3+theta
    sh, sj = (S*c-s)/2, (S*c+s)/2
    ch, cj = (c+S*s)/2, (c-S*s)/2
    mh, mj = (h-sh*ch)/(2*sh*sh), (j-sj*cj)/(2*sj*sj)
    A = (pi/2-theta+s*c)/2-s*s*mh
    B = s*s*(mj+mh)
    D = pi/2-theta+s*(h/sh+j/sj)
    ratio = B/A
    check(q(".0583647247") < ratio < q(".0583647248"))
    k = D/root(A)-K*root(ratio)
    b = 1/(k*k)
    return ratio, ratio*b, b


def three(x, y):
    check(0 < x < 1 and q(".5") < y < 1)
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


def chart(m, n):
    check(0 < m < n and q(".32") < m+n < q(".34"))


r1, m1c, n1c = corner(q(".116501925405"))
r2, m2c, n2c = corner(q(".116501925473"))
check(r1 < r2 < q(".2920970946"))
B1, A1, D1 = three(q(".123580507500"), q(".875654137267"))
B2, A2, D2 = three(q(".123580507570"), q(".8756541371853"))
for m, n in ((m1c, n1c), (m2c, n2c), (B1, A1), (B2, A2)):
    chart(m, n)
check(B1 < m1c and A1 < n1c and D1 > 1+K*root(m1c))
check(B2 > m2c and A2 > n2c and D2 < 1+K*root(m2c))
print("Central signs: positive then negative; .0583647247 < q_* < .0583647248.")

co = q(".09")+q(1,6)-1/(2*S)
check(co < 0 and g-q(".637")+co > 0)
check(pi < 4 and 2*S-K*root(pi) > 0 and 2*S-2*K*root(pi)+K2 > 0)
check(q(".2920970947") < q(1,2) < 1/q("1.580196078") < 1/q("1.580196077") < 1)
check(q(".0583647248") < q(1,10) < q(".2920970946"))
print("Radial comparisons and ratio ordering: pass.")

lo = root(pi)-root(pi-2*g)
lo = lo*lo/4
hi = (2-g)/2
check(mu/2 < 2*lo and lo < q(".12") < b1 < m0 < hi)
check(2*hi < 1+mu/2 and 1+K*root(q(".12")) < pi/2)
for m, n in ((q(1,20), q(1,10)), (q(1,200), q(1,20))):
    check(root(pi)*(root(m)+root(n)) < 1)
print("Symmetric endpoints, adjacent placements and two four-phase rays: pass.")
