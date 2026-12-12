#!/usr/bin/env python3
"""Exact palette obstruction for C7 deficit multiplicities 4,1,1,1."""
import sympy as sp
from collections import Counter
from itertools import combinations
u,v=sp.symbols("u v")
from sympy.polys.rings import ring
from sympy.polys.domains import QQ
from itertools import combinations,product
U,uu=ring('u',QQ)
K=U.to_field()
V,vv=ring('v',K)
def project(p):
    return V.from_dict({(j,):K(U.from_dict({(i,):QQ.convert(c) for (i,q),c in p.terms() if q==j})) for j in range(p.degree(v)+1)})
assert project(sp.Poly(3*u*v+u*u*v+v+u,u,v))==V(K(uu))+vv*(3*V(K(uu))+V(K(uu**2))+1)
class Q:
    __slots__=('p',)
    kernel=None
    def __init__(self,p):self.p=(p.p if isinstance(p,Q) else V(p)).rem(Q.kernel)
    def __add__(self,o):return Q(self.p+Q(o).p)
    __radd__=__add__
    def __neg__(self):return Q(-self.p)
    def __sub__(self,o):return self+-Q(o)
    def __rsub__(self,o):return Q(o)+-self
    def __mul__(self,o):return Q(self.p*Q(o).p)
    __rmul__=__mul__
    def __pow__(self,k):
        if k<0:
            a,b,g=self.p.gcdex(Q.kernel)
            assert g==V.one and (a*self.p+b*Q.kernel)==g
            return Q(a)**(-k)
        a=Q(1)
        for _ in range(k):a=a*self
        return a
    def __eq__(self,o):return self.p==Q(o).p
    def __hash__(self):return hash(self.p)
    def __bool__(self):return bool(self.p)
def add(A,B):return A[0]+B[0],A[1]+B[1]
def sub(A,B):return A[0]-B[0],A[1]-B[1]
def pp(A,B):return A[0]*B[0],A[1]*B[1]
def norm(A):return A[0]*A[1]
def mul(A,v):return A[0]*v,A[1]*v
def ns(A,B):return norm(sub(A,B))

from functools import lru_cache
from fractions import Fraction
@lru_cache(None)
def nm(f,H):
    if not f:return U.zero
    a=f.get((0,),K.zero);b=f.get((1,),K.zero)
    assert f.degree()<=1 and H.degree()==2
    n=H[(2,)]*a*a-H[(1,)]*a*b+H[(0,)]*b*b
    assert n
    p=n.numer
    if not p.degree():return U.one
    q=U.from_dict({(p.degree()-i[0],):v0 for i,v0 in p.items()})
    g=p.gcd(q).sqf_part()
    return g.monic()
def lcm(a,b):return (a*b).exquo(a.gcd(b)).monic()
from fractions import Fraction
from math import isqrt
from itertools import combinations, combinations_with_replacement, product

