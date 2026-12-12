"""A=d high-angle certificate. All interval endpoints are exact rationals."""
from fractions import Fraction as F
from math import isqrt

class I:
    def __init__(self,a,b=None):
        self.l=F(a); self.h=F(a if b is None else b)
        assert self.l<=self.h
    def __add__(self,o):
        if not isinstance(o,I): o=I(o)
        return I(self.l+o.l,self.h+o.h)
    __radd__=__add__
    def __neg__(self): return I(-self.h,-self.l)
    def __sub__(self,o): return self+-cast(o)
    def __rsub__(self,o): return cast(o)+-self
    def __mul__(self,o):
        o=cast(o); v=[a*b for a in (self.l,self.h) for b in (o.l,o.h)]
        return I(min(v),max(v))
    __rmul__=__mul__
    def __lt__(self,o): return self.h<cast(o).l
    def sqrt(self):
        assert self.l>=0
        m=10**9
        def down(v): return isqrt(v.numerator*m*m//v.denominator)
        return I(F(down(self.l),m),F(down(self.h)+1,m))
def cast(x): return x if isinstance(x,I) else I(x)

def outcome(x):
    # Units R=max(r,s); q=min(r,s)/R. Squared lengths.
    x2=x*x; a=4-x2; A=x2*a
    # q^2 + x*q + 1 - A = 0 (larger four-step equals d).
    q=(-x+(x2+4*(A-1)).sqrt())*F(1,2)
    q2=q*q; B=q2*A
    # C_s=x_s=w^s+w^-s, x_0=2,x_1=x.
    # Use identities for better interval dependency.
    # cos(3p/2) and cos(5p/2) enter via x_1-x_3, x_3-x_5.
    # x_1-x_3=x(4-x^2); x_3-x_5=x(4-x^2)(x^2-2).
    t=A-q*x*a
    C=t-q*x*a*(x2-2)
    if t<B: return "B above t"    # strict B<d as q<1
    if (C<a and a<t): return "a in forbidden gap"
    if (4*t<4*A-C and B<t and F(5,3)<x.l and x.h<F(19,10)):
        return "circle cap and missing ratio"
    return None

# 2 cos(pi/5)=(1+sqrt(5))/2 > 8/5.
# 2 cos(pi/9)<47/25: x^3-3x-1 is increasing on x>1; its real
# root there is 2cos(pi/9) and the polynomial is positive at 47/25.
assert (2*F(8,5)-1)**2<5
z=F(47,25)
assert z**3-3*z-1>0
from collections import Counter
counts=Counter()
def certify(l,h,depth=0):
    mode=outcome(I(l,h))
    if mode:
        counts[mode]+=1; return depth
    assert depth<30,(l,h)
    m=(l+h)/2
    return max(certify(l,m,depth+1),certify(m,h,depth+1))
# Use initial width 1/1000 to keep discriminant positive on evaluation.
a,b=1600,1880
depth=max(certify(F(k,1000),F(k+1,1000)) for k in range(a,b))
print("A=d: certified x in [8/5,47/25]; cells:",dict(sorted(counts.items())))
print("maximum additional dyadic subdivision depth:",depth)
print("No asymmetric larger-four-step=d shape with total angle at least 2pi/9 survives.")
