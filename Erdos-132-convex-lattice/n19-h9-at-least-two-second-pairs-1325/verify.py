"""Outward integer intervals for the saturated-arc inequality. Python 3."""
from math import isqrt
from fractions import Fraction as F
U=2**44

class I:
    def __init__(self,low,high=None):
        if high is None:high=low
        self.l=low*U//1
        self.h=-(-high*U//1)
        assert self.l<=self.h
    @classmethod
    def raw(cls,a,b):
        assert a<=b
        self=cls.__new__(cls)
        self.l=a;self.h=b
        return self
    def __add__(self,o):
        o=as_i(o)
        return I.raw(self.l+o.l,self.h+o.h)
    __radd__=__add__
    def __neg__(self):return I.raw(-self.h,-self.l)
    def __sub__(self,o):return self+(-o)
    def __rsub__(self,o):return (-self)+o
    def __mul__(self,o):
        o=as_i(o)
        r=(self.l*o.l,self.l*o.h,self.h*o.l,self.h*o.h)
        return I.raw(min(r)//U,-(-max(r)//U))
    __rmul__=__mul__
    def __truediv__(self,o):
        o=as_i(o)
        assert o.l>0
        return self*I.raw(U**2//o.h,-(-U**2//o.l))

def as_i(a):return a if isinstance(a,I) else I(a)
def root(x):
    assert x.l>=0
    a=isqrt(x.l*U)
    b=isqrt(x.h*U)
    return I.raw(a,b+(b*b<x.h*U))

def check(m,s):
    # alpha=asin(m/2), t=asin(m/(2*d)), d=D_0
    l=root(1-m*m/4)
    d=root(1+m*(m+2*l))
    g=(m+2*l)/(d+1) # (d-1)/m
    def margin(r):
        # m_r=asin(k)-asin(r/2); return sin(m_r)/m and cos(m_r).
        a=r/2
        b=g*(d+1-r*r)/(2*r*d) # (k-a)/m
        k=a+m*b
        if k.h>=U:return None
        c=root(1-a*a)
        e=root(1-k*k)
        return b*(k+a)/(k*c+a*e), k*a+c*e
    A=margin(I(1));B=margin(s)
    if not A or not B:return False
    lhs=A[0]*B[1]+A[1]*B[0]
    # sin(4 alpha - 2 t)/m
    c=1-m*m/2
    x=m/d
    rhs=2*l*c*(1-x*x/2)-(2*c*c-1)*root(1-x*x/4)/d
    return lhs.l>rhs.h

def visit(a,b,r,depth=0):
    if check(I(a,b),I(r)):return 1,depth
    assert depth<22
    c=(a+b)/2
    l,i=visit(a,c,r,depth+1)
    h,j=visit(c,b,r,depth+1)
    return l+h,max(i,j)

s=F(49,50)
assert F(17,4)+2*s+s**3/12 > F(44,7)
for a,b,r in [(F(0),F(1,4),F(1)),(F(1,4),F(63,200),s)]:
    count,depth=visit(a,b,r)
    print(a,b,'r',r,'leaves',count,'max depth',depth)
