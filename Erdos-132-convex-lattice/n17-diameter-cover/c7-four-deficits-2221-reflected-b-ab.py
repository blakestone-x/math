#!/usr/bin/env python3
"""Exact reflected C7 B-short/AB-long collision shard."""
import sympy as sp
from collections import Counter
u,v=sp.symbols('u v')
t=sp.Symbol('t',real=True)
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
def phase(w,p):
    return [x for q,_ in p.factor_list()[1] for x in phase_factor(w,q)]
def phase_factor(w,p):
    if p.degree()<=0:return []
    s=t
    e=-1
    R,ss=ring('s',QQ.algebraic_field(sp.I))
    ki=R.domain.from_sympy(sp.I);rs=R.one+ki*ss;rz=(ki if e==sp.I else -1)*(R.one-ki*ss)
    pp=sum(c*rz**i[0]*rs**(p.degree()-i[0]) for i,c in p.items())
    H=sp.Poly(pp.as_expr().subs(sp.Symbol('s'),s),s,extension=sp.I)
    F,G=[sp.Poly(a,s,domain=sp.QQ) for a in sp.expand(H.as_expr()).as_real_imag()]
    W=F.gcd(G)
    lim=sp.Rational(58,100)
    out=[]
    for h,n in W.factor_list()[1]:
        I=h.intervals(eps=sp.Rational(1,10**48),inf=0,sup=lim)
        out.extend((h.monic(),a,b) for (a,b),n in I)
    return out
def exactrows(w):
    H=sp.Poly(u*u*v*v+u*u*v+u*v+v+1,u,v)
    assert sp.resultant(1+u+u*v,H.as_expr(),v)==-u
    assert sp.resultant(u*v+v+1,H.as_expr(),v)==-u**3
    assert sp.resultant(v,H.as_expr(),v)==1
    Q.kernel=project(H)
    u0,v0=Q(V(K(uu))),Q(vv)
    S=1+u0+u0*v0
    T=1+u0**-1+(u0*v0)**-1
    p=-S*T**-1
    dc={'A':u0,'B':v0,'C':p*(u0*v0)**-1}
    A0=[(Q(0),Q(0)),(Q(1),Q(1))]
    d=Q(1)
    for h in w[:5]:
        d=d*dc[h];A0.append(add(A0[-1],(d,d**-1)))
    d=d*dc[w[5]]
    assert add(A0[-1],(d,d**-1))==(Q(0),Q(0))
    L=list(dict.fromkeys(ns(P,Q0) for P,Q0 in combinations(A0,2)))
    print(w,'palette',len(L),flush=True)
    assert len(L)==8
    norms=set(nm(z.p,Q.kernel) for z in L)
    norms.update(nm((a-b).p,Q.kernel) for a,b in combinations(L,2))
    colls={x for n in norms for x in phase(w,n)}
    print('collision phases',len(colls),flush=True)
    P0,P1,P2,P3=A0[:4]
    V1,W1=sub(P1,P0),sub(P2,P0)
    E=V1[1]*W1[0]-V1[0]*W1[1]
    assert E
    n01=norm(P0)-norm(P1);n02=norm(P0)-norm(P2)
    E2=E**2
    origin=mul(P0,E)
    counts=Counter();hits=U.one
    for i,j,k in product(range(8),repeat=3):
        b=L[i]-L[j]-n01;c=L[i]-L[k]-n02
        X=(b*W1[0]-c*V1[0],V1[1]*c-W1[1]*b)
        if any(X==mul(A,E) for A in A0):
            counts['reference']+=1
            continue
        f=ns(X,origin)-E2*L[i]
        g=nm(f.p,Q.kernel)
        if g==U.one:
            counts['absolute no valid norm']+=1
            continue
        if not g:counts['absolute identity']+=1
        else:counts['absolute phase']+=1
        for p,A in enumerate(A0[3:],3):
            diff=sub(A,P0)
            r=(X[0]*diff[1]+X[1]*diff[0])-E*(L[i]-norm(P0)+norm(A))
            pieces=[r+E*l for l in L]
            if any(not rr for rr in pieces):
                continue
            new=U.one
            for rr in pieces:
                y=nm(rr.p,Q.kernel)
                if g:y=y.gcd(g)
                new=lcm(new,y)
                if new==g:break
            g=new
            if g==U.one:
                counts['removed anchor '+str(p)]+=1
                break
        if g!=U.one:
            assert g
            counts['phase assignment']+=1
            hits=lcm(hits,g)
    print('counts',sorted(counts.items()),flush=True)
    ex=set(phase(w,hits))
    print('extension phases',hits.degree(),len(ex),flush=True)
    return H,colls,ex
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

def physical(w,T,Y):
    U,V=rotor(T,False),rotor(Y,False)
    uv=cc_mul(U,V)
    us=ia(ia((ONE,Z),U),uv)
    usc=(us[0],-us[1])
    if sqnorm(usc).zero():return 'zero S enclosure'
    p=cc_mul((-us[0],-us[1]),invc(usc))
    C=cc_mul(p,invc(uv))
    D=invc(cc_pow(p,2))
    turns=(U,V,C,D)
    if any(q[1].hi<0 or q[0].lo>-HALF.lo for q in turns):return 'turn sector'
    d=[(ONE,Z)]
    dd=dict(zip('ABC',turns))
    for ch in w[:6]:d.append(cc_mul(d[-1],dd[ch]))
    pts=[(Z,Z)]
    for z in d[:-1]:pts.append(ia(pts[-1],z))
    if any(not q.zero() for q in ia(pts[-1],d[-1])):return 'physical closure enclosure'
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
    assert g0.degree() in (1,2)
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

