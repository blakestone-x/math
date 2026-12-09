#!/usr/bin/env python3
"""AP4 contact with two old nonunit incidences: one phase, exact extension cap."""
from collections import Counter, defaultdict
import sympy as sp
from sympy.polys.rings import ring
from sympy.polys.domains import QQ

P,t=ring('t', QQ)
T=(1+t*t)**3
S=2*t*(1+t*t)**2
C=(1-t*t)*(1+t*t)**2
S3=3*S-4*(2*t)**3
C3=4*(1-t*t)**3-3*C
K=C-C3
S2=4*t*(1-t*t)*(1+t*t)
sz=[4*S*S,4*S2*S2,4*S3*S3,T*T]
rbound=sp.Rational(9,100)
def clean(g):
    for p in (t,1+t*t,1-t,1+t):
        while g and not g.rem(p): g=g.exquo(p)
    return g

SS=[-S3,-S,S,S3]
CC=[C3,C,C,C3]

import itertools
from itertools import product
from collections import Counter
S2=4*t*(1-t*t)*(1+t*t)
C2=(1+t*t)**3-8*t*t*(1+t*t)
sinN={0:P.zero,1:S,2:S2,3:S3,-1:-S,-2:-S2,-3:-S3}
cosN={0:T,1:C,2:C2,3:C3,-1:C,-2:C2,-3:C3}
profiles=[(0,3,0,3),(0,3,1,3),(0,3,2,3),(1,3,1,3),(1,3,2,3),(2,3,2,3)]
non=[(0,2,0,1),(0,3,0,2),(0,2,1,2),(0,3,1,2),(1,3,1,2)]

def add(a,b):return a[0]+b[0],a[1]+b[1]
def sub(a,b):return a[0]-b[0],a[1]-b[1]
def scl(c,a):return c*a[0],c*a[1]
def dot(a,b):return a[0]*b[0]+a[1]*b[1]
def conj(a):return a[0],-a[1]

def model(profile,reflect=False):
    i,j,k,l=profile
    sd=sinN[j-i];cd=cosN[j-i]
    m=i+j-3
    sm=sinN[m];cm=cosN[m]
    D=4*T*sd
    Y=sz[k]-sz[l]
    X=4*sd*cd
    H=16*sd**2*sz[k]-(Y+4*sd**2)**2
    R=(X*cm-Y*sm,X*sm+Y*cm)
    V=(-cm,-sm)
    if reflect:
        R=conj(R);V=conj(V)
    return R,V,H,D

def equation(a,b):
    R,V,H,D=model(a)
    Q,W,I,J=model(b,True)
    O=sub(scl(J,R),scl(D,Q))
    U=scl(J,V);Z=scl(-D,W);den=D*J*T
    c0=dot(O,O)+H*dot(U,U)+I*dot(Z,Z)-den**2
    c1=2*dot(O,U);c2=2*dot(O,Z);c3=2*dot(U,Z)
    L=c0*c0+c1*c1*H-I*(c2*c2+c3*c3*H)
    M=2*(c0*c1-I*c2*c3)
    f=clean(L*L-H*M*M)
    assert f
    return f

def ledger():
    for i,j in product(range(len(profiles)),range(len(non))):
        f=equation(profiles[i],non[j])
        fs=f.factor_list()[1]
        keep=[]
        for g,_ in fs:
            p=sp.Poly(g.as_expr())
            for (lo,hi),_ in p.intervals(eps=sp.Rational(1,10**40),inf=0,sup=rbound):
                if hi<=0 or lo>=rbound:continue
                keep.append((g.monic(),lo,hi))
        print((i,j),"eliminant",f.degree(),"phase rows",len(keep),"degrees",sorted(set(k[0].degree() for k in keep)),flush=True)
        yield i,j,keep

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


def group_intervals(vals):
    out=[]
    for x in sorted(vals,key=lambda x:(x.lo,x.hi)):
        if out and out[-1].ov(x):out[-1]=out[-1].join(x)
        else:out.append(x)
    return out

def coord(profile,rev,ti,f):
    w,v,p,d=model(profile,rev)
    R=ev(p,ti) if p.rem(f) else Z
    if R.hi<0:return None
    y=R.sqrt()
    den=ev(d*T,ti)
    return tuple((ev(a,ti)+ev(b,ti)*y)/den for a,b in zip(w,v))

