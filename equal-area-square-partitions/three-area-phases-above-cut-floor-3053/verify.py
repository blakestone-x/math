#!/usr/bin/env python3
"""Exact interval and scalar certificates for the three-label phases (3053).

Interval and witness routines adapted from 3046.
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
K = root(K2)
m1 = (2-g)/2
a = 1/pi
half = Q(1, 2)
q = Q
check(q(".9566") < g < q(".9567"))
check(q(".318") < a < q(".319") and q(".407") < m0 < q(".4071"))
check(q(".521") < m1 < q(".522"))
check(S*m0 < 1 and a > 4*m0/9 and K2 < pi)
check((2-g)/4 < a)


def cap_cost(m):
    return 1+K*root(m)


def F_high(v):
    return v**3/(3*root(1-v*v))


check(g-S/2 > q(".09"))
check(F_high(q(".25"))+F_high(q(".75")) < q(".22"))
check(a+q(".09") > 1-root(7)/4)
check(4*K2+4 < 8*S and 12 < 8*S)
corner = (1+1/root(2))/2
for m, n in ((a, a), (a, half), (half, half)):
    s = m+n+g-1
    check(4*s*s/m+2/n < 12)
    check(corner*root(pi)*(root(m)+root(n)) > m+n+g)
for m in (a, half):
    check(corner*root(pi)*(root(m)+root(half)) > cap_cost(m))
check(2*corner*root(pi*half) > 2)
print("Area floors, trial drawings, junction bound and corner alternatives: pass.")

# Scaled arc constants and pocket exclusion.
Mb = pi/3 - S/2
M2b = 2*pi/9 - 1/(2*S)
dMb = 4 - 2*pi*S/3
dM2b = (S/2-pi/6)/(3*S/8)
check(q(".18") < Mb < q(".182"))
check(M2b < q(".41") and dMb < q(".38") and dM2b < q(".53"))
loss = g-pi/4
check(0 < loss < q(".172") and pi/4 > q(2, 3))
check(q(".19")-q(".19")**2/pi > q(".172"))
check(q(".19")**2/pi < q(".012"))
check(2*a-q(".012")-q(".41") > q(".214"))
check(2+half/q(".214") < 7)
check(q(".1")+q(".182")*(q(".1")**2+1) < a-q(".012"))
check(pi/14 > q(".19"))
print("Support and quarter pressure bounds: pass.")

# Long orientation, with a separate near-square tangent argument.
check(2*a < 1 and 1-a-q(".09") < q(".592"))
check(1-2*root(q(".09")*a) < q(".662"))
check(q(".662")*q(".32")+q(".182")*(q(".32")**2+q(".662")**2) < a)
check((g-q(2, 3))/loss > q("1.68"))
w = q("1.14")
check(q(".68")*w*w-q(".4")*w-q(".4096") > 0 and 2*q(".68")*w > q(".4"))
check(1-q(".64")/w < q(".44"))
check(q(".44")/(S+(1-q(".44")**2)/(2*q(".592"))) < q(".19"))
check((S/2-q(".592"))*(1-q(".19")**2/2)-q(".22")*q(".19") > q(".226"))
check(q(2, 3)+g < q("1.624") and q(".226")/q("1.624") > (w*w-1)/(w*w+1))
print("Long orientation: height obstruction and strict anisotropic shortening pass.")

# Localization; all endpoint comparisons are for explicit concave quadratics
# or concave polynomials on the relevant closed interval.
def h(x):
    return x-q(".44")*x*x+q(".18")


def lower_x(d, t):
    return q(".636")+d*t-(1+t*t)*(q(".182")+q(".307")*t)/2


check(2-g+q(".172") < q("1.216"))
check(q(".76")/S < q(".44") and q(".53")/S < q(".307"))
for x0, d in ((".226", ".38"), (".527", ".584"), (".718", ".671")):
    check(min(h(q(x0)), h(q("1.216"))) > q(d))
check(min(lower_x(q(".38"), t) for t in (half, 1)) >= q(".527"))
check(min(lower_x(q(".584"), t) for t in (half, 1)) > q(".718"))
check(q(".671") > 2*q(".172") and q(".671")/2-q(".172")/4 == q(".2925"))
check(K/(2*root(q(".318"))) < q("1.39"))
check(cap_cost(q(".318"))-q(".636")-g < q(".292"))
print("Stem asymmetry excluded at and above t=1/2: pass.")

# Inverse chart and geometry.
check(q(".182")+q(".307")/2 < q(".336"))
check(q(".636")-q(".75")**2*q(".336")-q(".25")**2*q(".182") > q(".435"))
check(2-g+q(".043") < q("1.087"))
check(q(".25")/(3*q(".435")**2) < q(".441"))
check(2/S+half/(3*q(".435")) < q("1.54"))
check(q("1.5")*q(".336")+q(".75")**2*q(".53")*q("1.54") < q(".964"))
check(half+q(".625")*q(".53")*q(".441") < q(".647"))
for x in (q(".435"), q("1.087")):
    check(2*x*(1-x*q(".38")*q("1.54")) > q(".646"))
check(q(".646") > q(".647")*q(".964"))
check(q("1.087")*(2-S) < half and (pi/6+half/S)/2 < q(".407"))
check(q(".407")/(1-q(".407")**2/2) < q(".45"))
check(-q(".09")+q(".75")*q(".45") < a)
print("Enlarged inverse Jacobian and physical embedding: pass.")

# Branch derivative signs, prior intersection and explicit three-phase ray.
for m, e, f in ((a, ".726", "1.231"), (q(".39"), ".82", "1.21")):
    check(cap_cost(m)-g-q(".201") > q(e))
    check(1+q(".375")/(S*q(e)+q(".375")) < q(f))
check(q("1.231") < K/(2*root(q(".39"))) and q("1.21") < K2/2)
check(q(2, 3)+q(23, 24) == q(13, 8) > q("1.39"))
check(q(2, 3)+g < cap_cost(a))
check(5*a < q(7, 4) < q(39, 20) < 2 < 5*m0)
check(q(7, 4)*q(11, 20) == q(77, 80))
check(q(39, 20)*q(11, 20) == q(429, 400))
check(q(77, 80)+g < cap_cost(q(7, 20)))
check(q(429, 400)+g-q(".043") > cap_cost(q(39, 100)))
check(q("1.580196078") < q(7, 4) < q("1.956343341"))
print("Phase slopes, square regime and (4,7,9)/20 ray: pass.")

# As in 3046, enclose the boundary by rational junction data. Both
# the target pairs and the constructed comparison pairs are in (16).
def check_pair(m, n):
    check(q(".318") < m < n and m < m0)
    check(m+n < cap_cost(m)-g+q(".043"))


def witness(x, y):
    x, y = Q(x), Q(y)
    check(q(".435") < x < q("1.087") and Q(".5") < y < Q(".75"))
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
    check_pair(B, A)
    return A, B, L


lo, hi = q("1.956343341"), q("1.956343342")
for s in (lo, hi):
    check_pair(a, s*a)
A, B, L = witness(".820262298809", ".669557314371")
check(A > lo*a and B > a and L < cap_cost(a))
A, B, L = witness(".820262298989", ".669557314528")
check(A < hi*a and B < a and L > cap_cost(a))
print("Strict low-mass ratio bracket: 1.956343341 < R(1/pi) < 1.956343342.")
