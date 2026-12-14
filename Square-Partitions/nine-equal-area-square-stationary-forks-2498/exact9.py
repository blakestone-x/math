"""Fixed-denominator outward arithmetic and automatic differentiation."""
from math import factorial
from fractions import Fraction as F
from functools import lru_cache

Q=10**56
class I:
    __slots__='a','b'
    def __init__(self,a,b):
        assert type(a)==int and type(b)==int and a<=b
        self.a=a;self.b=b
    def __neg__(self):return I(-self.b,-self.a)
    def __add__(self,t):
        if not isinstance(t,I):t=pt(t)
        return I(self.a+t.a,self.b+t.b)
    __radd__=__add__
    def __sub__(self,t):return self+(-t)
    def __rsub__(self,t):return -self+t
    def __mul__(self,t):
        if type(t)==int:
            return I(self.a*t,self.b*t)if t>=0 else I(self.b*t,self.a*t)
        if not isinstance(t,I):t=pt(t)
        x,y=self.a,self.b;z,w=t.a,t.b
        a=x*z,x*w,y*z,y*w
        return I(min(a)//Q,-((-max(a))//Q))
    __rmul__=__mul__
    def __truediv__(self,d):
        assert type(d)==int and d>0
        return I(self.a//d,-((-self.b)//d))
    def mag(self):return max(abs(self.a),abs(self.b))
    def inside(self,a,b):return a*Q<self.a and self.b<b*Q


def pt(x):
    if type(x)==int:return I(x*Q,x*Q)
    if isinstance(x,I):return x
    t=F(x)*Q
    return I(t//1,-((-t)//1))

def atan(q):
    a=sum(F((-1)**j,(2*j+1)*q**(2*j+1))for j in range(44))
    return I(pt(a).a,pt(a+F(1,89*q**89)).b)
PI=16*atan(5)-4*atan(239)

@lru_cache(None)
def coeff(name):
    assert name in ('S','C','H','A')
    d=int(name in ('S','A'))
    h={'S':0,'C':0,'H':1,'A':2}[name]
    return [pt(F((-1)**j*(2**(2*j+d)if name=='A' else 1),factorial(2*j+d+h)))
            for j in range(31,-1,-1)]

def trig(name,t):
    # Simultaneous Horner evaluation of the series and its derivative.
    assert t.mag()<=Q*(1 if name=='A' else 2)
    z=t*t
    s=ds=pt(0)
    for a in coeff(name):
        ds=ds*z+s
        s=s*z+a
    ds=ds*t*2
    if name in ('S','A'):
        ds=ds*t+s
        s=s*t
    assert 2*65*2**64*Q<factorial(64)
    tail=I(-1,1)
    return s+tail,ds+tail

class Jet:
    def __init__(self,v,g=None):
        self.v=pt(v)
        self.g={}if g is None else g
    def __neg__(self):return Jet(-self.v,{i:-u for i,u in self.g.items()})
    def __add__(self,b):
        if not isinstance(b,Jet):return Jet(self.v+b,self.g)
        g=dict(self.g)
        for i,u in b.g.items():g[i]=g.get(i,pt(0))+u
        return Jet(self.v+b.v,g)
    __radd__=__add__
    def __sub__(self,b):return self+(-b)
    def __rsub__(self,b):return -self+b
    def __mul__(self,b):
        if not isinstance(b,Jet):return Jet(self.v*b,{i:u*b for i,u in self.g.items()})
        g={i:u*b.v for i,u in self.g.items()}
        for i,u in b.g.items():g[i]=g.get(i,pt(0))+u*self.v
        return Jet(self.v*b.v,g)
    __rmul__=__mul__
    def __truediv__(self,d):return Jet(self.v/d,{i:u/d for i,u in self.g.items()})

def jets(name,x):
    v,d=trig(name,x.v)
    return Jet(v,{i:a*d for i,a in x.g.items()})
def vals(name,x):return trig(name,x)[0]

def inverse(rows):
    # Only proposes a preconditioner, rounded to 12 places.
    n=len(rows)
    def approx(v):return F(round(F(v.a+v.b,2*Q)*10**12),10**12)
    a=[[approx(z.g.get(i,pt(0)))for i in range(n)]+[F(int(i==j))for i in range(n)]
       for j,z in enumerate(rows)]
    for i in range(n):
        k=max(range(i,n),key=lambda k:abs(a[k][i]))
        a[i],a[k]=a[k],a[i]
        t=a[i][i];assert t
        a[i]=[v/t for v in a[i]]
        for k in range(n):
            if i!=k and a[k][i]:a[k]=[v-a[k][i]*w for v,w in zip(a[k],a[i])]
    return [[pt(F(round(v*10**12),10**12))for v in row[n:]]for row in a]
