#!/usr/bin/env python3
"""Exact six viable curves and residual point caps, C7 (3,2,1,1)."""
import sympy as sp
from itertools import product,combinations
from collections import Counter
u,v=sp.symbols('u v')
def can(w):
    k=''.join(dict(zip('CD','DC')).get(x,x) for x in w)
    return min(r[i:]+r[:i] for z in (w,k) for r in (z,z[::-1]) for i in range(7))
ws={can(''.join(w)) for w in product('ABCD',repeat=7) if tuple(map(w.count,'ABCD'))==(3,2,1,1)}
def blocks(w):
    c,d=w.index('C'),w.index('D')
    if c>d:c,d=d,c
    x,y=w[c+1:d],w[d+1:]+w[:c]
    assert len(x)+len(y)==5
    if len(x)>len(y):x,y=y,x
    return x,y
def lsum(w,inv=False):
    x=z=0;ss=[]
    for c in ' '+w:
        if c=='A':x+=1
        if c=='B':z+=1
        f=-1 if inv else 1
        ss.append(u**(f*x)*v**(f*z))
    return sum(ss)
def homogenize(f):
    f=sp.expand(f);x=y=0
    for t in f.as_ordered_terms():
        a=t.as_powers_dict();x=min(x,a.get(u,0));y=min(y,a.get(v,0))
    return sp.Poly(sp.expand(f*u**(-x)*v**(-y)),u,v)
def assemble(w):
    x,y=blocks(w)
    F=homogenize(lsum(x)*lsum(x,True)-lsum(y)*lsum(y,True))
    return F,x,y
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

def block(w,u,v):
    d=Q(1)
    ans=[d]
    for c in w:
        d=d*(u if c=='A' else v);ans.append(d)
    return ans
def model(x,y,H):
    Q.kernel=project(H)
    u0,v0=Q(V(K(uu))),Q(vv)
    X,Y=block(x,u0,v0),block(y,u0,v0)
    Xi,Yi=block(x,u0**-1,v0**-1),block(y,u0**-1,v0**-1)
    if not sum(Y) or not sum(Yi):
        return 'identical zero block',None
    p=-sum(X)*sum(Y)**-1
    pi=-sum(Xi)*sum(Yi)**-1
    assert p*pi==1
    E=list(zip(X,Xi))+[(p*a,pi*b) for a,b in zip(Y,Yi)]
    pts=[(Q(0),Q(0))]
    for a in E[:-1]:pts.append(add(pts[-1],a))
    assert add(pts[-1],E[-1])==(Q(0),Q(0))
    labels=list(dict.fromkeys(ns(P,Q0) for P,Q0 in combinations(pts,2)))
    Z=[u0,v0,p*Xi[-1],pi*Yi[-1]]
    if len(set(Z))!=4:
        return 'repeated step',None
    elif Q(-1) in Z:
        return 'zero deficit',None
    elif Q(0) in labels:
        return 'same vertex',None
    return len(labels),(labels,pts,Z,p,pi)

from functools import lru_cache
@lru_cache(None)
def reciprocal(p):
    if p.degree()<=0:return U.one
    q=U.from_dict({(p.degree()-i[0],):c for i,c in p.items()})
    return p.gcd(q).sqf_part().monic()
@lru_cache(None)
def normpoly(f,H):
    if not f:return U.zero
    p=f.resultant(H)
    assert p
    return reciprocal(p.numer)
@lru_cache(None)
def factors(p):
    if p.degree()<=0:return ()
    return tuple(q.monic() for q,_ in p.factor_list()[1])
t=sp.symbols('t',real=True)
@lru_cache(None)
def phases_factor(p):
    R,ss=ring('t',QQ.algebraic_field(sp.I))
    I0=R.domain.from_sympy(sp.I);z=-R.one+I0*ss;d=R.one+I0*ss
    h=sum(c*z**i[0]*d**(p.degree()-i[0]) for i,c in p.items())
    f,g=[sp.Poly(e,t,domain=sp.QQ) for e in sp.expand(h.as_expr().subs(sp.Symbol('t'),t)).as_real_imag()]
    J=f.gcd(g)
    return tuple((q.monic(),a,b) for q,_ in J.factor_list()[1] for (a,b),n in q.intervals(eps=sp.Rational(1,10**38),inf=0,sup=sp.Rational(58,100)))
