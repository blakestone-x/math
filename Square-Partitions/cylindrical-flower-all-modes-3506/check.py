"""Exact rational bounds for the cylindrical flower at N=7, p=0, Vp=1.
Python 3 standard library only. No floating point and no root-finder.
"""
from fractions import Fraction as Q
from math import factorial


def check(b):
    if not b:
        raise ArithmeticError("bound failed")


grid = 10**28


def floor(x):
    return Q((x*grid)//1, grid)


class I:
    """Closed intervals, rounded out at every operation."""
    def __init__(self, a, b=None):
        b = a if b is None else b
        self.lo, self.hi = floor(Q(a)), -floor(-Q(b))
        check(self.lo <= self.hi)

    def __add__(self, y):
        y = iv(y)
        return I(self.lo+y.lo, self.hi+y.hi)

    __radd__ = __add__

    def __neg__(self):
        return I(-self.hi, -self.lo)

    def __sub__(self, y):
        return self+(-iv(y))

    def __rsub__(self, y):
        return iv(y)+(-self)

    def __mul__(self, y):
        y = iv(y)
        z = [x*w for x in (self.lo, self.hi) for w in (y.lo, y.hi)]
        return I(min(z), max(z))

    __rmul__ = __mul__

    def inv(self):
        check(self.lo > 0)
        return I(1/self.hi, 1/self.lo)

    def __truediv__(self, y):
        return self*iv(y).inv()

    def __rtruediv__(self, y):
        return iv(y)*self.inv()


def iv(x):
    return x if isinstance(x, I) else I(x)


def sq(x):
    return x*x


def arctan_reciprocal(n):
    def term(j):
        return Q((-1)**j, (2*j+1)*n**(2*j+1))
    a = sum(term(j) for j in range(22))
    return I(a, a+term(22))


# tan(4 atan(1/5)-atan(1/239))=1 and the angle lies in (0,pi/2).
pi = 16*arctan_reciprocal(5) - 4*arctan_reciprocal(239)
rt = I('1.73205080756887729352744634', '1.73205080756887729352744635')
check(rt.lo**2 < 3 < rt.hi**2)
c = 1/rt


def series(x, j):
    # C(x) or S(x), j=0 or 1; terms x^a/(2a+j)!.
    check(j in (0, 1) and x.lo >= -4 and x.hi <= 4)
    h = I(0)
    for a in range(12, -1, -1):
        h = h*x + Q(1, factorial(2*a+j))
    # The absolute ratio from a=13 on is <1/2.
    err = Q(2*4**13, factorial(26))
    return h + I(-err, err)


def C(x):
    return series(x, 0)


def S(x):
    return series(x, 1)


# Auxiliary bound used for the derivative estimate in the paper.
x0 = I('1.92')
check((x0*S(sq(x0))).hi < Q('3.4'))
a = pi/7
h = pi/6
m = (1+C(-sq(a)))/2
unit = pi/3+rt/2
q = c*C(-sq(a))/(a*S(-sq(a)))
Vc = 7*(a-h+rt*(q-1)/4)/unit
check(Q('0.041409') < Vc.lo <= Vc.hi < Q('0.041410'))


def matrix(zeta, mode):
    t = sq(zeta)-1
    check(t.lo > 0)

    def arc(x):
        y = t*sq(x)
        A = c+t*x*S(y)/C(y)
        B = c+C(y)/(x*S(y))
        return A*B/(2*((1-mode)*A+mode*B))-2*c

    y = 3*sq(zeta)
    off = 1/(rt*S(y))
    diag = C(y)*off
    u, v = diag+arc(h-a), diag+arc(h+a)
    return u, v, u*v-sq(off)


def bound(label, mode, zl, zh, hl, hh):
    l, r = I(zl), I(zh)
    check(1 < l.lo <= l.hi < r.lo <= r.hi < Q('1.103'))
    u, v, dl = matrix(l, mode)
    check(dl.hi < -Q(1, 10**10))
    u, v, dh = matrix(r, mode)
    check(min(u.lo, v.lo, dh.lo) > Q(1, 10**10))
    # H^3 = pi^2 / ((pi/3+sqrt(3)/2)*zeta^2).
    H3 = sq(pi)/(unit*sq(I(l.lo, r.hi)))
    check(Q(hl)**3 < H3.lo <= H3.hi < Q(hh)**3)
    print(label + ': ' + zl + ' < zeta < ' + zh + '; ' + hl + ' < H < ' + hh)


print('N=7; p=0; Vp=1; 0.041409 < Vc < 0.041410')
bound('admissible', m, '1.0933074', '1.0933075', '1.628107', '1.628109')
bound('formal alternating', I(1), '1.1012256', '1.1012257', '1.620293', '1.620295')
