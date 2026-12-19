"""Thermal step limit and exterior comparison. Integer certificate, assertions required."""
from fractions import Fraction
from math import exp
if not __debug__:raise RuntimeError("Assertions are required")
S=10**34

def ceil(u,v):
    return -(-u//v)

def fixed(x):
    z=Fraction(x)*S
    assert z.denominator==1
    return int(z)

class Box:
    def __init__(self,low,high=None):
        if high is None:high=low
        self.l,self.h=low,high
        assert self.l<=self.h
    @staticmethod
    def of(x):
        if isinstance(x,Box):return x
        if isinstance(x,tuple):return Box(*[fixed(s) for s in x])
        z=Fraction(x)*S
        return Box(z.numerator//z.denominator,ceil(z.numerator,z.denominator))
    def __add__(self,b):
        b=Box.of(b)
        return Box(self.l+b.l,self.h+b.h)
    __radd__=__add__
    def __neg__(self):
        return Box(-self.h,-self.l)
    def __sub__(self,b):
        return self+(-Box.of(b))
    def __rsub__(self,b):
        return Box.of(b)+(-self)
    def __mul__(self,b):
        b=Box.of(b)
        a=(self.l*b.l,self.l*b.h,self.h*b.l,self.h*b.h)
        return Box(min(a)//S,ceil(max(a),S))
    __rmul__=__mul__
    def __truediv__(self,b):
        b=Box.of(b)
        assert b.l>0
        return self*Box(S*S//b.h,ceil(S*S,b.l))
    def __rtruediv__(self,b):
        return Box.of(b)/self
    def __repr__(self):
        return '[%.10g,%.10g]'%(self.l/S,self.h/S)

def scalar_exp(x):
    if x<0:
        return 1/scalar_exp(-x)
    assert x<=64*S
    # Enclose the Taylor sum for exp(x/128). At x/128<=1/2, the
    # degree-32 tail is less than 2/(33!*2**33)<1/S.
    a=b=u=v=S
    for i in range(1,33):
        a,b=a*x//(128*i*S),ceil(b*x,128*i*S)
        u+=a
        v+=b
    t=Box(u,v+1)
    for _ in range(7):
        t=t*t
    return t

def power(a):
    return Box(scalar_exp(a.l).l,scalar_exp(a.h).h)

def residual(x,w,z):
    f=1/(1+power(x))
    return z-w+(1-f)*(power(z)-1)+f*(1-power(-z))

def proposal(x,w):
    z=w/2
    f=1/(1+exp(x))
    for _ in range(32):
        y=exp(z)
        step=((z-w)+(1-f)*(y-1)+f*(1-1/y))/(1+(1-f)*y+f/y)
        z-=step
        if abs(step)<1e-13:break
    return round(z*S)

def shift(x,w):
    # Residual increases in x and z and decreases in w.
    lo=Box(proposal(x.h/S,w.l/S)-10**21)
    hi=Box(proposal(x.l/S,w.h/S)+10**21)
    assert residual(Box(x.h),Box(w.l),lo).h<0
    assert residual(Box(x.l),Box(w.h),hi).l>0
    return Box(lo.l,hi.h)

from functools import lru_cache

B=Box.of

def lambert(u):
    # L(u) solves L*exp(L+1+u)=1
    z=exp((-1-u.l/S)/2)
    for _ in range(30):
        t=exp(-1-u.l/S-z)
        z-=(z-t)/(1+t)
    l,h=round(z*S)-10**21,round(z*S)+10**21
    if l<=0:l=0
    assert (Box(l)-power(-1-u-Box(l))).h<0
    assert (Box(h)-power(-1-u-Box(h))).l>0
    return Box(l,h)

def probe(x,w):
    l=shift(x,w)
    j=1/(1+power(x))-1/(1+power(x+l))
    return (w-l)*j,x*j

def infinity():
    # Price near the optimum. Whole-line trapezoid h=0.01 with explicit tails.
    a=B('1.6286366375')
    A=U=B(0)
    for i in range(1,3201):
        x=B(Fraction(i,100))
        f,u=probe(x,(a-1)*x)
        A+=f
        U+=u
    err=Box(-fixed('2e-11'),fixed('2e-11'))
    A=A/50+err
    U=U/50+err
    L=lambert(B(0))
    C=L*(2+L)
    W=A+C/a
    Wp=U-C/(a*a)
    loss=Box(min(0,(W-a*Wp).l),0)
    bracket=Box((Wp+loss).l,(W/a).h)
    assert bracket.l>fixed('.378240719') and bracket.h<fixed('.378240720')
    assert C.l>fixed('.6') and max(map(abs,[(a*Wp-W).l,(a*Wp-W).h]))<fixed('1e-8')
    print("Step-limit support",W,"derivative",Wp,"power",bracket,flush=True)

def test(lo,hi,n,a,d,e):
    # All voltages are exact multiples of .01.
    a,d,e=map(B,(a,d,e))
    t=a-1
    p=B('.377')
    h=B('.01')
    hy=B('.02')
    nend=1300
    @lru_cache(None)
    def hot(j):
        x=h*j
        return probe(x,t*x+d)[0]
    # Integral of the hot separate contact with tail and trapezoid errors.
    A=h*Box(sum(hot(j).h for j in range(-2599,2600))+ceil(hot(-2600).h+hot(2600).h,2))
    A+=h*h*(2*(2*a+t+d))/(8*(1-h))+B('1e-8')
    def cold(u):
        L=lambert(u)
        return L*(1+L/2)
    A+=(cold(e)+cold(-e))/a
    L=[lambert(a*(hy*i)+e) for i in range(nend+1)]
    @lru_cache(None)
    def occupation(j):return 1/(1+power(h*j))
    @lru_cache(None)
    def residual(v):
        V=h*v
        b=a*V+d-e
        def point(i):
            return max(0,(b*occupation(v+2*i)).h-hot(v+2*i).l-L[i].l)
        q=sum(point(i) for i in range(1,nend))+ceil(point(0)+point(nend),2)
        M=(t*a+t*(V+1)+d)*power(-V)+a*power(-1-e)
        D=hy*Box(q)+hy*hy*M/(8*(1-2*hy))+B('1e-8')
        return (A+D-p*b/V).h
    top=-S
    for w in range(lo,hi,n):
        j=min(w+n,hi)
        l,u=h*w,h*j
        k=(2*a+t*a+t*(u+1)+d)*power(-l)+2*p*(d-e)/(l*l*l)
        m=max(residual(w),residual(j))
        bound=m+((u-l)*(u-l)*k/8).h
        assert bound<0,(lo,w,bound/S,m/S,A)
        top=max(top,bound)
    assert top < fixed("-.00079")
    print("Voltage",lo/100,hi/100,"step",n/100,"largest residual",top/S,flush=True)

if __name__=="__main__":
    infinity()
    test(20,200,5,'1.45','.43','-1.08')
    test(200,320,10,'1.52','.39','-.74')
    test(320,1200,10,'1.629','.12','-.15')
