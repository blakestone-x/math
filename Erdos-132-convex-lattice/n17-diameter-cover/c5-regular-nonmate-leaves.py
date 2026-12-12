#!/usr/bin/env python3
"""Regular pentagon: non-isometric contact-only leaf pairs."""
import sympy as sp
from sympy.polys.rings import ring
from sympy.polys.domains import QQ
from itertools import combinations,permutations,product
from collections import Counter
from functools import lru_cache

SR=sp.sqrt(10-2*sp.sqrt(5))/4
K=QQ.algebraic_field(SR)
R,t=ring('t',K)
one=R.one
s=R(K.from_sympy(SR));c=R(K.from_sympy(sp.Rational(3,2)))-2*s*s
unit=R.one
d=1+t*t
ell=4*s*c
D=ell*ell

def add(a,b):return a[0]+b[0],a[1]+b[1]
def sub(a,b):return a[0]-b[0],a[1]-b[1]
def scl(a,v):return a*v[0],a*v[1]
def mulc(a,b):return a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0]
def dot(a,b):return a[0]*b[0]+a[1]*b[1]
def nc(a):return dot(a,a)
def cross(a,b):return a[0]*b[1]-a[1]*b[0]
def tr(A):return (A[0][0],A[1][0]),(A[0][1],A[1][1])
def mat(A,v):return dot(A[0],v),dot(A[1],v)
def adj(A):return (A[1][1],-A[0][1]),(-A[1][0],A[0][0])
S=[(one,R.zero)]
v=mulc((c,s),(c,s))
for _ in range(4):S.append(mulc(S[-1],v))
assert all(nc(x)==one for x in S)
assert nc(sub(S[0],S[2]))==D
X=(1-ell+(1+ell)*t*t,2*ell*t)

@lru_cache(None)
def flip(a):
    z=a.to_list()
    return K([-x if (len(z)-1-j)%2 else x for j,x in enumerate(z)])
@lru_cache(None)
def swap(a):
    z=a.to_list()
    assert all(not x for j,x in enumerate(z) if (len(z)-1-j)%2)
    zz=[QQ.zero]*(4-len(z))+z
    return K([QQ.zero,-zz[1],QQ.zero,zz[3]+QQ(5,4)*zz[1]])
def rqnorm(f):
    b=f*R.from_dict({k:flip(v) for k,v in f.items()})
    c0=b*R.from_dict({k:swap(v) for k,v in b.items()})
    return sp.Poly(c0.as_expr(),sp.Symbol('t'),domain=QQ)
def clean(f):
    for v in (t,1-t,1+t,1+t*t):
        while f and not f.rem(v):f=f.exquo(v)
    return f
def model(j,pp,qq):
    U=tuple(sub(S[0],S[i]) for i in pp)
    V=tuple(sub(S[j],S[i]) for i in qq)
    E=cross(*V)
    assert E and E.degree()==0
    C=tr(tuple(mat(adj(V),v) for v in tr(U)))
    detU=cross(*U)
    assert detU
    X1=mat(C,X)
    g=nc(sub(X1,scl(E*d,S[j])))-E*E*D*d*d
    if not g:
        assert dot(C[0],C[1])==R.zero and nc(C[0])==E*E and nc(C[1])==E*E
        assert mat(C,S[0])==scl(E,S[j])
    return clean(g),E,X1
def records():
    bound=sp.Rational(4,25)
    for j in (1,2):
        for pp in combinations(range(1,5),2):
            for qq in permutations([i for i in range(5) if i!=j],2):
                f,E,X1=model(j,pp,qq)
                if not f:
                    yield j,pp,qq,None
                else:
                    g=rqnorm(f)
                    rr=g.intervals(eps=sp.Rational(1,10**40),inf=-bound,sup=bound)
                    yield j,pp,qq,(E,X1,g.gcd(RB),rr)

from fractions import Fraction
from math import isqrt
from itertools import combinations, combinations_with_replacement, product

