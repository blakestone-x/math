"""Exact certificate for the extra finite-walk degree profile.

All comparisons use rational interval arithmetic. The phase X is enclosed
in [A, B] by range_certificate.py.
"""
from fractions import Fraction as Q
from functools import cache

from degree_envelope import profile
from range_certificate import A, B, cells


class Interval:
    def __init__(self, lo, hi=None):
        self.lo, self.hi = Q(lo), Q(lo if hi is None else hi)
        assert self.lo <= self.hi

    def __add__(self, other):
        y = interval(other)
        return Interval(self.lo+y.lo, self.hi+y.hi)

    __radd__ = __add__

    def __neg__(self):
        return Interval(-self.hi, -self.lo)

    def __sub__(self, other):
        return self+(-other)

    def __rsub__(self, other):
        return -self+other

    def __mul__(self, other):
        y = interval(other)
        vals = [x*t for x in (self.lo, self.hi) for t in (y.lo, y.hi)]
        return Interval(min(vals), max(vals))

    __rmul__ = __mul__

    def __truediv__(self, other):
        y = interval(other)
        assert y.lo > 0
        return self*Interval(1/y.hi, 1/y.lo)

    def __rtruediv__(self, other):
        return interval(other)/self


def interval(x):
    return x if isinstance(x, Interval) else Interval(x)


def both(error):
    return Interval(-error, error)


X = Interval(A, B)
Y = 90-X
THETA = Q(6056, 10000)
COEFF = dict(cells())[87]
# Exact arithmetic mean on this cell, verified by degree_envelope.py.
COEFF[9, 13] = tuple((v+w)/2 for v, w in zip(COEFF[6, 13], COEFF[12, 13]))


def delta(theta, v):
    """Integral of the centered rounding error over [0,v]."""
    t = interval(v)-(1-theta)
    return Interval(max(0, t.lo), max(0, t.hi))-theta*v


def slots(theta):
    """Mass and integrated error of each unit interval of base positions."""
    t = 1-Y/X

    def cumulative(i):
        if i <= 2:
            return i/X, delta(theta, t+i/X)-delta(theta, t)
        a = 2*(i-Y)/X
        return Y/X+a, -delta(theta, t)+delta(theta, a)

    result = []
    for i in range(45):
        x, d = cumulative(i)
        y, e = cumulative(i+1)
        result.append((y-x, e-d))
    return result


@cache
def correction(a, theta):
    ds = profile(a, 13)
    q = slots(theta)
    top = Interval(0)
    for d in ds[:-1]:
        u, z = map(sum, zip(*q[:d-1]))
        del q[:d-1]
        top += 3*(1-2*u)*z
        q.append((u, z))
    assert len(q) == ds[-1]
    deep = delta(theta, 1-Y/X)
    # The remaining binary cross term is less than 9/1000 in magnitude.
    assert 24*(90-A)/A**2 < Q(9, 1000)
    return (2*(a+10)-Q(11, 3)+Q(3, 2)*theta*(1-theta)
            +3*deep+both(Q(9, 1000))+top)


def takagi(terms=24):
    u, du = Interval(0), Interval(0)
    for j in range(terms):
        y = 2**j*X
        k = round(y.lo)
        assert k == round(y.hi)
        u += (y-k)*(y-k)/4**j
        du += 2*(y-k)/2**j
    return u+Interval(0, Q(1, 3*4**terms)), du+both(Q(2, 2**terms))


@cache
def slope(a):
    u, du = takagi()
    c, b, v = COEFF[a, 13]
    r = X-87
    S = 2+(1+r)*(1+r)+4*42
    H = c*r*r+b*r+v
    return ((180+2*c*r+b-4*(1+r)-2*du)/X
            -2*(H-2*(S+u))/(X*X))


def score(a, j, residue, shift):
    k = (3, 4, 4)[residue]
    z = k+THETA-Q((2*residue) % 3, 3)
    theta = (THETA-Q(2*j, 3)) % 1
    return (Q(2*j*j, 3)-z*j+Q(8*j, 9)
            +(shift+j)*slope(a)+correction(a, theta))


def check():
    for a in (6, 9, 12):
        v = slope(a)
        print("quartic count", a, "slope", f"{float(v.lo):.8f}", f"{float(v.hi):.8f}")
    for residue in range(3):
        for shift in (Q(-2729, 100), Q(-2629, 100)):
            base = score(9, 0, residue, shift)
            margins = [(score(a, j, residue, shift).lo-base.hi, a, j)
                       for j in range(-25, 26) for a in (6, 9, 12)
                       if (a, j) != (9, 0)]
            gap = min(margins)[0]
            print("residue", residue, "shift", shift, "scaled lower margin >",
                  f"{(gap*1000000//1)/1000000:.6f}")
            assert gap > Q(1, 50)
    print("All comparison margins exceed 1/50.")


if __name__ == "__main__":
    check()
