"""Exact rational enclosures for Fermi moments, with no quadrature or external packages."""

from dataclasses import dataclass
from fractions import Fraction as F
from functools import lru_cache
from math import factorial

if not __debug__:
    raise RuntimeError("Use Python without -O so the certificate is checked.")

S = 10**42


def up(a, b):
    return -((-a)//b)


@dataclass(frozen=True)
class Box:
    lo: F
    hi: F

    def __post_init__(self):
        assert self.lo <= self.hi

    def __add__(self, x):
        x = box(x)
        return Box(self.lo+x.lo, self.hi+x.hi)

    def __neg__(self):
        return Box(-self.hi, -self.lo)

    def __sub__(self, x):
        return self + (-box(x))

    def __rsub__(self, x):
        return box(x) + (-self)

    def __mul__(self, x):
        x = box(x)
        p = [a*b for a in (self.lo, self.hi) for b in (x.lo, x.hi)]
        return Box(min(p), max(p))

    __rmul__ = __mul__
    __radd__ = __add__

    def reciprocal(self):
        assert not self.lo <= 0 <= self.hi
        return Box(1/self.hi, 1/self.lo)

    def __truediv__(self, x):
        return self * box(x).reciprocal()

    def __rtruediv__(self, x):
        return self.reciprocal() * x

    def inside(self, a, b):
        assert F(a) < self.lo <= self.hi < F(b), (a,b,self.brief())
        return self

    def brief(self):
        # For display only. Every test uses the exact rational endpoints.
        return f"{float(self.lo):.12f}"


def box(x):
    if isinstance(x, Box):
        return x
    assert type(x) in (int, str, F)
    return Box(F(x), F(x))


def atan(x, n):
    return sum(F((-1)**k, (2*k+1)*x**(2*k+1)) for k in range(n))


pi = Box(16*atan(5,32)-4*atan(239,33),16*atan(5,33)-4*atan(239,32))
C = pi*pi/6


@lru_cache(None)
def positive(z):
    """For 0 <= z <= 64 enclose F(z), log(1+exp(-z)), and -Li2(-exp(-z))."""
    assert 0 <= z <= 64
    x = F(z,64)
    s = u = F(1)
    for n in range(1,40):
        u *= x/n
        s += u
    a = (s*S).__floor__()
    b = ((s+F(2,factorial(40)))*S).__ceil__()
    for _ in range(6):
        a, b = a*a//S, up(b*b,S)
    q0, q1 = S*S//(S+b), up(S*S,S+a)
    assert 0 <= q0 <= q1 <= S//2
    lo = hi = S
    l0 = l1 = d0 = d1 = 0
    for n in range(1,141):
        lo, hi = lo*q0//S, up(hi*q1,S)
        l0 += lo//n
        l1 += up(hi,n)
        d0 += lo//(n*n)
        d1 += up(hi,n*n)
    L = Box(F(l0,S), F(l1,S)+F(1,2**140))
    D = Box(F(d0,S), F(d1,S)+F(1,2**140))
    return Box(F(q0,S),F(q1,S)), L, D+L*L/2


@lru_cache(None)
def primitive(z):
    _, L, D = positive(abs(z))
    A, B = -L, -abs(z)*L-D
    if z < 0:
        A, B = A+z, z*z/2-C-B
    return A,B


@lru_cache(None)
def integrated(a,b,l,r):
    assert b > 0 and r > l
    A0,B0 = primitive(a+b*l)
    A1,B1 = primitive(a+b*r)
    J = (A1-A0)/b
    X = ((B1-B0)/b-a*J)/b
    return J,X


def moments(states, pair, l, r):
    i,j = pair
    u = integrated(*states[i], F(l), F(r))
    v = integrated(*states[j], F(l), F(r))
    return tuple(a-b for a,b in zip(u,v))


def weights(c, d, target):
    I,X = target
    det = c[0]*d[1]-d[0]*c[1]
    a = (I*d[1]-X*d[0])/det
    b = (X*c[0]-I*c[1])/det
    a.inside(0,1)
    b.inside(0,1)
    for j, y in enumerate(target):
        mismatch = a*c[j]+b*d[j]-y
        assert mismatch.lo <= 0 <= mismatch.hi
    return a,b


@lru_cache(None)
def benchmark():
    def derivative(z):
        q,L,_ = positive(z)
        return L-z*q
    l,r = F("1.14455444"),F("1.14455445")
    assert derivative(l).lo > 0 > derivative(r).hi
    for _ in range(70):
        z = (l+r)/2
        slope = derivative(z)
        if slope.lo > 0:
            l = z
        else:
            assert slope.hi < 0
            r = z
    _,Ll,Dl = positive(l)
    _,Lr,Dr = positive(r)
    P = Box(l*Lr.lo,r*Ll.hi)
    Q = 2*P + 3*Box(Dr.lo,Dl.hi)
    P.inside(".31634670",".31634672")
    Q.inside("1.52092505","1.52092508")
    (P/Q).inside(".2079962",".2079963")
    return P,Q


if __name__ == "__main__":
    print("P*, Q*", *(x.brief() for x in benchmark()))
