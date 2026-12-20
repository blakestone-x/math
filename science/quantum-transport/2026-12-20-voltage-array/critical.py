"""Certify the transition designs in critical.md. Python 3 standard library."""
from fractions import Fraction
from functools import lru_cache
if not __debug__:
    raise RuntimeError("enable assertions")
S=10**100

class I:
    def __init__(self,l,h):
        assert isinstance(l,int) and isinstance(h,int) and l<=h
        self.l,self.h=l,h
    def __neg__(self):return I(-self.h,-self.l)
    def __add__(self,b):
        if isinstance(b,D):return NotImplemented
        b=iv(b)
        return I(self.l+b.l,self.h+b.h)
    __radd__=__add__
    def __sub__(self,b):return self+(-b)
    def __rsub__(self,b):return b+(-self)
    def __mul__(self,b):
        if isinstance(b,D):return NotImplemented
        b=iv(b)
        v=[x*y for x in (self.l,self.h) for y in (b.l,b.h)]
        return I(min(v)//S,-(-max(v)//S))
    __rmul__=__mul__
    def __truediv__(self,b):
        b=iv(b)
        assert b.l>0
        return self*I(S*S//b.h,-(-S*S//b.l))
    def __abs__(self):return max(abs(self.l),abs(self.h))

def iv(x):
    if isinstance(x,I):return x
    q=Fraction(x)*S
    return I(q//1,-(-q//1))
class D:
    def __init__(self,v,p=0,q=0):self.v,self.p,self.q=map(iv,(v,p,q))
    def __add__(self,b):
        b=dual(b)
        return D(self.v+b.v,self.p+b.p,self.q+b.q)
    __radd__=__add__
    def __neg__(self):return D(-self.v,-self.p,-self.q)
    def __sub__(self,b):return self+(-b)
    def __rsub__(self,b):return b+(-self)

    def __mul__(self,b):
        b=dual(b)
        return D(self.v*b.v,self.p*b.v+self.v*b.p,self.q*b.v+self.v*b.q)
    __rmul__=__mul__
    def __truediv__(self,b):
        b=dual(b)
        y=self.v/b.v
        return D(y,(self.p-y*b.p)/b.v,(self.q-y*b.q)/b.v)
def dual(x):return x if isinstance(x,D) else D(x)

def logsmall(x):
    assert S<=x.l<=x.h<=2*S
    t=(x-1)/(x+1)
    b=t*t
    h=iv(0)
    for j in range(109,-1,-1):h=b*h+iv(1)/(2*j+1)
    return 2*t*h+I(0,1)
log2=logsmall(iv(2))

@lru_cache(None)
def logpoint(x):
    assert 0<x<=S
    n=0
    while x<S:x*=2;n+=1
    return logsmall(I(x,x))-n*log2
def log(x):
    if isinstance(x,D):return D(log(x.v),x.p/x.v,x.q/x.v)
    return I(logpoint(x.l).l,logpoint(x.h).h)

def offsets(p):return log(1-p)-log(p)
def eq(r,p,b):
    q=p*(1+p-b)/(1+p+b)
    a=b*(1-p+b)/(1+p+b)
    x1,x2=offsets(p),offsets(b)
    V=x1-r*offsets(q)
    W=V/(1-r)
    J=log(1-b)-log(1-p)-r*(log(1-a)-log(1-q))
    return V-(x2-r*offsets(a)),J-V*(p-b),x1,x2,W

def rounded(x,digits=29):
    div=10**(100-digits)
    n=(x.l+div//2)//div
    assert n==(x.h+div//2)//div
    a,b=divmod(n,10**digits)
    return f"{a}.{b:0{digits}d}"


def verify(row):
    name,x,y=row.split()
    r,p,b=map(iv,(name,x,y))
    assert p.h==p.l and b.l==b.h
    a,c=eq(r,D(p,p),D(b,0,b))[:2]
    det=a.p*c.q-a.q*c.p
    assert det.h<0 or det.l>0
    R=S//10**34
    p=p*(1+I(-R,R))
    b=b*(1+I(-R,R))
    # Relative coordinates have constant center multipliers.
    u,v,x1,x2,W=eq(r,D(p,iv(x)),D(b,0,iv(y)))
    for i,j,dx,dy in [(c.q,-a.q,det,0),(-c.p,a.p,0,det)]:
        e=abs(i*a.v+j*c.v)
        k=abs(dx-i*u.p-j*v.p)+abs(dy-i*u.q-j*v.q)
        assert S*e+R*k<R*min(abs(det.l),abs(det.h))
    assert x2.v.l>x1.v.h and x1.v.l>W.v.h and W.v.l>wd.h
    assert ((p-b)).l>0 and p.h<S//4
    vals=(x1.v,x2.v,x2.v-x1.v,W.v,W.v-wd,W.v*W.v*(p-b))
    print(name,*(rounded(w) for w in vals))

def step(p):return log(1-p)+p*offsets(p)
base=iv('0.2414851418088111735599685446944341394707689775561954856')
err=iv('1e-45')
assert step(base-err).l>0 and step(base+err).h<0
wd=offsets(base+I(-err.h,err.h))
print('step',rounded(wd))
print('r x1 x2 width w_dagger w_dagger-step P/(1-r)^2')
rows="""
.8601 0.096995285049760937767951896482138949137932787202262 0.083568486528428396587488275282958881613700683053168
.861 0.11269612097703709423832338271334620430827661332228 0.069392670122633470385799364599449128963176596803292
.865 0.14154904171604132852555884838115214190842346822705 0.046990761348180603475709064162659448158859770011634
.875 0.17813877521533774832010711618150981020374068949211 0.024383210226528820893296850320520234648185645340851
.9 0.22086298648768689271220069776739846876351696166101 0.0055221269350472280194799270758671528114321541867857
.925 0.23715397762413456736327397971439567669349850490769 0.00081694228457576080132249638050361249804890813857468
.95 0.24125863011479304011495840560089075332167351658143 0.000027624059904685085174649315346929584122796603930575
.975 0.24148511773590151900269348723879004728352181227085 0.000000001438160196509569324175654266084516844138230234173
.99 0.24148514180881117355113924393245249135021412047361 2.0852607581265891657488492427218130676420422741441e-22
"""
for row in rows.strip().splitlines():verify(row)
