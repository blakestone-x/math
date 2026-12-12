#!/usr/bin/env python3
"""Exact nonpalindromic C7 closure in deficit profile 2,2,2,1."""
import sympy as sp
from itertools import product,permutations
from collections import Counter
x,y,z=sp.symbols('x y z')
u,v=x,y
def canonical(w):
    return min(r for perm in permutations('ABC') for u in [''.join(dict(zip('ABC',perm))[k] for k in w)] for r in (u,u[::-1]))
ws={canonical(''.join(w)) for w in product('ABC',repeat=6) if all(w.count(k)==2 for k in 'ABC')}
def closes(w):
    ex=[0,0,0];f=1;g=(x*y*z)**2
    for q in w:
        ex['ABC'.index(q)]+=1
        f+=x**ex[0]*y**ex[1]*z**ex[2]
        g+=x**(2-ex[0])*y**(2-ex[1])*z**(2-ex[2])
    return f,g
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

def normalize(a):
    while a and not a[-1]:a.pop()
    return a
def subq(a,b):
    return normalize([(a[i] if i<len(a) else Q(0))-(b[i] if i<len(b) else Q(0)) for i in range(max(len(a),len(b)))])
def remq(a,b):
    a=list(a)
    inv=b[-1]**-1
    while len(a)>=len(b):
        d=a[-1]*inv
        a=subq(a,[Q(0)]*(len(a)-len(b))+[d*q for q in b])
    return a
def gcdq(a,b):
    if len(a)<len(b):a,b=b,a
    while b:
        a,b=b,remq(a,b)
    if not a:return []
    inv=a[-1]**-1
    return [q*inv for q in a]

from itertools import combinations
def lm(f,g):
    F,G=sp.Poly(f,z),sp.Poly(g,z)
    return (F.nth(1)*G.nth(2)-F.nth(2)*G.nth(1),F.nth(2)*G.nth(0)-F.nth(0)*G.nth(2))
q=sp.Symbol('q')
K12=QQ.algebraic_field((sp.Poly(q**4-q**2+1,q),q))
R0,r0=ring('v',K12)
def mod12(f):
    return R0.from_dict({k:K12([QQ.convert(c) for c in sp.Poly(b,x).rem(sp.Poly(x**4-x**2+1,x)).all_coeffs()]) for k,b in sp.Poly(f,y).terms()})
def spec_exception(w,H,l,m):
    ll,mm=[sp.Poly(k,x,y).rem(H) for k in (l,m)]
    assert ll
    def proj(f):
        if f.degree(y)==0:return sp.Poly(f.as_expr(),x,domain=sp.QQ)
        return sp.Poly(sp.resultant(H.as_expr(),f.as_expr(),y),x,domain=sp.QQ)
    U=proj(ll)
    if mm:U=U.gcd(proj(mm))
    assert U
    factors=tuple(q.monic().as_expr() for q,_ in U.factor_list()[1])
    assert set(factors)<={x,x-1,x+1,x*x+1,x*x+x+1,x**4-x*x+1,x*x+x+sp.Rational(1,3),x+sp.Rational(1,2)}
    if x**4-x*x+1 in factors:
        assert w in ('ABACBC','ABCABC')
        assert mod12(l).gcd(mod12(m))==r0*(r0+1)
    return factors
def symbolic(F,G,H,word,l,m):
    Q.kernel=project(H)
    a=Q(project(sp.Poly(l,x,y)));b=Q(project(sp.Poly(m,x,y)))
    assert a
    Z=b*a**-1
    assert Z
    X,Y=Q(V(K(uu))),Q(vv)
    def evaluate(p):
        return sum(Q(project(sp.Poly(co,x,y)))*Z**j[0] for j,co in sp.Poly(p,z).terms())
    assert evaluate(F)==evaluate(G)==0
    turns=(X,Y,Z,(X*Y*Z)**-2)
    if len(set(turns))<4:return 'repeated step',None
    if turns.count(Q(-1)):return 'zero deficit',None
    q=dict(zip('ABC',turns[:3]))
    E=[(Q(1),Q(1))];pts=[(Q(0),Q(0))]
    for c in word:
        e=E[-1][0]*q[c];E.append((e,e**-1))
    for d in E[:-1]:pts.append(add(pts[-1],d))
    assert add(pts[-1],E[-1])==(Q(0),Q(0))
    L=list(dict.fromkeys(ns(P,Q0) for P,Q0 in combinations(pts,2)))
    assert Q(0) not in L
    return len(L),(L,pts,turns)
tot=Counter();CASE={}
for w in sorted(ws):
    f,g=closes(w)
    if w=='ABCCBA':
        assert f==g
        print(w+'D','palindromic',flush=True)
        continue
    assert sp.Poly(f,x,y,z).gcd(sp.Poly(g,x,y,z)).total_degree()==0
    R=sp.Poly(sp.resultant(f,g,z),x,y)
    l,m=lm(f,g)
    ans=[]
    for H,n in R.factor_list()[1]:
        if H.as_expr() in (x,y,x+1,y+1,x*x+x+1,x-y):
            ans.append('forbidden arc/equality')
        else:
            exceptional=spec_exception(w,H,l,m)
            j,stuff=symbolic(f,g,H,w,l,m);ans.append(j)
            print('component',w,H.degree_list(),exceptional,j,flush=True)
            if isinstance(j,int):CASE[w]=(w,H,l,m,stuff)
    print(w+'D',ans,flush=True)
    tot.update(ans)
