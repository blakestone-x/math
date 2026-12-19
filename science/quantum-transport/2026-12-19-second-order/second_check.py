"""Rigorous tangent certificates for the four branches in second-order.md.

All internal arithmetic is rational. No floating-point or transcendental
library evaluation enters any bound. Requires Python 3.9 or later.
"""
from dataclasses import dataclass
from fractions import Fraction as Q
from math import isqrt
if not __debug__:
    raise RuntimeError("Enable assertions")

SCALE = 10**45


def low(q):
    return Q((SCALE*q)//1, SCALE)


def high(q):
    return -low(-q)


@dataclass(frozen=True)
class I:
    lo: Q
    hi: Q

    def __post_init__(self):
        assert self.lo <= self.hi

    def __neg__(self):
        return I(-self.hi,-self.lo)

    def __add__(self, b):
        b = box(b)
        return I(self.lo+b.lo, self.hi+b.hi)

    __radd__ = __add__

    def __sub__(self, b):
        return self+(-b)

    def __rsub__(self, b):
        return (-self)+b

    def __mul__(self, b):
        b = box(b)
        p = [x*y for x in (self.lo,self.hi) for y in (b.lo,b.hi)]
        return I(min(p),max(p))

    __rmul__ = __mul__

    def inv(self):
        assert self.lo*self.hi > 0
        return I(Q(1)/self.hi,Q(1)/self.lo)

    def __truediv__(self, b):
        return self*box(b).inv()

    def __rtruediv__(self, b):
        return self.inv()*b


def box(x):
    if isinstance(x,I): return x
    return I(Q(x),Q(x))


def root(x):
    x = box(x)
    assert x.lo > 0
    a = isqrt((SCALE**2*x.lo)//1)
    b = isqrt((SCALE**2*x.hi)//1)+1
    return I(Q(a,SCALE),Q(b,SCALE))


def exp_one(x):
    if x < 0:
        return exp_one(-x).inv()
    # For k >= n+1 the ratio of consecutive terms is <= x/(n+2).
    n = 88
    assert x <= 6
    term = total = Q(1)
    for k in range(1,n+1):
        term *= x/k
        total += term
    tail = term*x/(n+1)/(1-x/(n+2))
    return I(low(total),high(total+tail))


def exp(x):
    x = box(x)
    return I(exp_one(x.lo).lo,exp_one(x.hi).hi)


v = I(Q("3.243637350199474768539099713257606"),
      Q("3.243637350199474768539099713257607"))
# The unique positive maximizer solves (v-3) exp(v)=v+3.
assert ((v.lo-3)*exp(v.lo)-v.lo-3).hi < 0
assert ((v.hi-3)*exp(v.hi)-v.hi-3).lo > 0
g0 = (1-9/(v*v))/4
normalization = 2*root(Q(3,2)*v*g0)


def gradient(f, r):
    val = df = dr = box(0)
    for y,w in ((r+1,box(1)),(r-1,box(1)),(r,root(2))):
        x = (v+f/y)/2
        e, ie = exp(x), exp(-x)
        H, Hp = e+ie, (e-ie)/2
        val += w*y*y*H
        df += w*y*Hp
        dr += w*(2*y*H-f*Hp)
    return val/root(f), (df-val/(2*f))/root(f), dr/root(f)


def verify(left, right, f, r, claim):
    f, r = Q(f), Q(r)
    assert f > 0
    if left is not None: assert r > left
    if right is not None: assert r < right
    val, df, dr = gradient(f,r)
    # The supporting plane at (f,r) is a lower bound on the entire strip.
    # Its f slope is strictly positive, so minimize it at f=0.
    assert df.lo > 0
    if left is None:
        assert dr.hi < 0
        drift = dr*(right-r)
    elif right is None:
        assert dr.lo > 0
        drift = dr*(left-r)
    else:
        d = (dr*(left-r), dr*(right-r))
        drift = I(min(x.lo for x in d),min(x.hi for x in d))
    bound = I((val-df*f+drift).lo,val.hi)*normalization
    assert Q(claim) < bound.lo <= bound.hi < Q(claim)+Q(1,10**11)
    print(f"r in ({left},{right})   {claim} < strip minimum < {claim} + 1e-11")
    return bound


def main():
    a = verify(None,-1,"4.7201765682331914426","-1.5167825769456130079","10.56331502806")
    b = verify(-1,0,"1.547904587828160832","-0.290303162566490029","8.91686369317")
    c = verify(0,1,"0.753179137888937969","0.150006543767153913","13.56056254609")
    d = verify(1,None,"0.9087461995590136897","1.121949148228957543","40.31853513912")
    assert b.hi < min(a.lo,c.lo,d.lo)
    assert Q("8.9168636931798") < b.lo < b.hi < Q("8.9168636931799")
    print("Global normalized constant between 8.9168636931798 and 8.9168636931799.")


if __name__ == '__main__':
    main()
