#!/usr/bin/env python3
"""Exact-rational enclosures for the endpoint guards in theorem.md.

Python 3.8+, standard library only.  The geometry and reduction to endpoints
are mathematical arguments, not assertions of a numerical optimizer.
"""
from fractions import Fraction as F
from math import isqrt

class I:
    def __init__(self, lo, hi=None):
        self.lo = F(lo)
        self.hi = F(lo if hi is None else hi)
        assert self.lo <= self.hi

    def __add__(self, b):
        b = i(b)
        return I(self.lo+b.lo, self.hi+b.hi)

    __radd__ = __add__

    def __neg__(self):
        return I(-self.hi, -self.lo)

    def __sub__(self, b):
        return self + (-i(b))

    def __rsub__(self, b):
        return i(b) - self

    def __mul__(self, b):
        b = i(b)
        xs = [x*y for x in (self.lo, self.hi) for y in (b.lo, b.hi)]
        return I(min(xs), max(xs))

    __rmul__ = __mul__

    def __truediv__(self, b):
        b = i(b)
        assert b.lo > 0
        return self * I(1/b.hi, 1/b.lo)

    def __rtruediv__(self, b):
        return i(b) / self

    def min1(self):
        return I(min(1, self.lo), min(1, self.hi))

def i(x):
    return x if isinstance(x, I) else I(x)

def sqrt(x):
    x = i(x)
    assert x.lo >= 0
    if x.hi == 0:
        return I(0)
    scale = 10**24
    return I(F(isqrt(int(x.lo * scale**2)), scale),
             F(isqrt(int(x.hi * scale**2))+1, scale))

def atan_inv(n):
    # Alternating series at 1/n; 20 terms end with a negative term.
    s = sum(F((-1)**k, (2*k+1)*n**(2*k+1)) for k in range(20))
    return I(s, s + F(1, 41*n**41))

# Machin identity follows from the tangent addition law and 0<4 atan(1/5)<pi/2.
pi = 16*atan_inv(5) - 4*atan_inv(239)
C = pi/6 + sqrt(3)/4
a0 = 1-C/2
kappa = 2*sqrt(pi/3-sqrt(3)/4)
H0 = 3*a0
eps = F("0.001")
assert F("1.565082783764") < H0.lo <= H0.hi < F("1.565082783765")
assert (1/pi).lo > (1-C).hi and (1/pi).hi < F(1,3)
assert C.lo > F(2,3) and C.hi < 1
assert kappa.hi < sqrt(pi).lo
assert (1-4*(1-pi/4)*(1+eps)**2).lo > F(".13")
assert (sqrt(pi)/3-F(3,2)*sqrt(".11")).lo > F(".09")
# Max (1+2d)(.87-d) over d real, by completing the square.
assert F("1.37")**2 / 2 < F(".94")
assert F(".501") < (3*sqrt(1-F(".501")**2)).lo

margins = {}
def guard(name, x, required):
    value = i(x).lo
    assert value > F(required), (name, value, required)
    margins[name] = min(value, margins.get(name, value))

for low, high, D in [(1/pi, I(".4"), F(".05")),
                     (I(".4"), a0, F(".11"))]:
    for a in (low, high):
        s, M = sqrt(pi*a), 2*a+C
        B = 2*M-1-2*s
        fD = sqrt(pi*(a-D)) + sqrt(pi*D) - s
        guard(".45-B", F(".45")-B, ".01")
        guard("dispersed", (sqrt(2)-1)*s-B, ".09")
        guard("satellite", fD-B, ".005")
        guard("half-area", a/2-D, 0)
        for delta in (0, D):
            t = sqrt(pi*(a-delta))
            p, r = t.min1(), sqrt(pi*delta)/3
            guard("two spans", 1+kappa*sqrt(a-delta)+r-M, ".13")
            guard("two cuts", p+t+r-M, ".19")
            guard("cornerless", (1+sqrt(2))*t+p+2*r-2*M, ".09")
            guard("arm cost", F(".87")-(M-t), ".007")

print("Certified H0: 1.565082783764 < H0 < 1.565082783765")
print("Minimum corner bounds, rounded down in millionths:")
for name, x in margins.items():
    print("%-12s >= %d/1000000" % (name, int(10**6*x)))
print("PASS: two parameter rectangles, eight corners, exact rational intervals.")