assert len(ws)==11 and set(CASE)=={'AABBCC','ABACBC','ABACCB'}
assert tot=={'forbidden arc/equality':19,'repeated step':8,'zero deficit':1,9:1,11:2}
print('total nonpalindromic',sorted(tot.items(),key=str))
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
def component(w,H,l,m,tup):
    Q.kernel=project(H)
    L,pts,Z=tup
    n=len(L)
    pairf={}
    for i,j in combinations(range(n),2):
        f=normpoly((L[i]-L[j]).p,Q.kernel)
        assert f
        for r in factors(f):
            pairf.setdefault(r,[]).append((i,j))
    den=set(factors(reciprocal(Q.kernel.LC.numer)))
    for z in L+list(Z):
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
    return w,H,l,m,rows

PROJ={}
for k,(w,H,l,m,tup) in CASE.items():
    PROJ[k]=component(w,H,l,m,tup)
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

def ieval(f,U,V):
    P=sp.Poly(f,x,y);z0=(Z,Z)
    for (a,b),c in P.terms():
        n=cc_mul(cc_pow(U,a),cc_pow(V,b));q=I.rat(c)
        z0=ia(z0,(n[0]*q,n[1]*q))
    return z0
def physical(w,T,Y,l,m):
    U,V=rotor(T,False),rotor(Y,False)
    L,M=ieval(l,U,V),ieval(m,U,V)
    if not (sqnorm(L)-sqnorm(M)).zero():return 'unit Z enclosure'
    assert not sqnorm(L).zero()
    Z0=cc_mul(M,invc(L))
    ZD=invc(cc_pow(cc_mul(cc_mul(U,V),Z0),2))
    turns=(U,V,Z0,ZD)
    if any(q[1].hi<0 or q[0].lo>-HALF.lo for q in turns):return 'turn sector'
    e=(ONE,Z);d=[e]
    model=dict(zip('ABC',turns[:3]))
    for k in w:
        e=cc_mul(e,model[k]);d.append(e)
    pts=[(Z,Z)]
    for q in d[:-1]:pts.append(ia(pts[-1],q))
    Check=ia(pts[-1],d[-1])
    if any(not q.zero() for q in Check):return 'actual closure enclosure'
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
    assert 1<=g0.degree()<=6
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

def eeval(f,U,V,A):
    P=sp.Poly(f,x,y);z0=(A(0),A(0))
    for (a,b),c in P.terms():
        n=fmul(fpowp(U,a,A(1)),fpowp(V,b,A(1)));q=A(int(c))
        z0=add(z0,(n[0]*q,n[1]*q))
    return z0
def exact_refs(A,s,y,w,l,m):
    O=A(1);K0=A(0)
    U,V=frot(s,False,O),frot(y,False,O)
    def Einv(q):
        n=fnorm(q)
        return q[0]/n,-q[1]/n
    L,M=eeval(l,U,V,A),eeval(m,U,V,A)
    if fnorm(L)!=fnorm(M) or fnorm(L)==0:return None
    Z0=fmul(M,Einv(L))
    ZD=Einv(fpowp(fmul(fmul(U,V),Z0),2,O))
    turns=(U,V,Z0,ZD)
    if any(q[1]==0 or 2*q[0]==-1 for q in turns):return 'exact angle boundary'
    if len({z[0] for z in turns})<4:return 'exact repeated angle'
    e=(O,K0);d=[e]
    model=dict(zip('ABC',turns[:3]))
    for k in w:
        e=fmul(e,model[k]);d.append(e)
    pts=[(K0,K0)]
    for q in d[:-1]:pts.append(add(pts[-1],q))
    if add(pts[-1],d[-1])!=pts[0]:return None
    return pts

def recognize(w,h,T,Y,f,l,m):
    result=[]
    for A,s,y in eamp(h,T,Y,f):
        data=exact_refs(A,s,y,w,l,m)
        if data is None:result.append('exact closure failure')
        elif isinstance(data,str):result.append(data)
        else:raise AssertionError((w,h,'nondegenerate physical residual'))
    assert result
    return tuple(result)
bound=sp.Rational(58,100)
assert sum(len(x[4]) for x in PROJ.values())==21
all_counts=Counter()
for key,(w,H,l,m,rows) in PROJ.items():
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
                v0=physical(w,T,Y,l,m)
                if isinstance(v0,str):
                    counts[v0]+=1
                    continue
                data,anchors=v0
                results=recognize(w,h,T,Y,f,l,m)
                print('residual',w,float((a+b)/2),float((c+d)/2),data,results,flush=True)
                counts.update(results)
    print('counts',w,sorted(counts.items(),key=str),flush=True)
    all_counts.update(counts)
assert all_counts['exact angle boundary']==all_counts['exact repeated angle']==2