IIQ=1<<180
def ceil(a,b): return -((-a)//b)
class I:
    __slots__=('lo','hi')
    @staticmethod
    def rat(x):
        x=Fraction(int(x.numerator),int(x.denominator))
        return I(x.numerator*IIQ//x.denominator,ceil(x.numerator*IIQ,x.denominator))
    def __init__(self,a,b=None):
        self.lo=a; self.hi=a if b is None else b
        assert self.lo<=self.hi
    def __add__(self,o): return I(self.lo+o.lo,self.hi+o.hi)
    def __neg__(self): return I(-self.hi,-self.lo)
    def __sub__(self,o): return self+-o
    def __mul__(self,o):
        v=[self.lo*o.lo,self.lo*o.hi,self.hi*o.lo,self.hi*o.hi]
        return I(min(v)//IIQ,ceil(max(v),IIQ))
    def __truediv__(self,o):
        assert not o.zero()
        if o.hi<0:return (-self)/(-o)
        return I(min(a*IIQ//b for a in (self.lo,self.hi) for b in (o.lo,o.hi)),
                 max(ceil(a*IIQ,b) for a in (self.lo,self.hi) for b in (o.lo,o.hi)))
    def sq(self):
        tmp=[self.lo*self.lo,self.hi*self.hi]
        return I(0 if self.zero() else min(tmp)//IIQ,ceil(max(tmp),IIQ))
    def sqrt(self):
        assert self.hi>=0
        a=isqrt(max(0,self.lo)*IIQ)
        n=self.hi*IIQ
        b=isqrt(n)
        return I(a,b+int(b*b<n))
    def ov(self,o):return self.lo<=o.hi and o.lo<=self.hi
    def zero(self):return self.lo<=0<=self.hi
    def join(self,o):return I(min(self.lo,o.lo),max(self.hi,o.hi))
    def __repr__(self):return str((self.lo,self.hi))

Z=I(0); ONE=I(IIQ); HALF=I(IIQ//2); TWO=I(2*IIQ); FOUR=I(4*IIQ)
def ia(a,b): return (a[0]+b[0],a[1]+b[1])
def isu(a,b): return (a[0]-b[0],a[1]-b[1])
def imul(c,v): return (c*v[0],c*v[1])
def dot(a,b): return a[0]*b[0]+a[1]*b[1]
def cross(a,b): return a[0]*b[1]-a[1]*b[0]
def turn(a): return -a[1],a[0]
def sqnorm(a):return a[0].sq()+a[1].sq()
def norms(a):return dot(a,a)
def dists(a,b):return sqnorm(isu(a,b))
def in_box(a,b):return a[0].ov(b[0]) and a[1].ov(b[1])




def ei(f,T):
    y=Z
    for a in f.all_coeffs():y=y*T+I.rat(a)
    return y
def rn(a,b):return I(I.rat(a).lo,I.rat(b).hi)
def cc_mul(p,q):return p[0]*q[0]-p[1]*q[1],p[0]*q[1]+p[1]*q[0]
def cc_pow(p,j):
    if j<0:return cc_pow((p[0],-p[1]),-j)
    d=(ONE,Z)
    for _ in range(j):d=cc_mul(d,p)
    return d
def rotor(t,half):
    c=(ONE-t.sq())/(ONE+t.sq()); s=TWO*t/(ONE+t.sq())
    return (s,c) if half else (-c,s)

u,v=sp.symbols('u v')
A=1+u**2
B=1+u**(-2)
L=2+u+u**(-1)
H=sp.Poly(sp.expand(u**3*(L*B*v*v+(L*(A*B+1)-1)*v+L*A)),u,v)
assert sp.gcd_list(sp.Poly(H.as_expr(),v).all_coeffs())==1
print('H',H.as_expr(),flush=True)
def model():
    Q.kernel=project(H)
    u0,v0=Q(V(K(uu))),Q(vv)
    r=u0**-1;s=v0**-1
    d=[(Q(1),Q(1)),(u0,r),(u0**2,r**2),(u0**3,r**3),(v0,s),(u0*v0,r*s)]
    X=[(Q(0),Q(0))]
    for t in d:X.append(add(X[-1],t))
    edge6=mul(X[-1],Q(-1))
    assert norm(edge6)==1
    CL=list(dict.fromkeys(ns(P,Q0) for P,Q0 in combinations(X,2)))
    assert len(CL)==10
    # Explicit nonsquare discriminant cell.
    for p in (101,1009):
        for w0 in range(2,p):
            z=sp.Poly(H.as_expr().subs(u,w0),v)
            a,b,c=map(int,z.all_coeffs())
            if a*c%p and pow((b*b-4*a*c)%p,(p-1)//2,p)==p-1:
                print('irreducible witness',p,w0,(a%p,b%p,c%p),flush=True)
                return X,CL
    raise AssertionError

r0=sp.symbols('t',real=True)
def phases(p):
    rr=ring('t',QQ.algebraic_field(sp.I));Rs,ss=rr
    I0=Rs.domain.from_sympy(sp.I)
    z=-Rs.one+I0*ss;d=Rs.one+I0*ss
    out=[]
    n=p.degree()
    h=sum(c*z**i[0]*d**(n-i[0]) for i,c in p.items())
    hp=sp.Poly(h.as_expr().subs(sp.Symbol('t'),r0),r0,extension=sp.I)
    q=sp.Poly(sp.expand(hp.as_expr()).as_real_imag()[0],r0,domain=sp.QQ).gcd(sp.Poly(sp.expand(hp.as_expr()).as_real_imag()[1],r0,domain=sp.QQ))
    for f,k in q.factor_list()[1]:
        assert sp.Poly(f,r0).degree()>0
        for (a,b),n in f.intervals(eps=sp.Rational(1,10**44),inf=0,sup=sp.Rational(42,100)):
            out.append((f.monic(),a,b))
    return out
def mark(t):
    c=(ONE-t.sq())/(ONE+t.sq());s=TWO*t/(ONE+t.sq())
    u=(-c,s)
    # |S_3| = 4 sin(a/2) cos(a), and |S_1| = 2 sin(a/2).
    k=(ONE-c)*TWO    # squared modulus of S_1
    if k.zero():return 'A zero'
    g=(ONE-k*(FOUR*c.sq()+ONE))/(FOUR*k*c)
    h=ONE-g.sq()
    if h.hi<0:return 'triangle'
    si=h.sqrt()
    p=cc_mul((c,-s),(g,-si))
    d=[(ONE,Z),u,cc_pow(u,2),cc_pow(u,3),p,cc_mul(u,p)]
    pts=[(Z,Z)]
    for q in d:pts.append(ia(pts[-1],q))
    q=(-pts[-1][0],-pts[-1][1])
    ca=cc_pow(u,3);cb=cc_mul(u,p)
    def cdiv(a,b):return cc_mul(a,(b[0],-b[1]))
    turns=(u,cdiv(p,ca),cdiv(q,cb),(q[0],-q[1]))
    if any(q[1].hi<0 or q[0].lo>-HALF.lo for q in turns):return 'turn'
    ds=[dists(x,y) for x,y in combinations(pts,2)]
    if any(z.lo>IIQ for z in ds):return 'diameter'
    labs=[]
    for z in sorted(ds,key=lambda q:q.lo):
        if labs and labs[-1].ov(z):labs[-1]=labs[-1].join(z)
        else:labs.append(z)
    if len(labs)>8:return (len(labs),'palette')
    ties=tuple((i,j) for i,j in combinations(range(4),2) if turns[i][0].ov(turns[j][0]))
    boundary=tuple(i for i,q in enumerate(turns) if q[1].zero() or (q[0]+HALF).zero())
    return (len(labs),ties,boundary)

X,L0=model()
q0={nm((a-b).p,Q.kernel) for a,b in combinations(L0,2)}
r={z for q in q0 for f,_ in q.factor_list()[1] for z in phases(f)}
print('norm polynomials',len(q0),'rows',len(r),flush=True)

def boundary_factor(k):
    return sp.Poly(sp.expand((1+sp.I*r0)**k).as_real_imag()[0],r0,domain=sp.QQ).monic()
F5,F7=boundary_factor(5),boundary_factor(7)
assert F5.count_roots(0,sp.Rational(42,100))==F7.count_roots(0,sp.Rational(42,100))==1
F0=sp.Poly(r0**6+35*r0**4-29*r0**2+1,r0,domain=sp.QQ)
lhs=sp.Poly(H.as_expr().subs(v,-u**3),u,domain=sp.QQ)
h=sp.expand(sum(a*(-1+sp.I*r0)**k[0]*(1+sp.I*r0)**(lhs.degree()-k[0]) for k,a in lhs.terms()))
P0,P1=[sp.Poly(q,r0,domain=sp.QQ) for q in h.as_real_imag()]
assert P0.rem(F0).is_zero and P1.rem(F0).is_zero
cnt=Counter()
for f,lo,hi in sorted(r,key=lambda row:(row[1],str(row[0].as_expr()))):
    z=mark(rn(lo,hi))
    if z=='A zero':
        assert lo==hi==0 and f==sp.Poly(r0,r0,domain=sp.QQ)
        category=z
    elif z in ('triangle','turn','diameter'):
        category=z
    elif len(z)==2 and z[1]=='palette':
        assert z[0]>=9
        category='palette >=9'
    elif f==F0:
        assert z==(6,(),(1,))
        category='exact B zero'
    elif f==F7:
        assert z[0]==3
        category='exact regular C7'
    elif f==F5:
        assert z[0]==3 and z[2]==(2,3)
        category='exact C and D zero'
    else:
        raise AssertionError((f,z))
    cnt[category]+=1
    print('tangent',float((lo+hi)/2),category,flush=True)
assert len(q0)==43 and len(r)==21
assert cnt=={'A zero':1,'turn':11,'palette >=9':6,'exact B zero':1,'exact C and D zero':1,'exact regular C7':1}
print('outcomes',sorted(cnt.items()),flush=True)
