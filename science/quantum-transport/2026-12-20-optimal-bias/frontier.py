"""Integer-interval test of the critical interval equations. Python 3."""
from fractions import Fraction as Q
from functools import lru_cache
if not __debug__:
    raise RuntimeError("enable assertions")

S=10**20
class I:
    def __init__(self,l,h):
        assert isinstance(l,int) and isinstance(h,int) and l<=h
        self.l,self.h=l,h
    def __neg__(self):return I(-self.h,-self.l)
    def __add__(self,b):
        b=iv(b)
        return I(self.l+b.l,self.h+b.h)
    __radd__=__add__
    def __sub__(self,b):return self+(-iv(b))
    def __rsub__(self,b):return iv(b)-self
    def __mul__(self,b):
        b=iv(b)
        p=[self.l*b.l,self.l*b.h,self.h*b.l,self.h*b.h]
        return I(min(p)//S,-(-max(p)//S))
    __rmul__=__mul__
    def __truediv__(self,b):
        b=iv(b)
        assert b.l>0
        return self*I(S*S//b.h,-(-S*S//b.l))
    def __rtruediv__(self,b):return iv(b)/self
    def __repr__(self):return '[%.9g, %.9g]'%(self.l/S,self.h/S)

def iv(x):
    if isinstance(x,I):return x
    if isinstance(x,int):return I(x*S,x*S)
    v=Q(x)*S
    return I(v//1,-(-v//1))
def span(x,y):return I(iv(x).l,iv(y).h)

@lru_cache(None)
def an(z):
    assert 0<=z<=9*S//10
    n=22 if z<=S//8 else (55 if z<=S//2 else 180)
    l=h=0
    for j in range(n-1,-1,-1):
        l=S//(2*j+1)+(z*l)//S
        h=S//(2*j+1)+1+(z*h)//S+1
    err=1+(S*S//(S-z)+1)*z**n//((2*n+1)*S**n)
    return I(l,h+err)

def A(z):return I(an(z.l).l,an(z.h).h)
def shortlog(v):
    y=(v-1)/(v+1)
    return 2*y*A(y*y)
log2=shortlog(iv(2))
@lru_cache(None)
def logarithm(v):
    assert v>0
    k=0
    while v<S:v*=2;k-=1
    if v<2*S:return shortlog(I(v,v))+k*log2
    while v>=2*S*(2**k):k+=1
    return shortlog(I(v//(2**k),-(-v//(2**k))))+k*log2
def log(z):return I(logarithm(z.l).l,logarithm(z.h).h)


class D:
    def __init__(self,v,p=0,q=0):
        self.v,self.p,self.q=iv(v),iv(p),iv(q)
    def __neg__(self):return D(-self.v,-self.p,-self.q)
    def __add__(self,b):
        b=diff(b)
        return D(self.v+b.v,self.p+b.p,self.q+b.q)
    __radd__=__add__
    def __sub__(self,b):return self+(-diff(b))
    def __rsub__(self,b):return diff(b)+(-self)
    def __mul__(self,b):
        b=diff(b)
        return D(self.v*b.v,self.p*b.v+b.p*self.v,self.q*b.v+b.q*self.v)
    __rmul__=__mul__
    def __truediv__(self,b):
        b=diff(b)
        y=self.v/b.v
        return D(y,(self.p-y*b.p)/b.v,(self.q-y*b.q)/b.v)
    def __rtruediv__(self,b):return diff(b)/self
def diff(x):return x if isinstance(x,D) else D(x)
def logarithmic(x):
    if isinstance(x,I):return log(x)
    return D(log(x.v),x.p/x.v,x.q/x.v)
def angle(x):
    if isinstance(x,I):return A(x)
    # A'(x) on 0 <= x <= .05
    assert 0<=x.v.l<=x.v.h<=S//20
    u=iv(0)
    for j in range(18,0,-1):
        u=u*x.v+iv(j)/(2*j+1)
    u+=I(0,1)
    return D(A(x.v),u*x.p,u*x.q)

def equations(s,u):
    v=s*s*u
    q=(s+2*v)/(1+2*s)
    m=(1-s)*(1-s)-v
    n=(1-q)*(1-q)-v
    A1=angle(v/((1-s)*(1-s)))/(1-s)
    A2=angle(v/((1-q)*(1-q)))/(1-q)
    t=(2*angle(4*v)+A2-A1)/(angle(u)/s+A1)
    U=logarithmic(m/(s*s*(1-u)))/2-A1
    dU=logarithmic((1+2*s)*(1+2*s)*n/(m*(1-4*v)))/2+A1-A2
    return t,t*U-dU

def local(s,u):
    t,j=equations(D(s,1),D(u,0,1))
    k=iv('.022')
    return t.p.l>0 and j.p.h<0 and (t.q+k*t.p).h<0 and (j.q+k*j.p).h<0

def half(x):
    n=(x.l+x.h)//2
    return I(x.l,n),I(n,x.h)
def cover(s,u,k=0):
    global count
    count+=1
    if (s*s*u-(iv('.25')-s)*(iv('.25')-s)).l>0:return
    if s.l>=iv('.089').l and s.h<=iv('.092').h and u.h<=iv('.02').h:return
    if k>=6:
        t,j=equations(s,u)
        if t.h<iv('.16278').l or j.h<0 or j.l>0:return
        if k>=32:raise RuntimeError((s,u,t,j))
    if 10*(s.h-s.l)>(u.h-u.l):
        for v in half(s):cover(v,u,k+1)
    else:
        for v in half(u):cover(s,v,k+1)
count=0
if __name__=='__main__':
    assert (1/iv('.8600055102')-1).l>iv('.16278').h
    assert (2*iv('.07')*A(iv('.0625'))).h<iv('.16278').l
    assert (iv('.25')*A(iv('.0625'))/(iv('.94')*A(iv('.9')))).h<iv('.16278').l
    for i in range(4):
        for j in range(4):
            ds=iv('.003')/4
            du=iv('.02')/4
            s0=iv('.089')
            assert local(span(s0+i*ds,s0+(i+1)*ds),span(j*du,(j+1)*du))
    print("Four derivative signs passed on 16 boxes.")
    cover(span('.07','.25'),span(0,'.9'))
    print("Outer subdivision passed in",count,"tests.")