def component(w,x,y,H,P):
    n,tup=P
    if not isinstance(n,int):return
    L,pts,Z,p,pi=tup
    pairf={}
    for i,j in combinations(range(n),2):
        f=normpoly((L[i]-L[j]).p,Q.kernel)
        assert f
        for r in factors(f):
            pairf.setdefault(r,[]).append((i,j))
    den=set(factors(reciprocal(Q.kernel.LC.numer)))
    for z in L+list(Z)+[p,pi]:
        for c in z.p.values():
            den.update(factors(reciprocal(c.denom)))
    def rank(pairs):
        grp=list(range(n))
        for i,j in pairs:
            a,b=grp[i],grp[j]
            grp=[a if x==b else x for x in grp]
        return n-len(set(grp))
    regular={g for g,pairs in pairf.items() if rank(pairs)>=n-8}
    rows={z for f in (regular|den) for z in phases_factor(f)}
    print(w,'formal',n,'factors',len(pairf),'enough rank',len(regular),'den',len(den),'physical t candidates',len(rows),flush=True)
    return x,y,H,rows
CASE={}
scope=Counter()
for w in sorted(ws):
    F,x,y=assemble(w)
    statuses=[]
    for H,_ in F.factor_list()[1]:
        if H.degree(v)==0:
            assert H.as_expr()==u*u+u+1
            statuses.append('vertical boundary')
            continue
        d=model(x,y,H)
        statuses.append(d[0])
        if isinstance(d[0],int):
            CASE[w]=component(w,x,y,H,d)
    print('word',w,tuple(statuses),flush=True)
    scope.update(statuses)
assert len(ws)==18 and len(CASE)==6
assert scope=={'repeated step':12,'same vertex':1,'vertical boundary':1,'zero deficit':2,10:1,11:4,9:1}
assert sum(len(row[3]) for row in CASE.values())==54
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

y0=sp.symbols('y',real=True)
def tangent_model(H):
    n=H.degree(u);m=H.degree(v)
    h=sum(c*(-1+sp.I*t)**i*(1+sp.I*t)**(n-i)*(-1+sp.I*y0)**j*(1+sp.I*y0)**(m-j) for (i,j),c in H.terms())
    return sp.expand(h).as_real_imag()
def modelT(h,J):
    R0=[sp.Poly(F,y0) for F in J if F!=0]
    assert R0
    opts=[]
    for p in R0:
        coeff=[sp.Poly(z,t,domain=sp.QQ).rem(h) for z in p.all_coeffs()]
        G=sp.Poly.from_list([c.as_expr() for c in coeff],gens=y0)
        if not G.is_zero:opts.append(G)
    assert opts
    f=min(opts,key=lambda p:p.degree())
    R=sp.Poly(sp.resultant(f.as_expr(),h.as_expr(),t),y0,domain=sp.QQ)
    assert R
    return f,R
def crosspoly(F,T,Y):
    z=Z
    for a in sp.Poly(F,y0).all_coeffs():
        z=z*Y+ei(sp.Poly(a,t,domain=sp.QQ),T)
    return z
def isum(w,U,V):
    D0=(ONE,Z);out=[D0]
    for ch in w:
        D0=cc_mul(D0,U if ch=='A' else V);out.append(D0)
    S=(Z,Z)
    for j in out:S=ia(S,j)
    return out,S
def invc(A):
    h=A[0].sq()+A[1].sq();assert not h.zero()
    return (A[0]/h,-A[1]/h)
