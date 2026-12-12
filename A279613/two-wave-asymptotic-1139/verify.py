"""A279613 connection certificate. Python 3, standard library only; run without -O."""
from fractions import Fraction as F
from math import factorial,comb
if not __debug__:
    raise RuntimeError("assertions required")

class K:  # a + b sqrt(-3)
    def __init__(self,a,b=0): self.a,self.b=F(a),F(b)
    def __add__(self,v):
        if not isinstance(v,K): v=K(v)
        return K(self.a+v.a,self.b+v.b)
    __radd__=__add__
    def __neg__(self): return K(-self.a,-self.b)
    def __sub__(self,v): return self+(-v)
    def __rsub__(self,v): return -self+v
    def __mul__(self,v):
        if not isinstance(v,K): return K(self.a*v,self.b*v)
        return K(self.a*v.a-3*self.b*v.b,self.a*v.b+self.b*v.a)
    __rmul__=__mul__
    def __truediv__(self,v):
        if not isinstance(v,K): return K(self.a/v,self.b/v)
        return (self*K(v.a,-v.b))/(v.a**2+3*v.b**2)

class I:
    def __init__(self,l,h=None):
        self.l,self.h=F(l),F(l if h is None else h)
        assert self.l<=self.h
    def __neg__(self): return I(-self.h,-self.l)
    def __add__(self,v):
        if not isinstance(v,I): v=I(v)
        return I(self.l+v.l,self.h+v.h)
    __radd__=__add__
    def __sub__(self,v): return self+(-v)
    def __rsub__(self,v): return -self+v
    def __mul__(self,v):
        if not isinstance(v,I): v=I(v)
        a=[x*y for x in (self.l,self.h) for y in (v.l,v.h)]
        return I(min(a),max(a))
    __rmul__=__mul__
    def __truediv__(self,v):
        if not isinstance(v,I): v=I(v)
        assert v.l*v.h>0
        return self*I(1/v.h,1/v.l)
    def trim(self):
        d=10**26
        return I((self.l*d)//1,-((-self.h*d)//1))/d
    def check(self,label,lo,hi):
        assert F(lo)<self.l<=self.h<F(hi)
        print(lo,'<',label,'<',hi)

class Box:  # rectangular a+bi
    def __init__(self,a,b): self.a,self.b=a.trim(),b.trim()
    def __add__(self,v): return Box(self.a+v.a,self.b+v.b)
    def __neg__(self): return Box(-self.a,-self.b)
    def __sub__(self,v): return self+(-v)
    def __mul__(self,v):
        if isinstance(v,Box): return Box(self.a*v.a-self.b*v.b,self.a*v.b+self.b*v.a)
        return Box(self.a*v,self.b*v)
    def __truediv__(self,v):
        if isinstance(v,Box): return (self*Box(v.a,-v.b))/(v.a*v.a+v.b*v.b)
        return Box(self.a/v,self.b/v)

sqrt3=I('1.73205080756887729352744634','1.73205080756887729352744635')
cbrt3=I('1.44224957030740838232163831','1.44224957030740838232163832')
assert sqrt3.l**2<3<sqrt3.h**2 and cbrt3.l**3<3<cbrt3.h**3
N=600
assert 3**50*F(5,6)**(N+1)<F(1,10**22)
err=I(-1,1)/10**22
def enclose(y): return Box(y.a+err,sqrt3*y.b+err)
r=K(-13,3)/98
c=49*r*r
d=1-c
assert d.a**2+3*d.b**2>F(74,100)**2

def match(at_origin,s=F(0)):
    if at_origin:
        z=F(2,3)
        def poly(j,u):
            return [K(u*u),r*(39*u*u+26*u+7)/3,c*(u+F(2,3))**2][j]
        degree=2
    else:
        z=F(1,3)
        h=[d,c-2*d,d-2*c,c]
        f=[2*d/3,(4*c-4*d)/3-d,(2*d-8*c)/3-c+d,4*c/3+c]
        g=[K(0),7*r/3+4*c/9,-7*r/3-8*c/9,4*c/9]
        def poly(j,u): return h[j]*u*(u-1)+f[j]*u+g[j]
        degree=3
    assert poly(0,s).a==poly(0,s).b==0
    v=[K(1)]
    a,b=K(1),K(0)
    for n in range(1,N+1):
        v.append(-sum(poly(j,n+s-j)*v[-j] for j in range(1,min(n,degree)+1))/poly(0,n+s))
        a+=v[-1]*z**n
        b+=v[-1]*n*z**n
    return enclose(a),enclose(b)

a,b=match(True)
u,v=match(False)
p,q=match(False,F(1,3))
q=q+p/3
den=u*q-v*p
A=(a*q+b*p/2)/den
B=((-u*b/2-a*v)/den)*cbrt3
A.a.check("Re A","1.90413795376","1.90413795377")
A.b.check("Im A","-0.59274627085","-0.59274627084")
B.a.check("Re B","-1.04030879591","-1.04030879590")
B.b.check("Im B","0.55744485412","0.55744485413")

def gam(k):
    m=300
    area=sum(F(3*(-1)**j*4**(3*j+k),(3*j+k)*factorial(j)) for j in range(m))
    rem=F(3*4**(3*m+k),(3*m+k)*factorial(m))
    return I(area-rem,area+rem+F(1,2**64)).trim()
C=A*A*B*(-2)/gam(2)
D=A*B*B*(-4)/gam(1)
C.a.check("Re C","3.17259918778","3.17259918779")
C.b.check("Im C","-6.16434591876","-6.16434591875")
D.a.check("Re D","-1.16695959585","-1.16695959584")
D.b.check("Im D","3.98034939581","3.98034939582")
(D/C).b.check("Im(D/C)","0.112","0.114")
amp2=C.a*C.a+C.b*C.b
assert F("6.93285988697")**2<amp2.l<=amp2.h<F("6.93285988698")**2
print("6.93285988697 < |C| < 6.93285988698")
def atan(x):
    assert 0<x.l<=x.h<F(3,5)
    y=x
    a=I(0)
    for j in range(60):
        a+=y/(2*j+1)
        y=(-y*x*x).trim()
    return a+I(0,y.h)/121
phase=atan(C.a/(-C.b))-8*atan(I(1)/5)+2*atan(I(1)/239)
phase.check("arg C","-1.09548231843","-1.09548231842")
print("PASS")

def add(*ps):
    v=[0]*max(map(len,ps))
    for p in ps:
        for j,x in enumerate(p): v[j]+=x
    return v
def mul(*ps):
    v=[1]
    for p in ps:
        w=[0]*(len(p)+len(v)-1)
        for j,x in enumerate(p):
            for k,y in enumerate(v): w[j+k]+=x*y
        v=w
    return v
def theta(p): return [j*x for j,x in enumerate(p)]
H=[1,13,49]
J=mul([F(2,3)],theta(H))
L=[0,F(7,3),F(196,9)]
rows=[[[1],[0],[0],[0]]]
for k in range(4):
    a=rows[-1]
    b=[[0] for _ in range(4)]
    for j,u in enumerate(a):
        b[j]=add(b[j],mul(theta(u),H),mul([-k],u,theta(H)),mul([-j],u,J))
        if j: b[j-1]=add(b[j-1],mul([-j],u,L))
        if j<3: b[j+1]=add(b[j+1],mul([3-j],u,H))
    rows.append(b)
P=[7,32,58,52,26]
Q=[18,0,268,0,267]
R=[343,-1568,2842,-2548,1274]
for j in range(4):
    residual=[0]
    for i,(poly,shift) in enumerate([([0,0,0,0,1],0),(P,0),(Q,1),(R,2),([0,0,0,0,2401],2)]):
        for k in range(5):
            w=sum(comb(m,k)*shift**(m-k)*poly[m] for m in range(k,5))
            residual=add(residual,mul([0]*i+[w],rows[k][j],*([H]*(4-k))))
    assert not any(residual)
print("Symmetric cube: all four polynomial identities PASS")
def value(p,n): return sum(x*n**j for j,x in enumerate(p))
u=[1]
for n in range(1000):
    v=-sum(w*u[n-i] for i,w in enumerate([value(P,n),value(Q,n),value(R,n),2401*(n-1)**4]) if i<=n)
    b,rem=divmod(v,(n+1)**4)
    assert rem==0
    u.append(b)
assert u[:21]==[1,-7,42,-231,1155,-4998,15827,-791,-566244,6506955,-53524611,369879930,-2218053747,11306008875,-43772711220,55203364377,1172838094533,-16542312772356,150992704165079,-1130142960861845,7290759457923816]
print("OEIS 21-term check; exact recurrence through n=1000 PASS")
