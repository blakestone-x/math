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

class Alg:
    __slots__=('a','b')
    def __init__(self,a,b=P.zero):
        self.a=P(a).rem(F);self.b=P(b).rem(F)
    def __add__(a,b):return Alg(a.a+b.a,a.b+b.b)
    def __neg__(a):return Alg(-a.a,-a.b)
    def __sub__(a,b):return a+-b
    def __mul__(a,b):
        return Alg(a.a*b.a+H*a.b*b.b,a.a*b.b+a.b*b.a)
    def iv(a):return ev(a.a,TT)+ev(a.b,TT)*ZZ
    def zero(a):
        if not a.a and (not a.b or not H):return True
        if (a.a*a.a-H*a.b*a.b).rem(F):return False
        av=ev(a.a,TT);bv=ev(a.b,TT)*ZZ
        a0=(av+bv).zero()
        a1=(av-bv).zero()
        assert a0!=a1
        return a0

def inv(p):
    s,_,g=p.gcdex(F)
    assert g==P.one and (s*p).rem(F)==P.one
    return s.rem(F)

def compile_contact():
    global F,H,TT,ZZ
    d=T*T*S3
    a=sz[1]*S3;c=sz[2]*S3;e=sz[3]*S3
    b=c+S*(sz[1]-sz[3])
    A=a+e-b-c;B=b-c;N=K*(b+c-2*d)+A*C
    f=clean(T*T*(A*A*S*S+B*B*K*K)-8*d*K*S*S*N)
    left=sp.Rational(13,200)
    phases=[(g.monic(),interval) for g,_ in f.factor_list()[1]
      for interval,_ in sp.Poly(g.as_expr()).intervals(eps=sp.Rational(1,10**42))
      if interval[1]>left and interval[0]<rbound]
    assert len(phases)==1
    F,(lo,hi)=phases[0]
    assert sp.Rational(734,10000)<lo<hi<sp.Rational(736,10000)
    H=P.zero
    TT=I(I.rat(lo).lo,I.rat(hi).hi)
    ZZ=Z
    X=Alg((T*A)*inv(4*d*K))
    Y=Alg((T*B)*inv(4*d*S))
    IT=inv(T)
    aa=[(Alg(cc*IT),Alg(ss*IT)) for cc,ss in zip(CC,SS)]
    refs=[(Alg(0),Alg(0)),*aa,(X,Y)]
    dr=[[norms(sub(a,b)) for b in refs] for a in refs]
    di=[[a.iv() for a in b] for b in dr]
    ar=[(a.iv(),b.iv()) for a,b in refs]
    ol=[Alg(p*IT*IT) for p in sz]+[dr[5][2],dr[5][0]]
    assert len(groups([(x.iv(),True) for x in ol]))==6
    assert all(x.iv().lo>0 for x in ol)
    print('phase factors',len(phases),'degree',F.degree(),'six labels',flush=True)
    return refs,ar,ol,dr,di

