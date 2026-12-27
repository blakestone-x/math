"""Rational bounds for the single-index examples. No numerical libraries."""
from fractions import Fraction as Q
from math import factorial, isqrt, floor, ceil
if not __debug__:
    raise RuntimeError("Assertions must be enabled.")
S=10**28
class I:
    def __init__(self,l,h=None):
        self.l=floor(Q(l)*S)
        self.h=ceil(Q(h if h is not None else l)*S)
        assert self.l<=self.h
    def __neg__(self): return I(Q(-self.h,S),Q(-self.l,S))
    def __add__(self,b):
        b=as_i(b)
        return I(Q(self.l+b.l,S),Q(self.h+b.h,S))
    __radd__=__add__
    def __sub__(self,b):return self+(-b)
    def __rsub__(self,b):return -self+b
    def __mul__(self,b):
        b=as_i(b)
        m=[x*y for x in [self.l,self.h] for y in [b.l,b.h]]
        return I(Q(min(m),S*S),Q(max(m),S*S))
    __rmul__=__mul__
    def __truediv__(self,b):
        b=as_i(b)
        assert b.l>0
        return self*I(Q(S,b.h),Q(S,b.l))
    def __rtruediv__(self,b):return as_i(b)/self
    def within(self,l,h):
        assert Q(l)<Q(self.l,S)<=Q(self.h,S)<Q(h),(self.l,self.h,l,h)
    def show(self,n=12):
        a=S//(10**n)
        def fmt(k):
            t=abs(k)
            return ('-' if k<0 else '')+str(t//10**n)+'.'+str(t%10**n).zfill(n)
        return '['+fmt(self.l//a)+', '+fmt(-(-self.h//a))+']'

def as_i(x):return x if isinstance(x,I) else I(x)
def atan_inv(n):
    terms=[Q((-1)**i,(2*i+1)*n**(2*i+1)) for i in range(27)]
    return I(sum(terms[:-1]),sum(terms))
pi=16*atan_inv(5)-4*atan_inv(239)
d=isqrt(2*S*S)
rt=I(Q(d,S),Q(d+1,S))
def trig(x,parity):
    t=Q(x.h+x.l,2*S)
    p=sum((-1)**j*t**(2*j+parity)/factorial(2*j+parity) for j in range(24))
    err=abs(t)**(48+parity)/factorial(48+parity)+Q(x.h-x.l,2*S)
    return I(p-err,p+err)

def compute(m,theta,x):
    a=theta-1
    z=m*pi
    t=z*x
    s,c=trig(t,1),trig(t,0)
    f=rt*s
    g=rt*z*c
    D=1+a*(x-s*c/z)
    w=1+x
    W=(w*g-f)/(z*z)
    wt=w+a*f*W/D
    v=x*(1-x)/2+(x-x*x*x)/6
    vp=I(Q(2,3))-x-x*x/2
    r=(w*w*w-3)/3-a*W*W/D
    val=(v+a*f*(W+g*v-f*vp)/(D*z*z))/wt
    dv=f*w*(W-f*(vp-v/w))/(z*z*D*D*wt*wt)
    return r,val,dv

def peak(m,theta,left,low,high):
    xl=Q(left,10**14)
    xr=xl+Q(1,10**14)
    a,b=compute(m,theta,I(xl))[0],compute(m,theta,I(xr))[0]
    assert a.h<0<b.l,(a.show(16),b.show(16))
    root=I(xl,xr)
    _,p,dp=compute(m,theta,root)
    p.within(low,high)
    print(f'm={m}, theta={theta}, x={root.show(14)}, peak={p.show()}, derivative={dp.show()}')
    return p,dp
peak(1,1,44224957030740,'0.12662','0.12663')
lo,_=peak(1,4,44265371333978,'0.12328','0.12329')
hi,_=peak(3,4,44743141292091,'0.12778','0.12779')
_,dp=peak(1,2,44245265528922,'0.12491','0.12493')
dp.within('-0.00126','-0.00125')
ratio=hi/lo
ratio.within('1.036','1.037')
print('Hotter / cooler:',ratio.show())
assert 1415**2>2*10**6 and 1733**2>3*10**6
box=(hi-8*Q(3148,10**6)*hi*hi)/lo
box.within('1.032','1.037')
print('Lower bound expression, box with N=1000:',box.show())
assert Q(1,12**2)==Q(1,15**2)+Q(1,20**2)
print('All rational checks passed.')
