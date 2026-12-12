#!/usr/bin/env python3
"""AP4 one contact: C1,N0 double shared-novel reconstruction."""
import sympy as sp
from sympy.polys.fields import field
from sympy.polys.domains import QQ
from itertools import combinations,product
from collections import Counter

F,t=field('t',QQ)
rbound=sp.Rational(9,100)
def trig(k):
    q=abs(k)
    c,s=(1-t*t)/(1+t*t),2*t/(1+t*t)
    a,b=F.one,F.zero
    for _ in range(q):a,b=a*c-b*s,a*s+b*c
    return a,b if k>=0 else -b
old=[4*trig(k)[1]**2 for k in (1,2,3)]+[F.one]
A=[trig(k) for k in (-3,-1,1,3)]
profiles=[(0,3,0,3),(0,3,1,3),(0,3,2,3),(1,3,1,3),(1,3,2,3),(2,3,2,3)]

def radical(w):
    # sqrt(w)=±K sqrt(H); sign immaterial to the subsequent norm only.
    c,part=(w.numer*w.denom).factor_list()
    square=F.one
    H=F(c)
    for p,e in part:
        square*=F(p)**(e//2)
        if e%2:H*=F(p)
    return square/F(w.denom),H

def alg_Q(profile,H0=None):
    i,j,k,l=profile
    c,s=trig(j-i)
    cm,sm=trig(i+j-3)
    y=(old[k]-old[l])/(4*s)
    radical_value=old[k]-(y+s)**2
    K,H=radical(radical_value)
    return ((c*cm-y*sm,-K*cm),(c*sm+y*cm,-K*sm)),H

def branch(prof,pair):
    q,H=alg_Q(prof)
    def z(a):return a,F.zero
    def ad(a,b):return a[0]+b[0],a[1]+b[1]
    def su(a,b):return a[0]-b[0],a[1]-b[1]
    def sc(a,c):return a[0]*c,a[1]*c
    def mu(a,b):return a[0]*b[0]+H*a[1]*b[1],a[0]*b[1]+a[1]*b[0]
    def sq(a):return mu(a,a)
    def ab(v):return ad(sq(v[0]),sq(v[1]))
    def un(i):
        return ab(tuple(su(a,z(b)) for a,b in zip(q,A[i])))
    ns=[i for i in range(4) if i not in prof[:2]]
    U1,U2=map(un,ns)
    i,j=pair
    c,s=trig(j-i)
    cm,sm=trig(i+j-3)
    y=sc(su(U1,U2),1/(4*s))
    Hp=su(U1,sq(ad(y,z(s))))
    p=(su(z(cm*c),sc(y,sm)),ad(z(sm*c),sc(y,cm)))
    v=(-cm,-sm)
    d=(su(p[0],q[0]),ad(p[1],q[1]))
    n=su(ad(ab(d),Hp),z(F.one))
    m=sc(ad(sc(d[0],v[0]),sc(d[1],v[1])),2)
    w=su(sq(n),mu(Hp,sq(m)))
    f=w[0]*w[0]-H*w[1]*w[1]
    f=f.numer
    p0=F.ring.gens[0]
    for v0 in (p0,1-p0,1+p0,1+p0*p0):
        while f and not f.rem(v0):f=f.exquo(v0)
    return f

def records():
    for j,q in enumerate(profiles):
        r,s=[i for i in range(4) if i not in q[:2]]
        for k,l in combinations(range(4),2):
            if l-k==s-r:continue
            f=branch(q,(k,l))
            if not f:
                print("IDENTITY",j,k,l,flush=True)
                yield j,(k,l),None
                continue
            poly=sp.Poly(f.as_expr())
            I=poly.intervals(eps=sp.Rational(1,10**35),inf=0,sup=rbound)
            print("branch",(j,k,l),"degree",f.degree(),"rows",len(I),flush=True)
            yield j,(k,l),I

from fractions import Fraction
from math import isqrt
from itertools import combinations, combinations_with_replacement, product

Q=1<<150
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
def ev(p,x):
    if not p:return Z
    a=Z
    for j in range(p.degree(),-1,-1):
        a=a*x+I.rat(p.get((j,),0))
    return a


def feval(w,ti):
    return ev(w.numer,ti)/ev(w.denom,ti)

def arc_box(ti):
    return [tuple(feval(w,ti) for w in trig(j)) for j in (-3,-1,1,3)]

def intersect(ti,pair,L):
    i,j=pair
    c,s=map(lambda v:feval(v,ti),trig(j-i))
    cm,sm=map(lambda v:feval(v,ti),trig(i+j-3))
    y=(L[0]-L[1])/(FOUR*s)
    r=L[0]-(y+s).sq()
    if r.hi<0:return None
    x=c-r.sqrt()
    return cm*x-sm*y,sm*x+cm*y

def geometry(j,pair,lo,hi):
    ti=I(I.rat(lo).lo,I.rat(hi).hi)
    a3=feval(trig(3)[1],ti)
    if a3.lo>=Q//2:return 'arc'
    arc=arc_box(ti)
    ol=[feval(w,ti) for w in old]
    profile=profiles[j]
    q=intersect(ti,profile[:2],[ol[i] for i in profile[2:]])
    if q is None:return 'two-old discriminant'
    qd=[dists(q,x) for x in arc]
    qn=[qd[i] for i in range(4) if i not in profile[:2]]
    p=intersect(ti,pair,qn)
    if p is None:return 'zero-old discriminant'
    if max(sqnorm(p).lo,sqnorm(q).lo)>=Q:return 'center radius'
    if max(cross(arc[0],p).lo,cross(arc[0],q).lo)>=0:return 'outer rays'
    d=[dists(p,x) for x in arc]
    if max(a.lo for a in d+qd)>Q:return 'diameter bound'
    if d[-1].lo>=Q:return 'noncontact'
    if not qd[-1].ov(ONE):return 'missing contact'
    Qr=(q[0],-q[1])
    if not dists(p,Qr).ov(ONE):return 'wrong sqrt branch'
    pal=ol+d
    if not all(any(r.ov(z) for z in pal) for r in (sqnorm(p),sqnorm(q))):
        return 'radial palette'
    return 'unresolved'

def main():
    total=Counter()
    for j,pair,rows in records():
        assert rows is not None
        tally=Counter()
        for (lo,hi),mult in rows:
            if hi<=0 or lo>=rbound:continue
            ans=geometry(j,pair,lo,hi)
            tally[ans]+=1
        total.update(tally)
        print('outcomes',sorted(tally.items(),key=str),flush=True)
    assert sum(total.values())==50 and 'unresolved' not in total
    print('all outcomes',sorted(total.items(),key=str),flush=True)
if __name__=='__main__':main()