def physical(x,y,T,Y):
    U,V=rotor(T,False),rotor(Y,False)
    X,S=isum(x,U,V);E,W=isum(y,U,V)
    if not (sqnorm(S)-sqnorm(W)).zero():return 'length equation'
    P=cc_mul((-S[0],-S[1]),invc(W))
    turns=(U,V,cc_mul(P,invc(X[-1])),invc(cc_mul(P,E[-1])))
    if any(q[1].hi<0 or q[0].lo>-HALF.lo for q in turns):return 'turn sector'
    d=X+[cc_mul(P,q) for q in E]
    pts=[(Z,Z)]
    for q in d[:-1]:pts.append(ia(pts[-1],q))
    ds=[dists(P,Q0) for P,Q0 in combinations(pts,2)]
    if any(a.lo>IIQ for a in ds):return 'diameter'
    labs=[]
    for a in sorted(ds,key=lambda s:s.lo):
        if labs and labs[-1].ov(a):labs[-1]=labs[-1].join(a)
        else:labs.append(a)
    if len(labs)>8:return 'palette'
    tied=tuple((i,j) for i,j in combinations(range(4),2) if turns[i][0].ov(turns[j][0]))
    bd=tuple(i for i,q in enumerate(turns) if q[1].zero() or (q[0]+HALF).zero())
    return (len(labs),tied,bd),pts

def siv(v0,T):
    z=Z
    for c in v0.to_list():
        z=z*T+I.rat(c)
    return z
def actual_model(h,T,Y,equation):
    s=h.gen
    D0=QQ.algebraic_field((h,s));R0,y0=ring('y0',D0)
    sm=R0.ground_new(D0.unit)
    g0=R0.from_dict({(i[0],):D0([QQ.convert(c) for c in sp.Poly(k,s,domain=sp.QQ).all_coeffs()]) for i,k in equation.terms()})
    assert 1<=g0.degree()<=4
    for g,d in g0.factor_list()[1]:
        out=Z
        for i in range(g.degree(),-1,-1):
            out=out*Y+siv(g.get((i,),D0.zero),T)
        if out.zero():
            yield R0,sm,y0,g

def vf(R0,g,sm,y0):
    class A:
        __slots__=('p',)
        def __init__(self,p):self.p=(p.p if isinstance(p,A) else R0(p)).rem(g)
        def __add__(self,b):return A(self.p+A(b).p)
        __radd__=__add__
        def __neg__(self):return A(-self.p)
        def __sub__(self,b):return self+-A(b)
        def __rsub__(self,b):return A(b)+-self
        def __mul__(self,b):return A(self.p*A(b).p)
        __rmul__=__mul__
        def __pow__(self,j):
            if j<0:
                r,s,t=self.p.gcdex(g);assert t==R0.one
                return A(r)**(-j)
            o=A(1)
            for _ in range(j):o=o*self
            return o
        def __truediv__(self,b):return self*A(b)**-1
        def __eq__(self,b):return self.p==A(b).p
        def __hash__(self):return hash(self.p)
    return A,A(sm),A(y0)

def fmul(z,w):return z[0]*w[0]-z[1]*w[1],z[0]*w[1]+z[1]*w[0]
def fpowp(z,j,one):
    if j<0:return fpowp((z[0],-z[1]),-j,one)
    w=(one,one-one)
    for _ in range(j):w=fmul(w,z)
    return w
def frot(t,half,one):
    c=(one-t*t)/(one+t*t);s=2*t/(one+t*t)
    return (s,c) if half else (-c,s)
def fnorm(A):return A[0]*A[0]+A[1]*A[1]
def fd(A,B):return fnorm(sub(A,B))
def fdet(A,B):return A[0]*B[1]-A[1]*B[0]

def eamp(h,T,Y,f):
    for R0,sm,y1,g in actual_model(h,T,Y,f):
        yield vf(R0,g,sm,y1)
def exact_refs(A,s,y,short,long):
    O=A(1);K0=A(0)
    U,V=frot(s,False,O),frot(y,False,O)
    def esum(w):
        d=(O,K0);out=[d]
        for c in w:
            d=fmul(d,U if c=='A' else V);out.append(d)
        S=(K0,K0)
        for q in out:S=add(S,q)
        return out,S
    def Einv(q):
        n=fnorm(q)
        return q[0]/n,-q[1]/n
    X,S=esum(short);Y,W=esum(long)
    if fnorm(S)!=fnorm(W):return None
    P=fmul((-S[0],-S[1]),Einv(W))
    turns=(U,V,fmul(P,Einv(X[-1])),Einv(fmul(P,Y[-1])))
    if any(q[1]==0 or 2*q[0]==-1 for q in turns):return 'exact angle boundary'
    if len({z[0] for z in turns})<4:return 'exact repeated angle'
    edges=X+[fmul(P,q) for q in Y]
    R=[(K0,K0)]
    for q in edges[:-1]:R.append(add(R[-1],q))
    assert add(R[-1],edges[-1])==R[0]
    return R