def filter_geometry(i,j,f,lo,hi):
    ti=I(I.rat(lo).lo,I.rat(hi).hi)
    RT=ev(T,ti)
    g=2*S3-T
    if not g.rem(f) or ev(g,ti).lo>=0:
        return 'arc'
    p=coord(profiles[i],False,ti,f)
    q=coord(non[j],True,ti,f)
    if p is None or q is None:return 'radius discriminant'
    if min(sqnorm(p).lo,sqnorm(q).lo)>=Q or max(sqnorm(p).lo,sqnorm(q).lo)>=Q:
        return 'center radius'
    aa=[(ev(c,ti)/RT,ev(s,ti)/RT) for c,s in zip(CC,SS)]
    if cross(aa[0],p).lo>=0 or cross(aa[3],q).hi<=0:
        return 'outer rays'
    known=[ev(d,ti)/RT.sq() for d in sz]+[sqnorm(p),sqnorm(q)]
    a=[dists(p,v) for v in aa]
    b=[dists(q,v) for v in aa]
    if max(v.lo for v in a+b)>Q:return 'diameter bound'
    if b[0].lo>=Q:return 'noncontact'
    if not a[-1].ov(ONE):return 'missing contact'
    if not dists(p,q).ov(ONE):return 'wrong sqrt branch'
    levels=known+a+b
    G=group_intervals(levels)
    if len(G)>8:return ("too many labels",len(G))
    return (f,ti,p,q,aa,G)

def cap_points(arc,p,q,L):
    a0,a1,a2,a3=arc
    s=a2[1];v=a3[1];k=a1[0]-a0[0]
    cap=0
    pair={(i,j):(a+b,a-b) for i,a in enumerate(L) for j,b in enumerate(L)}
    for i,j,k0,l in product(range(len(L)),repeat=4):
        A,B=pair[i,l]
        C,D=pair[j,k0]
        if not (s*B-v*D).zero():continue
        x=(A-C)/(FOUR*k)
        y=D/(FOUR*s)
        r=HALF*C-ONE+TWO*x*a1[0]
        if r.lo>=Q or r.hi<=0 or not r.ov(sqnorm((x,y))):continue
        if not any(r.ov(w) for w in L):continue
        if not all(any(dists((x,y),e).ov(w) for w in L) for e in (p,q)):continue
        cap+=1
    return cap


def cap_near(arc,p,q,L):
    if len(L)==8:return (0,0,cap_points(arc,p,q,L))
    # With seven known slots and at most one missing label, every additional
    # point has two known incidences among the four anchors.
    assert len(L)==7
    all_labels=list(L)
    survivors=0
    for a,b in itertools.combinations(arc,2):
        v=sub(b,a)
        vv=sqnorm(v)
        for x,y in product(L,repeat=2):
            k=(x-y+vv)/(TWO*vv)
            z=(x-k.sq()*vv)/vv
            if z.hi<0:continue
            foot=add(a,mul(k,v))
            step=mul(z.sqrt(),turn(v))
            for R0 in (add(foot,step),sub(foot,step)):
                if sqnorm(R0).lo>=Q:continue
                ds=[dists(R0,v0) for v0 in ((Z,Z),*arc,p,q)]
                if any(d.lo>Q for d in ds):continue
                if len(group_intervals(L+ds))>8:continue
                survivors+=1
                all_labels.extend(ds)
    if not survivors:return (0,0,0)
    pool=group_intervals(all_labels)
    cap=max(cap_points(arc,p,q,L+[x]) for x in pool)
    return survivors,len(pool),cap

def main():
    all_count=Counter()
    for i,j,keep in ledger():
        country=Counter()
        for f,lo,hi in keep:
            R=filter_geometry(i,j,f,lo,hi)
            if isinstance(R,tuple) and len(R)>2:
                _,_,p,q,aa,L=R
                c=cap_near(aa,p,q,L)
                assert c==(54,11,8)
                country[('extension',*c)]+=1
            else:country[R]+=1
        for r,n in country.items():all_count[r]+=n
        print('outcomes',sorted(country.items(),key=str),flush=True)
    assert sum(all_count.values())==49 and all_count[('extension',54,11,8)]==2
    print('all outcomes',sorted(all_count.items(),key=str),flush=True)
if __name__=='__main__':main()
