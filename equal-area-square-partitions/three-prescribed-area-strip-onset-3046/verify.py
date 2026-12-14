#!/usr/bin/env python3
"""Exact interval and scalar certificates for the three-label onset (3046).

No floating point; no classification is inferred from point sampling.
The final two samples compare with the unique branch by analytic monotonicity.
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
m0 = 1/K2
T0 = 2-g
W0 = 3*T0/2
check(Q(".9566") < g < Q(".9567"))
check(Q(".407") < m0 < Q(".4071") and 1/pi < m0)
check(Q("1.0433") < T0 < Q("1.0434"))
check(Q("1.565") < W0 < Q("1.566"))
check(K2 < pi and S*m0 < 1 and 2*m0 < T0)
check(4/m0 + 4/T0 < 8*S)
corner = (1+1/root(2))/2
check(corner < 1 and corner*root(pi)*(root(m0)+root(T0/2)) > 2)
check(root(pi*m0) > 1)
print("Trace, weighted junction count, cap fit and corner charges: pass.")

# M(t)=(t-sin(t)cos(t))/(2 sin(t)^2), b=pi/6.
Mb = pi/3 - S/2
M2b = 2*pi/9 - 1/(2*S)
dMb = 4 - 2*pi*S/3
dM2b = (S/2-pi/6)/(3*S/8)
check(Q(".18") < Mb < Q(".182"))
check(M2b < Q(".41") and dMb < Q(".38") and dM2b < Q(".53"))
loss = g-pi/4
check(0 < loss < Q(".172"))

# Rotated three-wall orientation.
check(T0/(W0*W0) < Q(".43") < pi/4)
check(W0*pi/4 + Q(2, 3) > Q("1.895"))
check(1-1/(pi*W0) > Q(".79"))
check(Q(".105")/Q(".79") < Q(".134"))
check(Q(".134")**2 / pi < Q(".006"))
check(m0-Q(".006") > Q(".4"))
check(Q("1.82")*pi/4+T0/Q("1.82") > 2)
z = Q(".11")*Q("1.82")
check(z+Q(".182")*(1+z*z) < Q(".4"))
# I(r) lower bound, using sqrt(1-z^2) >= 1 - z^2 / (1+s)
# when sqrt(1-z^2) >= s on the whole integration piece.
def I_low(pieces):
    left = Q(0)
    out = Q(0)
    for r, s in pieces:
        r, s = Q(r), Q(s)
        check(0 <= left < r < 1 and s > 0 and s*s < 1-r*r)
        out += r-left - (r**3-left**3)/(3*(1+s))
        left = r
    return out


G11 = I_low([(".11", ".86")]) + I_low([
    (".5", ".86"), (".75", ".66"), (".89", ".45")])
check(G11 > Q(".8525") and W0*Q(".8525")+Q(2, 3) > 2)
print("Rotated Y, including pockets and off-center small chamber: pass.")

# Unrotated Y, pockets, imbalance localization.
check(Q(".26")*(1-1/pi) > Q(".172"))
check(Q(".26")**2/pi < Q(".022"))
check(T0-Q(".022")-Q(".41") > Q(".61"))
check(2+Q(".5")/Q(".61") < 3 and pi/6 > Q(".26"))
check(T0-Q(".41") > Q(".63") and 2-pi/4 < Q("1.215"))
check(Q(".76")/S < Q(".44"))


def balance(x):
    return x - Q(".44")*x*x + Q(".18")


check(min(balance(Q(t)) for t in (".63", "1.215")) > Q(".635"))
check(2*m0+g+(Q(".635")-Q(".172"))/2 > 2)
check(T0+Q(".172")/2 < Q("1.13"))
print("Pockets excluded and all eligible stem sums below 1.13.")

# Fixed-T inversion, geometry of all chart competitors, and the high gate.
check(T0-Q(".625")*Q(".41") > Q(".78"))
check(Q(".25")/(3*Q(".78")**2) < Q(".14"))
check(2/S+Q(".5")/(3*Q(".78")) < Q("1.37"))
check(Q("1.5")*Q(".41")+Q(".75")**2*Q(".53")*Q("1.37") < Q("1.03"))
check(Q(".5")+Q(".625")*Q(".53")*Q(".14") < Q(".55"))
for s in (".78", "1.13"):
    x = Q(s)
    check(2*x*(1-x*Q(".38")*Q("1.37")) > Q(".9"))
    check(balance(x) > Q(".69"))
check(Q(".9")-Q(".55")*Q("1.03") > 0)
check(Q(".69")/2 > Q("1.13")-2*Q(".4"))
check(Q("1.13")+Q(".75")/S < W0)
check(2-S < Q(".27") and Q("1.13")*Q(".27") < Q(".5"))
check(Q("1.13")+g-Q(".172")/2 > 2)
print("Fixed-T inverse, embedding and upper endpoint: pass.")

# Enclose the crossover using two rational input points. Evaluate the
# exact expressions with w=tan(delta); alpha=pi/6. This avoids evaluating
# any trigonometric function except atan on [0,1/5].
def witness(x, y):
    x, y = Q(x), Q(y)
    check(Q(".78") < x < Q("1.13") and Q(".5") < y < Q(".75"))
    w = (2*y-1)/(S+2*y*(1-y)/x)
    check(0 < w < Q(1,5))
    delta = atan_small(w)
    co = 1/root(1+w*w)
    si = w*co

    def arc(t, s, h):
        check(0 < s and 0 < h)
        return (t-s*h)/(2*s*s), t/s

    M0, J0 = arc(delta, si, co)
    Mp, Jp = arc(pi/6+delta, (co+S*si)/2, (S*co-si)/2)
    Mm, Jm = arc(pi/6-delta, (co-S*si)/2, (S*co+si)/2)
    A = x*y + y*y*Mp - x*x*M0
    B = x*(1-y)+(1-y)**2*Mm+x*x*M0
    L = x*J0 + y*Jp + (1-y)*Jm
    check(T0 < A+B < Q("1.13") and Q(".4") < B < A)
    return A, B, L


lo, hi = Q("1.580196077"), Q("1.580196078")
check(T0 < (1+lo)*m0 < (1+hi)*m0 < Q("1.13"))
A, B, L = witness(".943189728419", ".624493751176")
check(A > lo*m0 and B > m0 and L < 2)
A, B, L = witness(".943189728539", ".624493751296")
check(A < hi*m0 and B < m0 and L > 2)
print("Strict crossover enclosure: 1.580196077 < chi < 1.580196078.")
