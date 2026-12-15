from fractions import Fraction as F
from itertools import combinations
import sympy as s

x = s.symbols("x")
D=1+x
B=1-x
p=D*D-1
def H(Z,W):
    return (4*Z-(p-Z)**2)*(4*W-(p-W)**2)-(p+Z)**2*(p+W)**2
rows=[
    (3*x**9+22*x**8+59*x**7+40*x**6-146*x**5-156*x**4+327*x**3+44*x**2-43*x-6,
      4*x**5*(1+x)**2*(2+x)**4/((1-x)**4*(3+x)**2*(1+3*x)**2)),
    (4*x**7+16*x**6+7*x**5+24*x**4+126*x**3+21*x**2-15*x-3,
      16*x**3*(1+x)**2*(2+x)**2/((1-x)**2*(3+x)**2*(1+3*x)**2)),
    (4*x**6+27*x**5-46*x**4-15*x**3+40*x**2+5*x-6,
      4*x**5*(1+x)**2*(2+x)**4/((1-x)**4*(4*x+3)**2)),
    (4*x**5-8*x**4+4*x**3+18*x**2+3*x-3,
      16*x**3*(1+x)**2*(2+x)**2/((1-x)**2*(4*x+3)**2))
]
for i,(P,A) in enumerate(rows):
    k=(4*B*B-B**4/D**2) if i<2 else B*B*(p+4-B*B)
    W=p*p if i%2==0 else B*B
    assert s.cancel(H(p*p/k,W)+P*A)==0
    assert sum(c*s.Rational(1,25)**e[0] for e,c in s.Poly(P,x).terms() if c>0)<1
assert F(82,100)**2+F(494,1000)**2<1-F(51,625)

class I:
    def __init__(self,a,b=None):
        self.a=F(a);self.b=F(a if b is None else b)
        assert self.a<=self.b
    @staticmethod
    def wrap(x):
        return x if isinstance(x,I) else I(x)
    def __add__(self,y):
        y=I.wrap(y);return I(self.a+y.a,self.b+y.b)
    __radd__=__add__
    def __neg__(self):return I(-self.b,-self.a)
    def __sub__(self,y):return self+-I.wrap(y)
    def __rsub__(self,y):return I.wrap(y)+-self
    def __mul__(self,y):
        y=I.wrap(y);p=[a*b for a in [self.a,self.b] for b in [y.a,y.b]];return I(min(p),max(p))
    __rmul__=__mul__
    def __repr__(self):
        return str((float(self.a),float(self.b)))
Q=(F(0), F(0))
D=F(103,100); V=(D,F(0))
C=F(9999,10001); S=F(200,10001)
P=(D-C,S); T=(C,S)
def mk_meet(X,Y,r,klo,khi,sgn):
    a,b=(Y[0]-X[0],Y[1]-X[1])
    j=a*a+b*b
    assert F(klo)**2<r*r/j-F(1,4)<F(khi)**2
    k=I(klo,khi)
    return ((X[0]+Y[0])/2+sgn*k*b,(X[1]+Y[1])/2-sgn*k*a)
U=mk_meet(Q,P,D,"28.4321683","28.4321684",1)
E=mk_meet(V,T,F(1),"27.6037869","27.6037870",-1)
d=2*C-D
assert d<2-D and d*d>2-D*D and d>F("0.969600")
names=['Q','E','U','V','F','P']; X=[tuple(map(I.wrap,pt)) for pt in [Q,E,U,V,T,P]]
low={frozenset(i):v for i,v in {
    "QE":(".94478",".94481"), "QP":(".03621",".03623"),
    "EU":(".12335",".12339"), "EP":(".94810",".94814"),
    "UV":(".95884",".95888"), "UF":(".96315",".96320"),
    "VF":(".03621",".03623")
}.items()}
for i,j in combinations(range(6),2):
    a,b=X[i],X[j]
    k=frozenset((names[i],names[j]))
    if k in low:
        r,t=map(F,low[k])
        dist2=sum((a[k]-b[k])*(a[k]-b[k]) for k in range(2))
        assert r*r<dist2.a<=dist2.b<t*t<d*d and r>F("0.035")
for i in range(6):
    j=(i+1)%6
    for k in range(6):
        if k not in [i,j]:
            A,B,V=X[i],X[j],X[k]
            cross=(B[0]-A[0])*(V[1]-A[1])-(B[1]-A[1])*(V[0]-A[0])
            assert cross.a>0
assert D*D-1 < F("0.035")*(F("0.035")+F("1.73"))
print("PASS all four endpoint polynomials and exact rational convex mixed occupied local witness")

# Original populated-column and strict angle margins.
s=s.symbols("sigma")
D1=1+s
p1=D1**2-1
assert (D1*(p1-2*s**2)-p1+s**3).expand()==0
assert F(1732,1000)**2<3
assert F(1732,2000)-F(51,1250)>F(4,5)
assert F(49,51)>F(5,8)
for e in range(201):
    assert 1+e-min(e,2)>=F(e,2)
for n in (25,26):
    for R in range(8,n+1):
        for h in range(4,n+1):
            for occupied in range(h+1):
                c=2*occupied
                e=n-(R+3*h-4)-c-(h-occupied)
                if e>=0: assert e<=6 and e//2<=R-4
print("PASS original positive-angle sign and populated-column rebate bounds")