def new_pool(ref,ar,ol,ds):
    oi=[x.iv() for x in ol]
    n=len(ar);m=len(ol)
    eq=[[[None]*m for _ in ar] for _ in ar]
    beq={}
    def eqo(k,e,d):
        a=eq[k][e][d]
        if a is None:
            a=(ds[k][e]-ol[d]).zero();eq[k][e][d]=a
        return a
    def eqb(k,e,f):
        key=(k,min(e,f),max(e,f))
        if key not in beq:beq[key]=(ds[k][e]-ds[k][f]).zero()
        return beq[key]
    def signok(k,a,b,c,pos):
        v=cross(sub(ref[b],ref[a]),sub(ref[k],ref[c]))
        si=v.iv()
        if pos and si.hi<0 or not pos and si.lo>0:return False
        if pos and si.lo>=0 or not pos and si.hi<=0:return True
        assert v.zero()
        return True
    def no_ref(B,rule):
        return not any(in_box(B,A) and rule(k) for k,A in enumerate(ar))
    for a,b in combinations(range(n),2):
        v=sub(ar[b],ar[a])
        vv=sqnorm(v)
        jp=turn(v)
        e=sqnorm(ar[b])-sqnorm(ar[a])
        for d,k in product(range(m),repeat=2):
            w=(oi[d]-oi[k]+vv)/(TWO*vv)
            r=(oi[d]-w.sq()*vv)/vv
            if r.hi<0:continue
            foot=add(ar[a],mul(w,v)); growth=mul(r.sqrt(),jp)
            for pos,B in [(True,add(foot,growth)),(False,sub(foot,growth))]:
                if no_ref(B,lambda c:eqo(c,a,d) and eqo(c,b,k) and signok(c,a,b,a,pos)):yield B
        for c in range(n):
            if c in (a,b):continue
            w=(e-HALF*FOUR*dot(v,ar[c]))/(TWO*vv)
            foot=add(ar[c],mul(w,v))
            for d in range(m):
                r=(oi[d]-w.sq()*vv)/vv
                if r.hi<0:continue
                growth=mul(r.sqrt(),jp)
                for pos,B in [(True,add(foot,growth)),(False,sub(foot,growth))]:
                    if no_ref(B,lambda k:eqo(k,c,d) and eqb(k,a,b) and signok(k,a,b,c,pos)):yield B
    def bis(a,b,c,d):
        v=sub(ar[b],ar[a]);w=sub(ar[d],ar[c])
        det=cross(v,w)
        if det.zero():
            ex=cross(sub(ref[b],ref[a]),sub(ref[d],ref[c]))
            assert ex.zero()
            return
        k=HALF*(sqnorm(ar[b])-sqnorm(ar[a]))
        l=HALF*(sqnorm(ar[d])-sqnorm(ar[c]))
        B=((k*w[1]-l*v[1])/det,(v[0]*l-w[0]*k)/det)
        if no_ref(B,lambda x:eqb(x,a,b) and eqb(x,c,d)):yield B
    for a,b,c in combinations(range(n),3):yield from bis(a,b,a,c)
def groups(data):
    ans=[]
    for a,flag in sorted(data,key=lambda x:(x[0].lo,x[0].hi,x[1])):
        if ans and ans[-1][0].ov(a):
            b,c=ans.pop();ans.append((a.join(b),c or flag))
        else: ans.append((a,flag))
    return ans

def assigned(iar,L):
    # Count possible FOUR-ANCHOR label tuples, hence possible additional points.
    _,a0,a1,a2,a3,*rest=iar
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
        if not all(any(dists((x,y),e).ov(w) for w in L) for e in rest):continue
        cap+=1
    return cap

def extend_model(args):
    ref,ar,ol,ds,dsi=args
    known=[(dsi[i][j],True) for i in range(len(ar)) for j in range(i)]
    free=[]
    good=0
    for B in new_pool(ref,ar,ol,ds):
        d=[dists(B,e) for e in ar]
        if d[0].lo>=Q or any(x.lo>Q for x in d):continue
        G=groups(known+[(x,False) for x in d])
        if len(G)>8:continue
        assert all(x.lo>0 for x in d)
        good+=1
        free.extend((x,False) for x in d)
    if not good:return (0,0,0,0)
    G=groups(known+free)
    fixed=[x for x,b in G if b]
    assert len(fixed)<=8
    boxes=[x for x,b in G]
    cap=0;checked=0
    for C in combinations_with_replacement(range(len(G)),8-len(fixed)):
        pal=fixed+[boxes[i] for i in C]
        checked+=1
        cap=max(cap,assigned(ar,pal))
    # Also account for a palette seen by the seven references alone.
    cap=max(cap,assigned(ar,fixed))
    return good,len(G),checked,cap

if __name__=='__main__':
    out=extend_model(compile_contact())
    print('extension',out)
    assert out==(22,10,55,2)
