#!/usr/bin/env python3
"""Exact interval and scalar certificates for the three-label connectedness (3074).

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
    check(0 <= x.lo <= x.hi <= Q(1, 5))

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
m0 = Q(3, 20)
half = Q(1, 2)
check(m0 < a < half)
check(4*K2+4 < 8*S and 12 < 8*S)
check((a-m0)/m0 < Q(64,25))
check(1/a > 3)


def F_lower(x):
    return x**3/3


def F_upper(x):
    return F_lower(x)/root(1-x*x)


u, v = Q(1, 4), Q(3, 4)
check(g-S/2 > Q(".09"))
check(F_upper(u)+F_upper(v) < Q(".22") < 2*m0)
check(Q(1,3)+Q(".09") > 1-root(7)/4)
check(3*F_upper(u)/4-F_lower(v)/4 < -Q(".03"))
check((half-3*m0)/4 == Q(".0125") < Q(".03"))
print("Trial geometry, height bracketing, large-second and small-sum guards: pass.")

# Two pressure regions. In the first, use the larger comparison
# over the closed triangle; it need not attain its extrema in S > 1/pi.
check(2*(2*m0+g)-2 > 0)
for m, n in ((m0, m0), (m0, a), (a, a)):
    F = 2*(m+n+g)-1-root(pi*n)
    check(F > 0 and F*F/m+2*pi < 12)
for m, n in ((m0, a), (a, a), (m0, half), (half, half)):
    F = m+n+g-1
    check(F > 0 and 4*F*F/m+2/n < 8*S)
print("All three triangle and four trapezoid vertices pass strictly.")

projection = K-(1-1/root(2))*root(pi)
check(projection > 0 and projection*root(m0) < root(2)-1)
print("All-four-wall projection beats the cap budget at m=3/20.")

# Formal coefficients of (7), with a = p_A-p_B, b = p_A-p_C, d=b-a.
# For d*b*F the cos coefficient is (d+b)/2 and the sin coefficient
# is sqrt(3)*(b-d)/2. For d*a*G they are -sqrt(3)*a/2 and d+a/2.
# Represent linear forms by coefficient pairs in (a,b), removing sqrt(3)
# from the off-diagonal terms.
def add(x, y):
    return tuple(i+j for i, j in zip(x, y))


def mul(s, x):
    return tuple(s*i for i in x)


A, B = (1, 0), (0, 1)
d = add(B, mul(-1, A))
diag = (-half, 1)
off = (half, 0)
check(mul(half, add(d, B)) == diag)
check(mul(half, add(B, mul(-1, d))) == off)
check(mul(-half, A) == mul(-1, off))
check(add(d, mul(half, A)) == diag)
# Squared column norm, coefficients of a^2, ab, b^2.
check((diag[0]**2+3*off[0]**2, 2*diag[0]*diag[1], diag[1]**2) == (1, -1, 1))
check(pi/6 < 1/S and pi/(2*S) > half and Q(1, 3) < root(2)-1)
print("Common-circle matrix identity and reflection comparison: pass.")
