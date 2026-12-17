"""Rational outward-interval proof for the standard-chain transverse-mode bound."""
from fractions import Fraction as F
from math import isqrt

if not __debug__:
    raise RuntimeError("Run with assertions enabled.")

Q = 10**24

class I:
    def __init__(self, lo, hi=None):
        self.lo = lo
        self.hi = lo if hi is None else hi
        assert self.lo <= self.hi

    @staticmethod
    def make(a):
        if isinstance(a, I):
            return a
        if isinstance(a, int):
            return I(a * Q)
        assert isinstance(a, F)
        v = a.numerator * Q
        return I(v // a.denominator, -(-v // a.denominator))

    def __neg__(a):
        return I(-a.hi, -a.lo)

    def __add__(a, b):
        b = I.make(b)
        return I(a.lo + b.lo, a.hi + b.hi)

    __radd__ = __add__

    def __sub__(a, b):
        return a + (-b)

    def __rsub__(a, b):
        return (-a) + b

    def __mul__(a, b):
        if isinstance(b, int):
            return I(a.lo * b, a.hi * b) if b >= 0 else (-a) * (-b)
        b = I.make(b)
        p = a.lo*b.lo, a.lo*b.hi, a.hi*b.lo, a.hi*b.hi
        return I(min(p)//Q, -(-max(p)//Q))

    __rmul__ = __mul__

    def __truediv__(a, b):
        b = I.make(b)
        assert b.lo > 0
        return a * I(Q*Q//b.hi, -(-Q*Q//b.lo))

    def sqrt(a):
        assert a.lo >= 0
        return I(isqrt(a.lo*Q), isqrt(a.hi*Q)+1)


def atan_one(q):
    assert 0 <= 5*q <= 3*Q
    # Horner evaluation of sum from j=0 through 37; next term positive.
    w = I(q) * I(q)
    v = I(0)
    for j in range(37, -1, -1):
        v = I.make(F(1, 2*j+1)) - w*v
    return I(q)*v + I(0, 10**7)


assert 3**77 * 10**17 < 77 * 5**77

def atan(a):
    return I(atan_one(a.lo).lo, atan_one(a.hi).hi)


s = I.make(3).sqrt()
beta = (16*atan(I.make(1)/5)-4*atan(I.make(1)/239))/6
assert 0 < beta.lo and 2*beta.hi*20 < 21*Q

N = 30
a = [F(0), F(1,3)]
for n in range(2,N+1):
    a.append(sum(a[j]*a[n-j] for j in range(1,n))/(2*n+1))

# M(u)/u, M'(u), and [J(u)-1]/u^2 in decreasing powers of u^2.
coeff = [[I.make(c) for c in p] for p in (
    [n*a[n] for n in range(N,0,-1)],
    [n*(2*n-1)*a[n] for n in range(N,0,-1)],
    [(1-F(2,4**n))*a[n] for n in range(N,0,-1)])]
assert 4*(N+1)**2*F(147,400)**(N+1) < F(1,10**9)
tail = I(0, Q//10**9)

def values(u):
    u = I(max(0,u.lo),min(21*Q//20,u.hi))
    w = u*u
    def poly(cs):
        l = h = 0
        for c in cs:
            l = l*w.lo//Q + c.lo
            h = -(-h*w.hi//Q) + c.hi
        return I(l,h)
    M, Mp, J = map(poly, coeff)
    return u*M + tail, Mp + tail, 1+w*J + tail


def ok(x,y):
    z, t = 1-y, 2*y-1
    g = 2*y*z
    h = s*x+g
    # delta increases with x,y: use endpoint pairs to control its range.
    def argument(x0,y0):
        X,Y = I(x0),I(y0)
        return (2*Y-1)*X/(s*X+2*Y*(1-Y))
    u = I(argument(x.lo,y.lo).lo, argument(x.hi,y.hi).hi)
    delta = atan(u)
    a, b, j = values(delta)
    l, p, jm = values(beta-delta)
    m = x*z+z*z*l+x*x*a
    if 16*m.hi < Q:
        return True
    r, q, jn = values(beta+delta)

    R = h*h+t*t*x*x
    dx = t*g/R
    dy = 2*x*(s*x+1-g)/R
    k = x*x*b-z*z*p
    u = y*y*q-x*x*b
    mx = z+2*x*a+k*dx
    my = -x-2*z*l+k*dy
    nx = y-2*x*a+u*dx
    ny = x+2*y*r+u*dy
    d = mx*ny-my*nx
    if d.lo <= 0:
        return False

    # Rows of R^(3/2)*D(p_m,p_n)/D(x,y).
    c = -t*y*(2*(1+y)*x+s*g)
    e =  t*z*(2*(1+z)*x+s*g)
    L = 2*t*(h-x*x)
    f = R+L*(s*x+y)
    i = -R+L*(s*x+z)
    r3 = R*R.sqrt()
    detp = c*i-e*f
    am = 2*(c*ny-f*nx)
    an = 2*(-e*my+i*mx)
    # Either mixed-derivative formula is exact.
    b1 = 2*(-c*my+f*mx)
    b2 = 2*(e*ny-i*nx)
    ab = I(max(b1.lo,b2.lo),min(b1.hi,b2.hi))

    u,v,w = 2*z*jm, 2*y*jn, 2*x*j
    trace = (u+w)*am+(v+w)*an-2*w*ab
    detS = u*v+(u+v)*w
    bound = I.make(F(39,2))
    z1 = bound*d*r3
    return ((2*z1+trace).lo > 0 and
            (bound*r3*(z1+trace)+4*detS*detp).lo > 0)


def audit(x,y,h=0):
    assert h < 32
    if ok(x,y):
        return 1,h,(x.hi-x.lo)*(y.hi-y.lo)
    if x.hi-x.lo > y.hi-y.lo:
        q = (x.lo+x.hi)//2
        a,b,r = audit(I(x.lo,q),y,h+1)
        c,d,s = audit(I(q,x.hi),y,h+1)
    else:
        q = (y.lo+y.hi)//2
        a,b,r = audit(x,I(y.lo,q),h+1)
        c,d,s = audit(x,I(q,y.hi),h+1)
    return a+c,max(b,d),r+s

count,depth,area = audit(I(Q//32,Q//2),I(Q//2,31*Q//32))
assert area == (15*Q//32)**2
print("PASS:",count,"rectangles, maximum depth",depth)
