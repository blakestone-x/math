"""Single direct interval certificate for three boxes of operating prices.
Only fixed-point integer arithmetic is used for validation. A floating-point
Newton step proposes endpoints subsequently checked with interval arithmetic.
"""
from fractions import Fraction
from math import exp
if not __debug__:raise RuntimeError("Assertions are required")
S=10**22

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
        return Box(fixed(x))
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
    assert x<=32*S
    # Enclose the Taylor sum for exp(x/64). At x/64<=1/2, the
    # degree-20 tail is less than 2/(21!*2**21)<1/S.
    a=b=u=v=S
    for i in range(1,21):
        a,b=a*x//(64*i*S),ceil(b*x,64*i*S)
        u+=a
        v+=b
    t=Box(u,v+1)
    for _ in range(6):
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
    lo=Box(proposal(x.h/S,w.l/S)-10**8)
    hi=Box(proposal(x.l/S,w.h/S)+10**8)
    assert residual(Box(x.h),Box(w.l),lo).h<0
    assert residual(Box(x.l),Box(w.h),hi).l>0
    return Box(lo.l,hi.h)

def interval_check(name,v,s,t,d,e,tests,Y):
    v,s,d,e=map(Box.of,(v,s,d,e))
    if t is None:
        t=1+2*s
        a=Box.of(0)
    else:
        t=Box.of(t)
        a=1-t+2*s
    b=(t-s)*v+d-e
    assert t.l>0 and b.l>0
    ell=Box.of('1.25')
    tail=(t*(v+Y)+d-ell)*(1-power(-ell))-(b-a*Y)
    assert tail.l>0 and (t*(v+Y)+d-ell).l>0
    assert (t*(1-power(-ell))+a).l>0
    # Negative y. For -20<=y<=0 it suffices that b-a*y>0.
    # Further left use a trial shift -1.25 in the hot contact.
    assert (b+20*a).l>0
    assert (t*(20-v)-d-ell).l>0 and v.h<20*S
    assert (a+t*(1-power(-ell))/2).l>0
    def measure(l,h):
        y=Box(l,h)
        H=v+y
        C=H+y
        Z1=power(-H)
        Z2=power(-C)
        U=power(-y)
        p=(1-U)/((1+Z1)*(1+Z2))
        score=(b-a*y)*p
        slope=-a*p+(b-a*y)*(-1/((1+Z1)*(1+Z1))+2*U/((1+Z2)*(1+Z2)))
        for m,x,z,Z,r,g in [(1,H,Z1,1,t,d),(2,C,Z2,U,s,e)]:
            w=r*x+g
            ell=shift(x,w)
            E=power(-ell)
            j=Z*(1-E)/((1+z)*(1+z*E))
            score-=(w-ell)*j
            slope-=m*((1+r)*j-(w-ell)*Z/((1+z)*(1+z)))
        return score,score+slope
    def verify(left,right,which,sign,depth=0):
        assert depth<28,(name,left/S,right/S,which,sign,measure(left,right))
        y=measure(left,right)[which]
        if (sign*y).l>0:
            return 1
        mid=(left+right)//2
        return verify(left,mid,which,sign,depth+1)+verify(mid,right,which,sign,depth+1)
    a1,a2,a3,a4=tests
    count=[]
    for l,h,k,sign in [(0,a1,0,-1),(a1,a2,1,1),(a2,a3,0,1),(a3,a4,1,-1),(a4,Y,0,-1)]:
        count.append(verify(fixed(l),fixed(h),k,sign))
    print(name,"direct endpoints in",tests,"cells",count,"tail margin",tail.l/S,flush=True)

if __name__=="__main__":
    interval_check('free',('1.811','1.815'),('-.3755','-.3753'),('.2490','.2494'),('.208','.209'),('-.328','-.326'),('.34','.40','11.2','11.6'),12)
    interval_check('matched',('2.135','2.145'),('-.3355','-.3352'),('.2157','.2160'),('.175','.176'),('-.276','-.275'),('.32','.39','6.8','7.2'),10)
    interval_check('mixed',('2.988','2.990'),('-.2673','-.2670'),('.1637','.1640'),('.117','.118'),('-.1875','-.1865'),('.30','.38','3.65','3.95'),6)
