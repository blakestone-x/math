"""Two-line voltage checks with integer intervals. Python 3."""
from fractions import Fraction
from functools import lru_cache
if not __debug__:
    raise RuntimeError("enable assertions")
S=10**54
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
    def __rsub__(self,b):return iv(b)+(-self)
    def __mul__(self,b):
        b=iv(b)
        a=[x*y for x in (self.l,self.h) for y in (b.l,b.h)]
        return I(min(a)//S,-(-max(a)//S))
    __rmul__=__mul__
    def __truediv__(self,b):
        b=iv(b)
        assert b.l>0
        return self*I(S*S//b.h,-(-S*S//b.l))
    def __rtruediv__(self,b):return iv(b)/self
    def __abs__(self):return max(abs(self.l),abs(self.h))

def iv(x):
    if isinstance(x,I):return x
    q=Fraction(x)*S
    return I(q//1,-(-q//1))
def span(x,y):return I(iv(x).l,iv(y).h)
@lru_cache(None)
def exppoint(z):
    assert 0<=z<=20*S
    x=I(z,z)/32
    a=iv(1)
    for d in range(55,0,-1):a=1+x*a/d
    a=a+I(0,1)
    for k in range(5):a=a*a
    return a

def F(x):
    x=iv(x)
    return 1/(1+I(exppoint(x.l).l,exppoint(x.h).h))
def b(x):return 1-2*F(x)
def g(x):
    p=F(x)
    return p*(1-p)

def hessian(x,w,r):
    a=span(0,(1-r)/r)
    z=x+a*(x-w)
    h=b(z)
    G=g(z)/r
    D=-h*G
    E=(3*h*h-1)*G/2
    xx=w*(2*(1+a)*D+(x-w)*(1+a)*(1+a)*E)
    xw=G+((1+a)*(x-2*w)-a*w)*D-a*(1+a)*w*(x-w)*E
    ww=-2*G-2*a*(x-2*w)*D+a*a*w*(x-w)*E
    return xx,xw,ww

def certify_curvature():
    r=span('.999',1)
    for i in range(100):
        x=2+span(i,i+1)/100
        for j in range(-10,10):
            w=x/2+span(j,j+1)/100
            xx,xw,ww=hessian(x,w,r)
            yy,yw,vv=hessian(x+span('13','13.1'),w,r)
            for A,B,C in ((xx,xw,ww),(xx+yy,xw+yw,ww+vv)):
                A+=iv('.001')
                C+=iv('.001')
                assert A.h<0 and (A*C-B*B).l>0

def data(x,w,r):
    if r.h==S and r.l==S:
        return (w*(x-w)*g(x),w*g(x)*(1-(x-w)*b(x)),(x-2*w)*g(x))
    y=(x-(1-r)*w)/r
    J=(F(x)-F(y))/(1-r)
    return w*J,w*(g(y)/r-g(x))/(1-r),J-w*g(y)/r

def fixed(x):
    def f(n):
        a,b=divmod(n,S)
        return f"{a}.{b:054d}"
    return f"[{f(x.l)}, {f(x.h)}]"

def certify_peak(d,r,x,w):
    x,w=iv(x),iv(w)
    assert x.l>2*S and x.h<3*S and abs(w-x/2)<S//10
    P,u,v=data(x,w,r)
    if d is not None:
        p,a,c=data(x+iv(d),w,r)
        P+=p
        u+=a
        v+=c
    assert P.l>iv('.10978').h
    assert abs(u)+abs(v)<S//10**37
    return w+span('-1e-34','1e-34')

def verify(r,d,x,w,y,z,L,U):
    r=iv(r)
    assert r.l>=iv('.999').l and r.h<=S
    assert iv(d).l>=13*S and iv(d).h<=iv('13.1').l
    a=certify_peak(None,r,x,w)
    b=certify_peak(d,r,y,z)
    assert (b-a).l>iv(L).h and (b-a).h<iv(U).l
    print("r",r.l//(S//1000),"/ 1000, spacing",d)
    print("single",fixed(a))
    print("pair  ",fixed(b))
    print("gain  ",fixed(b-a))

if __name__=='__main__':
    x=span('2.39935728','2.39935729')
    assert (I(x.l,x.l)*b(I(x.l,x.l))).h<2*S
    assert (I(x.h,x.h)*b(I(x.h,x.h))).l>2*S
    assert (x*x*g(x)/4).h<iv('.10982').l
    assert g(2).h<iv('.1051').l and g(3).l>iv('.045').h
    assert (9*g(3)/4).h<iv('.102').l
    assert (169*g(13)/4).h<iv('.000096').l
    assert (iv('.10982')+iv('.000096')-iv('.00045')).h<(iv('.10978')*iv('.999')).l
    assert data(iv('2.4'),iv('1.2'),iv(1))[0].l>iv('.10978').h
    certify_curvature()
    print("Curvature passed on 2000 boxes for both objectives.")
    verify('.999','13.013',
      '2.39875724115436145510680674894138694887449',
      '1.19967865124650102822140737160002631886868',
      '2.39872299406463031818079809715612677896469',
      '1.19967868783195330240918370596993963654279',
      '3.658545227418e-8','3.658545227420e-8')
    verify('1','13.019279',
      '2.39935728051546766783273969728228388852292',
      '1.19967864025773383391636984864114194426146',
      '2.39932300910473008891432957590717735411442',
      '1.19967867685114318356217000995193952530973',
      '3.6593409348e-8','3.6593409350e-8')
