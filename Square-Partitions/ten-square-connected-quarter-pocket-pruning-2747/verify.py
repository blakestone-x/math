#!/usr/bin/env python3
"""Exact outward interval checks for the two-cell corner Y pocket."""
from fractions import Fraction as Q
from math import factorial,isqrt

class I:
    def __init__(self,a,b=None):
        self.a=Q(a);self.b=Q(a if b is None else b)
        assert self.a<=self.b
    def __add__(x,y):
        y=C(y);return I(x.a+y.a,x.b+y.b)
    __radd__=__add__
    def __neg__(x):return I(-x.b,-x.a)
    def __sub__(x,y):return x+-C(y)
    def __rsub__(x,y):return C(y)+-x
    def __mul__(x,y):
        y=C(y);v=[a*b for a in (x.a,x.b) for b in (y.a,y.b)]
        return I(min(v),max(v))
    __rmul__=__mul__
    def __truediv__(x,y):
        y=C(y);assert y.b<0 or y.a>0
        return x*I(1/y.b,1/y.a)
    def __rtruediv__(x,y):return C(y)/x
    def __pow__(x,n):
        assert n>=0
        if n==0:return I(1)
        if n%2:return I(x.a**n,x.b**n)
        if x.a>=0:return I(x.a**n,x.b**n)
        if x.b<=0:return I(x.b**n,x.a**n)
        return I(0,max(x.a**n,x.b**n))
def C(x):return x if isinstance(x,I) else I(x)
def atan(x,n):
    return sum(((-1)**k*x**(2*k+1)/Q(2*k+1) for k in range(n)),Q(0))
pl=16*atan(Q(1,5),12)-4*atan(Q(1,239),11)
pu=16*atan(Q(1,5),11)-4*atan(Q(1,239),12)
PI=I("3.141592653589","3.141592653590")
assert PI.a<pl<=pu<PI.b
def trig(x,odd):
    x=C(x);m=max(abs(x.a),abs(x.b));assert m<=2
    z=sum(((-1)**j*x**(2*j+odd)/factorial(2*j+odd) for j in range(16)),I(0))
    n=31+odd
    eps=m**n/factorial(n)
    return z+I(-eps,eps)
def sin(x):return trig(x,1)
def cos(x):return trig(x,0)
def hh(x):return (x-sin(x)*cos(x))/(sin(x)**2)
def shape(a):
    a=C(a);u=cos(a);v=sin(a);t=PI/6-a;p=t+2*PI/3
    w0=(a+u*v+(u**2)*hh(t))/2
    w1=(u**2)*(hh(p)-hh(t))/2
    length=a+u*(t/sin(t)+p/sin(p))
    return w0,w1,length
def sqfloor(x,n=10**12):
    q=Q(x)*n*n
    return Q(isqrt(q.numerator//q.denominator),n)
def info(n,v,den=10**9):
    a=v.a*den;b=v.b*den
    print(n,a.numerator//a.denominator,-((-b.numerator)//b.denominator),"over",den)
lo=Q("0.7869136");hi=Q("0.7869137")
a,b,c=shape(lo);d,e,f=shape(hi)
assert (a-b).b<0<(d-e).a
info("left A-B",a-b);info("right A-B",d-e)
a,b,c=shape(I(lo,hi))
assert a.a>0 and c.a>0
info("owner area at unit radius",a);info("pocket length at unit radius",c)
ell=Q("1.1594")
assert c.a*c.a>10*a.b*ell*ell
print("pocket lower",ell)
p=sqfloor(PI.a/10);v=sqfloor(2);w=sqfloor(3);z=sqfloor(5)
base=p*(w+5+3*v)/2
assert base>Q("3.0756") and ell+base>Q("4.2350")>Q("4.229706")
info("dominant reflected lower",I(base))
print("strict Y case lower",Q("4.2350"))
for name,factor in (("k at least 3, or k=2 and q_D at least 2",8+4*v+w),("k=1 and q_D at least 3",11+3*v),("x=1 and k at least 4",6+5*v+z),("x=2 and a pocket at least 2",5+6*v+w)):
    floor=p*factor
    assert floor>Q("8.46")
    info(name,I(floor))
# Outward bounds used for analytic strict monotonicity.
assert PI.a>Q(9,5)*Q("1.733")
assert Q("1.732")**2<3<Q("1.733")**2
assert 2*PI.b/3-Q("1.732")<Q(3,8)
assert Q(1)/Q("1.732")<Q(3,5)
print("PASS two-cell Y and coarse complete-pocket rows")
