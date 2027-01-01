"""Outward-rounded integer intervals and second derivatives. No dependencies."""
from math import factorial, isqrt

S = 10**70

def interval(x):
    if isinstance(x, Box):
        return x
    if isinstance(x, int):
        return Box(x*S,x*S)
    raise TypeError(type(x))

class Box:
    __slots__ = ("a","b")
    def __init__(self,a,b):
        assert type(a) is int and type(b) is int and a<=b
        self.a,self.b = a,b
    def __add__(self,y):
        if not isinstance(y,(int,Box)):
            return NotImplemented
        y = interval(y)
        return Box(self.a+y.a,self.b+y.b)
    __radd__ = __add__
    def __neg__(self):
        return Box(-self.b,-self.a)
    def __sub__(self,y):
        return self+(-y)
    def __rsub__(self,y):
        return (-self)+y
    def __mul__(self,y):
        if not isinstance(y,(int,Box)):
            return NotImplemented
        y=interval(y)
        p=(self.a*y.a,self.a*y.b,self.b*y.a,self.b*y.b)
        return Box(min(p)//S,-((-max(p))//S))
    __rmul__=__mul__
    def inv(self):
        assert self.a*self.b>0
        return Box(S**2//self.b,-((-S**2)//self.a))
    def __truediv__(self,y):
        if isinstance(y,int) and y>0:
            return Box(self.a//y,-((-self.b)//y))
        if isinstance(y,Box):
            return self*y.inv()
        return NotImplemented
    def __rtruediv__(self,y):
        return self.inv()*y
    def __pow__(self,n):
        assert isinstance(n,int) and n>=0
        ans=interval(1)
        for _ in range(n):
            ans=ans*self
        return ans
    def sqrt(self):
        assert self.a>=0
        return Box(isqrt(self.a*S),isqrt(self.b*S)+1)
    def upper_abs(self):
        return Box(0,max(abs(self.a),abs(self.b)))
    def inside(self,p,q,d=1):
        assert d>0
        assert self.a*d>p*S and self.b*d<q*S,(self,p,q,d)
    def __repr__(self):
        def floor_string(n):
            sg="-" if n<0 else ""
            return f"{sg}{abs(n)//10**15}.{abs(n)%10**15:015d}"
        a=self.a*10**15//S
        b=-((-self.b*10**15)//S)
        return "["+floor_string(a)+", "+floor_string(b)+"]"

def arctan_inv(q):
    v=sum(interval((-1)**j)/((2*j+1)*q**(2*j+1)) for j in range(90))
    assert q**181>S
    return v+Box(-1,1)

pi=16*arctan_inv(5)-4*arctan_inv(239)

def trig(x,kind):
    """Value and derivatives of order 1 and 2, including sinc(0)=1."""
    assert kind in ("sin","cos","sinc")
    x=interval(x)
    x.inside(-5,5)
    coeff=(0,1,0,-1) if kind=="sin" else (1,0,-1,0)
    out=[interval(0) for j in range(3)]
    t=interval(1)
    for n in range(111):
        for j in range(3):
            c=coeff[(n+j)%4]
            if c:
                out[j]+=c*t/(n+j+1 if kind=="sinc" else 1)
        t=t*x/(n+1)
    # Taylor to degree 110 on each derivative. Sinc is the integral of
    # cos(tx) from t=0 to 1, so all its real derivatives are bounded by 1.
    assert 5**111*S<factorial(111)
    return tuple(v+Box(-1,1) for v in out)

DIM=13
PAIRS=tuple((i,j) for i in range(DIM) for j in range(i+1))

def jet(x):
    return x if isinstance(x,Jet) else Jet(x)

class Jet:
    """Symmetric Hessian stored by lower triangular rows, no factor of 1/2."""
    __slots__=("v","g","h")
    def __init__(self,v,g=None,h=None):
        self.v=interval(v)
        self.g=[interval(0)]*DIM if g is None else g
        self.h=[interval(0)]*len(PAIRS) if h is None else h
    def dd(self,i,j):
        if i<j:
            i,j=j,i
        return self.h[i*(i+1)//2+j]
    def __add__(self,y):
        y=jet(y)
        return Jet(self.v+y.v,[a+b for a,b in zip(self.g,y.g)],
                   [a+b for a,b in zip(self.h,y.h)])
    __radd__=__add__
    def __neg__(self):
        return Jet(-self.v,[-a for a in self.g],[-a for a in self.h])
    def __sub__(self,y):
        return self+(-y)
    def __rsub__(self,y):
        return (-self)+y
    def __mul__(self,y):
        y=jet(y)
        return Jet(self.v*y.v,
                   [a*y.v+b*self.v for a,b in zip(self.g,y.g)],
                   [a*y.v+b*self.v+self.g[i]*y.g[j]+self.g[j]*y.g[i]
                    for a,b,(i,j) in zip(self.h,y.h,PAIRS)])
    __rmul__=__mul__
    def compose(self,value,d1,d2):
        return Jet(value,[d1*a for a in self.g],
                   [d1*a+d2*self.g[i]*self.g[j] for a,(i,j) in zip(self.h,PAIRS)])
    def inv(self):
        t=self.v.inv()
        return self.compose(t,-t*t,2*t*t*t)
    def __truediv__(self,y):
        return self*jet(y).inv()
    def __rtruediv__(self,y):
        return self.inv()*y
    def sqrt(self):
        t=self.v.sqrt()
        return self.compose(t,1/(2*t),-1/(4*t*t*t))
    def trig(self,kind):
        return self.compose(*trig(self.v,kind))

def var(v,i):
    z=Jet(v)
    z.g[i]=interval(1)
    return z