def caps(w,h,T,Y,f,x,y,anchors):
    outcome=[]
    for A,t2,y2 in eamp(h,T,Y,f):
        X=exact_refs(A,t2,y2,x,y)
        if X is None:
            outcome.append('exact closure failure');continue
        if isinstance(X,str):
            outcome.append(X);continue
        P={}
        for i,j in combinations(range(7),2):
            z=fd(X[i],X[j]);P.setdefault(z,dists(anchors[i],anchors[j]))
        if len(P)>8:
            outcome.append('exact palette overflow');continue
        assert len(P)==8
        L,LI=tuple(P),tuple(P.values())
        a,b,c=anchors[:3]
        V0,W0=isu(b,a),isu(c,a)
        D=cross(V0,W0)
        assert not D.zero()
        m0=sqnorm(a)-sqnorm(b);m1=sqnorm(a)-sqnorm(c)
        xa,xb,xc=X[:3];V1,W1=sub(xb,xa),sub(xc,xa)
        ie=fdet(V1,W1)**-1
        n0=fnorm(xa)-fnorm(xb);n1=fnorm(xa)-fnorm(xc)
        half=A(1)/2
        seen=set()
        for i,j,k in product(range(8),repeat=3):
            u0,v0=HALF*(LI[i]-LI[j]-m0),HALF*(LI[i]-LI[k]-m1)
            q0=((u0*W0[1]-v0*V0[1])/D,(V0[0]*v0-W0[0]*u0)/D)
            QD=[dists(q0,R) for R in anchors]
            if any(d.lo>IIQ or not any(d.ov(z) for z in LI) for d in QD):continue
            u1,v1=(L[i]-L[j]-n0)*half,(L[i]-L[k]-n1)*half
            q1=((u1*W1[1]-v1*V1[1])*ie,(V1[0]*v1-W1[0]*u1)*ie)
            if q1 in X or fd(q1,xa)!=L[i]:continue
            if all(fd(q1,R) in P for R in X):seen.add(q1)
        outcome.append(('cap',len(seen)))
    assert outcome
    return tuple(outcome)

bound=sp.Rational(58,100)
final_counts=Counter()
for w,(x,y,H,rows) in CASE.items():
    print('physical',w,flush=True)
    J=tangent_model(H)
    counts=Counter()
    for h,a,b in sorted(rows,key=lambda row:row[1]):
        h=h.monic()
        if h.as_expr() in (t,t*t-sp.Rational(1,3)):
            counts['A boundary']+=1;continue
        T=rn(a,b)
        f,g=modelT(h,J)
        for z,_ in g.factor_list()[1]:
            z=z.monic()
            for (c,d),_ in z.intervals(eps=sp.Rational(1,10**38),inf=0,sup=bound):
                if z.as_expr() in (y0,y0*y0-sp.Rational(1,3)):
                    counts['B boundary']+=1;continue
                Y=rn(c,d)
                if any(not crosspoly(F,T,Y).zero() for F in J if F!=0):
                    counts['closure enclosure']+=1
                    continue
                v0=physical(x,y,T,Y)
                if isinstance(v0,str):
                    counts[v0]+=1
                    continue
                data,anchors=v0
                results=caps(w,h,T,Y,f,x,y,anchors)
                print('residual',w,float((a+b)/2),float((c+d)/2),data,results,flush=True)
                counts.update(results)
    print('counts',w,sorted(counts.items(),key=str),flush=True)
    final_counts.update(counts)
assert final_counts['exact angle boundary']==final_counts['exact repeated angle']==6
assert final_counts[('cap',0)]==3
assert all(not isinstance(k,tuple) or k==('cap',0) for k in final_counts)