Q=1<<180
def ceil(a,b): return -((-a)//b)
class I:
    __slots__=('lo','hi')
    @staticmethod
    def rat(x):
        x=Fraction(int(x.numerator),int(x.denominator))
        return I(x.numerator*Q//x.denominator,ceil(x.numerator*Q,x.denominator))
    def __init__(self,a,b=None):
        self.lo=a; self.hi=a if b is None else b
        assert self.lo<=self.hi
    def __add__(self,o): return I(self.lo+o.lo,self.hi+o.hi)
    def __neg__(self): return I(-self.hi,-self.lo)
    def __sub__(self,o): return self+-o
    def __mul__(self,o):
        v=[self.lo*o.lo,self.lo*o.hi,self.hi*o.lo,self.hi*o.hi]
        return I(min(v)//Q,ceil(max(v),Q))
    def __truediv__(self,o):
        assert not o.zero()
        if o.hi<0:return (-self)/(-o)
        return I(min(a*Q//b for a in (self.lo,self.hi) for b in (o.lo,o.hi)),
                 max(ceil(a*Q,b) for a in (self.lo,self.hi) for b in (o.lo,o.hi)))
    def sq(self):
        tmp=[self.lo*self.lo,self.hi*self.hi]
        return I(0 if self.zero() else min(tmp)//Q,ceil(max(tmp),Q))
    def sqrt(self):
        assert self.hi>=0
        a=isqrt(max(0,self.lo)*Q)
        n=self.hi*Q
        b=isqrt(n)
        return I(a,b+int(b*b<n))
    def ov(self,o):return self.lo<=o.hi and o.lo<=self.hi
    def zero(self):return self.lo<=0<=self.hi
    def join(self,o):return I(min(self.lo,o.lo),max(self.hi,o.hi))
    def __repr__(self):return str((self.lo,self.hi))

Z=I(0); ONE=I(Q); HALF=I(Q//2); TWO=I(2*Q); FOUR=I(4*Q)
def add(a,b): return (a[0]+b[0],a[1]+b[1])
def sub(a,b): return (a[0]-b[0],a[1]-b[1])
def mul(c,v): return (c*v[0],c*v[1])
def dot(a,b): return a[0]*b[0]+a[1]*b[1]
def cross(a,b): return a[0]*b[1]-a[1]*b[0]
def turn(a): return -a[1],a[0]
def sqnorm(a):return a[0].sq()+a[1].sq()
def norms(a):return dot(a,a)
def dists(a,b):return sqnorm(sub(a,b))
def in_box(a,b):return a[0].ov(b[0]) and a[1].ov(b[1])



def cv(x):
    y=Z
    for v in x.to_list():
        y=y*SI+I.rat(v)
    return y
s5=I(5*Q).sqrt()
cs=HALF*HALF*(ONE+s5)
SI=(ONE-cs.sq()).sqrt()
def ev(p,t0):
    z=Z
    if p:
        for i in range(p.degree(),-1,-1):
            z=z*t0+cv(p.get((i,),K.zero))
    return z
AR=[tuple(ev(z,Z) for z in A) for A in S]
D0=ev(D,Z)
s10=HALF*HALF*(s5-ONE)
tmax=s10/(ONE+HALF*D0.sqrt())
def bc(lo,hi):return I(I.rat(lo).lo,I.rat(hi).hi)
RB=rqnorm(clean(nc(X)-d*d))
assert RB.count_roots(-sp.Rational(4,25),sp.Rational(4,25))==2

def geometry(j,E,X1,c0,lo,hi):
    if c0.degree()>0 and c0.count_roots(lo,hi):return 'exact radius boundary'
    ti=bc(lo,hi)
    if ti.lo>=tmax.hi or ti.hi<=-tmax.hi:return 'radius parameter'
    e=ev(E,ti);df=ev(d,ti)
    P=tuple(ev(x,ti)/df for x in X)
    R0=tuple(ev(x,ti)/(e*df) for x in X1)
    if max(sqnorm(P).lo,sqnorm(R0).lo)>=Q:return 'radius'
    if not dists(R0,AR[j]).ov(D0):return 'conjugate'
    ds=[dists(x,a) for x in (P,R0) for a in AR]
    if any(v.lo>D0.hi for v in ds+[dists(P,R0)]): return 'diameter'
    return 'unresolved'

def run():
    totals=Counter()
    for j,pp,qq,out in records():
        if out is None:
            totals['dihedral identity']+=1
            continue
        E,X1,c0,rr=out
        totals['quartic']+=1
        for (lo,hi),_ in rr:
            a=geometry(j,E,X1,c0,lo,hi)
            if a=='unresolved':print('unresolved',j,pp,qq,float((lo+hi)/2),flush=True)
            totals[a]+=1
    assert totals==Counter({'conjugate':16,'dihedral identity':24,'exact radius boundary':40,'quartic':120,'radius':104})
    print(sorted(totals.items()),flush=True)
if __name__=='__main__':run()