def exactrefs(w,A,x,y):
    O=A(1);K0=A(0)
    U,V=frot(x,False,O),frot(y,False,O)
    uv=fmul(U,V)
    S=add(add((O,K0),U),uv)
    def inv(R):
        t=fnorm(R);return (R[0]/t,-R[1]/t)
    p=fmul((-S[0],-S[1]),inv((S[0],-S[1])))
    turns=(U,V,fmul(p,inv(uv)),inv(fpowp(p,2,O)))
    step=dict(zip('ABCD',turns))
    X=[(K0,K0),(O,K0)];d=(O,K0)
    for ch in w[:5]:
        d=fmul(d,step[ch]);X.append(add(X[-1],d))
    assert add(X[-1],fmul(d,step[w[5]]))==(K0,K0)
    return X,step
def capphase(w,anchors,h,T,Y,f,bound,ties):
    for R0,sm,y0,g in actual_model(h,T,Y,f):
        A,x,y=vf(R0,g,sm,y0)
        XX,steps=exactrefs(w,A,x,y)
        if bound and any(z[1]==0 or 2*z[0]==-1 for z in steps.values()):
            yield ('exact boundary',);continue
        if ties and len({z[0] for z in steps.values()})<4:
            yield ('equal deficit',);continue
        vert=[(i,j) for i in range(7) for j in range(i+1,7)]
        P={}
        for i,j in vert:
            z=fd(XX[i],XX[j]);P.setdefault(z,dists(anchors[i],anchors[j]))
        n=len(P)
        if n<6:
            yield ('small palette',n);continue
        L,LI=tuple(P),tuple(P.values())
        k=8-n
        seen=set()
        for tr in (combinations(range(7),3) if k else ((0,1,2),)):
            a,b,c=tr
            X0,Y0,Z0=[anchors[i] for i in tr]
            V0,W0=isu(Y0,X0),isu(Z0,X0)
            D=cross(V0,W0)
            assert not D.zero()
            m0=sqnorm(X0)-sqnorm(Y0);m1=sqnorm(X0)-sqnorm(Z0)
            xa,xb,xc=[XX[i] for i in tr]
            V1,W1=sub(xb,xa),sub(xc,xa)
            E0=fdet(V1,W1)
            n0=fnorm(xa)-fnorm(xb);n1=fnorm(xa)-fnorm(xc)
            def cand(a,b,V,W,E):return ((a*W[1]-b*V[1])/E,(V[0]*b-W[0]*a)/E)
            def attempt(Q0,Q1):
                if Q1 in XX:return
                if any(dists(Q0,R).lo>IIQ for R in anchors):return
                nv={fd(Q1,x) for x in XX}-set(L)
                if len(nv)<=k:seen.add(Q1)
            if k:attempt(cand(-HALF*m0,-HALF*m1,V0,W0,D),cand(-n0/2,-n1/2,V1,W1,E0))
            for i,j,r in product(range(n),repeat=3):
                q0=cand(HALF*(LI[i]-LI[j]-m0),HALF*(LI[i]-LI[r]-m1),V0,W0,D)
                if not dists(q0,X0).ov(LI[i]):continue
                q1=cand((L[i]-L[j]-n0)/2,(L[i]-L[r]-n1)/2,V1,W1,E0)
                if fd(q1,xa)!=L[i]:continue
                attempt(q0,q1)
        yield ('cap',n,len(seen))


w='ABCCBAD'
H,co,ex=exactrows(w)
assert len(co)==25 and len(ex)==14
J=tangent_model(H)
cc=Counter()
for h,a,b in sorted(co|ex,key=lambda row:row[1]):
    h=h.monic()
    if h.as_expr() in (t,t*t-sp.Rational(1,3)):
        cc['A boundary']+=1;continue
    T=rn(a,b)
    f,g=modelT(h,J)
    for z,_ in g.factor_list()[1]:
        z=z.monic()
        for (c,d),_ in z.intervals(eps=sp.Rational(1,10**38),inf=0,sup=sp.Rational(58,100)):
            if z.as_expr() in (y0,y0*y0-sp.Rational(1,3)):
                cc['B boundary']+=1;continue
            Y=rn(c,d)
            if any(not crosspoly(F,T,Y).zero() for F in J if F!=0):
                cc['closure enclosure']+=1;continue
            v0=physical(w,T,Y)
            if isinstance(v0,str):
                cc[v0]+=1;continue
            data,anchors=v0
            if data[0]==8 and (h,a,b) not in ex:
                cc['complete no-extension phase']+=1;continue
            results=tuple(capphase(w,anchors,h,T,Y,f,bool(data[2]),bool(data[1])))
            assert results and all(z[0] in ('cap','exact boundary','equal deficit') for z in results)
            assert all(z[2]<=2 for z in results if z[0]=='cap')
            print('residual',float((a+b)/2),float((c+d)/2),data,results,flush=True)
            cc.update(results)
print('outcomes',sorted(cc.items(),key=str),flush=True)
