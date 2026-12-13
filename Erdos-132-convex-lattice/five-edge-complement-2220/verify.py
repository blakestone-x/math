"""Dyadic analytic cover for the seam four-charge test. No libraries beyond Python."""
from math import isqrt
from collections import Counter

S = 1 << 40
class I:
    # Endpoints in units 1/S.
    def __init__(self, a, b):
        assert type(a) == type(b) == int and a <= b
        self.a, self.b = a, b
    def __neg__(self):
        return I(-self.b, -self.a)
    def __add__(self, other):
        y = lift(other)
        return I(self.a + y.a, self.b + y.b)
    __radd__ = __add__
    def __sub__(self, other):
        return self + (-other)
    def __rsub__(self, other):
        return other + (-self)
    def __mul__(self, other):
        y = lift(other)
        t = [u*v for u in (self.a,self.b) for v in (y.a,y.b)]
        return I(min(t)//S, -((-max(t))//S))
    __rmul__ = __mul__
    def __truediv__(self, other):
        y = lift(other)
        assert y.a > 0
        t = [(a*S,b) for a in (self.a,self.b) for b in (y.a,y.b)]
        return I(min(a//b for a,b in t), -min(-a//b for a,b in t))
    def sq(self):
        r = self*self
        return I(max(0,r.a), r.b)
    def sqrt(self):
        assert self.b >= 0
        return I(isqrt(max(0,self.a)*S), isqrt(self.b*S)+1)
    def halves(self):
        m = (self.a+self.b)//2
        assert self.a < m < self.b
        return I(self.a,m), I(m,self.b)
def lift(x):
    if type(x) == int:
        return I(x*S, x*S)
    assert type(x) is I
    return x

def test(b,z,case):
    p = 2*b*z
    if 5*p.a > 3*S:
        return 'p'
    A = (1-b.sq()/4).sqrt()
    H = (1+p-b.sq()/4).sqrt()
    u = (1-(b/2-z).sq()).sqrt()
    cos_theta = ((b/2+z)*b/2 - u*H)/(1+p)
    sin_theta = ((b/2+z)*H + u*b/2)/(1+p)
    k = 1-2*b*sin_theta/(A+H)
    d2 = 1-k*p
    if (2*b.sq()*(1-cos_theta)).a > S:
        return 'TQ'
    tq2=2*b.sq()*(1-cos_theta)
    if tq2.a > d2.b and tq2.b < S: return 'tq2'
    if k.b <= 0:
        return 'k'
    if k.a <= 0 or k.b>S:
        return
    nu = k if case else lift(0)
    if ((2+nu)*z).sq().a > S:
        return 'UN'
    v2 = 1-b.sq()/4+(1-nu)*b*z-((1+nu)*z).sq()
    if v2.b < 0:
        return 'height'
    if v2.a <= 0:
        return
    v = v2.sqrt()
    l = (z-b)/(A+u)
    un2=((2+nu)*z).sq()+(u-v).sq()
    if un2.a > S or un2.b<S and un2.a>d2.b: return 'actualUN'
    r = ((1+nu)*z-b*(1-nu)/(1+nu))/(A+v)
    B = A + l*b*(k-lift(1)/2)
    C = k*(p-b.sq()*(1-k))
    a = 1+l.sq()
    if (a-2*B+C).b >= 0:
        return
    disc = B.sq()-a*C
    if disc.a <= 0:
        return
    L = B + disc.sqrt()
    if L.a <= 0:
        return
    Y = k*(2*z-b*(1-k))/L
    q = 1-k+(l+r)*Y
    if case:
        if q.b < (k/(1+k)).a:
            return 'below'
        if q.a>(k/(1+k)).b and q.b<(2*k/(1+k)).a: return 'between'
    else:
        if q.b >= k.a:
            return
        if q.a > 0:
            return 'between'
        # For 0<z<b: 1-k >= b^2 u/((1+p)(A+H))
        # plus the first sin_theta term >= b^2 H/((1+p)(A+H)).
        # If Y>0, subtract at most 4k*z*(b-z)/((A+u)*L).
        if (u+H).a * ((A+u)*L).a > k.b * ((1+p)*(A+H)).b:
            return 'lower-bound'

def cover(b,z,case,depth=0):
    out = test(b,z,case)
    if out:
        stats[out] += 1
        return depth
    assert depth<30, (b.a/S,b.b/S,z.a/S,z.b/S,case)
    if b.b-b.a >= z.b-z.a:
        return max(cover(c,z,case,depth+1) for c in b.halves())
    return max(cover(b,c,case,depth+1) for c in z.halves())

if __name__ == '__main__':
    assert __debug__
    for case in (0,1):
        stats = Counter()
        depth = cover(I(0,S),I(0,S//2),case)
        print('case', case, 'depth', depth, 'leaves', sum(stats.values()), sorted(stats.items()))

