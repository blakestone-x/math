#!/usr/bin/env python3
"""Exact pair-profile guard for six-anchor perpendicular antipodal triple."""
from itertools import combinations, product
from collections import Counter
from math import gcd
from functools import reduce
import sympy as sp

zero=()
one=(1,)
A=(1,0,1)
C=(1,0,-1)
D=(0,2)
def trim(L):
    while L and not L[-1]: L.pop()
    return tuple(L)
def add(a,b):
    return trim([(a[i] if i<len(a) else 0)+(b[i] if i<len(b) else 0)
                 for i in range(max(len(a),len(b)))])
def neg(a):return tuple(-x for x in a)
def sub(a,b):return add(a,neg(b))
def mul(a,b):
    if not a or not b:return zero
    w=[0]*(len(a)+len(b)-1)
    for i,c in enumerate(a):
        for j,d in enumerate(b):w[i+j]+=c*d
    return trim(w)
def sc(a,c):return tuple(c*x for x in a) if c else zero
def canon(p):
    if not p:return p
    d=reduce(gcd,p)*(-1 if p[-1]<0 else 1)
    return tuple(x//d for x in p)
def va(a,b):return tuple(add(x,y) for x,y in zip(a,b))
def vs(a,b):return tuple(sub(x,y) for x,y in zip(a,b))
def vm(a,k):return tuple(mul(x,k) for x in a)
def det2(a,b,c,d):return sub(mul(a,d),mul(b,c))
def det3(a,b,c):
    return add(sub(mul(a[0],det2(b[1],b[2],c[1],c[2])),
                   mul(a[1],det2(b[0],b[2],c[0],c[2]))),
               mul(a[2],det2(b[0],b[1],c[0],c[1])))
B=mul(C,A)
G=sub(mul(C,C),mul(D,D))
A2=mul(A,A)
D2=mul(D,D)
L=((B,zero,zero),(neg(B),zero,zero),(G,zero,zero),(neg(G),zero,zero),
   (zero,one,zero),(zero,one,one),(zero,one,(-1,)))
pairs=list((i,j) for i in range(7) for j in range(i,7))
def pair_profiles(T=()):
    if len(T)==3:
        yield T
        return
    for P in pairs:
        same=T.count(P)
        if same>=2 or (same and P[0]==P[1]):continue
        if any(Q!=P and set(P)&set(Q) for Q in T):continue
        yield from pair_profiles(T+(P,))

def expr(p,t):
    return sp.Poly.from_list(p[::-1],t).as_expr() if p else sp.Integer(0)
def ledger():
    t,w=sp.symbols('t w')
    AA,DD=expr(A,t),expr(D,t)
    R,counts={},Counter()
    def put(p,T,mask,flips):
        if not p:return
        if isinstance(p,tuple):p=expr(p,t)
        g=sp.Poly(p,t,domain=sp.QQ).monic()
        if g.degree()>0:R.setdefault(g,set()).update((T,mask,f) for f in flips)
    for T in pair_profiles():
        early=next((i for i,(a,b) in enumerate(T) if a!=b),None)
        if early is None:continue
        sums=[va(L[a],L[b]) for a,b in T]
        for mask in range(8):
            if mask>>early&1 or any(a==b and mask>>i&1 for i,(a,b) in enumerate(T)):continue
            Z=[vs(L[a],L[b]) if mask>>i&1 else vs(L[b],L[a]) for i,(a,b) in enumerate(T)]
            eq=[vs(sums[1],sums[0]),vs(sums[2],sums[0]),vs(vm(va(Z[1],Z[2]),A),vm(Z[0],sc(C,2)))]
            RR=[[g[1],g[2],neg(g[0])] for g in eq]
            rank=arank=0
            pivot=obs=double=None
            for (i,j),(a,b) in product(combinations(range(3),2),combinations(range(3),2)):
                p=det2(RR[i][a],RR[i][b],RR[j][a],RR[j][b])
                if p:
                    arank=2
                    if b<2:rank=2;double=i,j,p
                    elif not obs:obs=p
            p=det3(*RR)
            if p:arank=3;obs=p
            for i in range(3):
                if RR[i][0] or RR[i][1]:
                    rank=max(rank,1)
                    if pivot is None:pivot=i
            if not arank:
                if rank:arank=rank
                else:
                    obs=next((r[0] for r in eq if r[0]),None)
                    if obs:arank=1
            if arank>rank:
                counts["inconsistent"]+=1
                put(obs,T,mask,(-1,1))
                continue
            if rank==0:
                assert T==((4,4),(5,6),(5,6))
                counts["identity vertical"]+=1
                continue
            V=vs(Z[1],Z[2])
            if rank==2:
                i,j,p=double
                N=[det2(RR[i][2],RR[i][1],RR[j][2],RR[j][1]),
                   det2(RR[i][0],RR[i][2],RR[j][0],RR[j][2])]
                def ev(F):return add(add(mul(F[0],p),mul(F[1],N[0])),mul(F[2],N[1]))
                S,x,y=ev(sums[0]),ev(Z[0]),ev(V)
                ap=sub(mul(N[1],N[1]),mul(D2,mul(add(sc(N[0],2),mul(A2,p)),p)))
                norm=sub(sub(add(sc(mul(D2,mul(x,x)),4),mul(A2,mul(y,y))),
                             sc(mul(mul(A2,A2),mul(D2,mul(p,p))),16)),sc(mul(A2,mul(D2,mul(S,p))),16))
                unit=sc(mul(D2,mul(sub(add(S,sc(N[0],2)),sc(mul(A2,p),2)),p)),2)
                for flip in (-1,1):
                    cand=next((x for x in (ap,norm,sub(unit,sc(mul(N[1],y),flip))) if x),None)
                    assert cand
                    put(cand,T,mask,(flip,))
                put(p,T,mask,(-1,1))
                counts["full rank"]+=1
                continue
            p,a,b=map(lambda f:expr(f,t),eq[pivot])
            if a:
                J=w
                H=(-p-b*w)/a
                put(a,T,mask,(-1,1))
            else:
                J=-p/b
                H=(J*J-AA*AA*DD*DD)/(2*DD*DD)
                put(b,T,mask,(-1,1))
            def ep(F):return expr(F[0],t)+expr(F[1],t)*H+expr(F[2],t)*J
            S,x,y=ep(sums[0]),ep(Z[0]),ep(V)
            ap=sp.cancel(J*J-DD*DD*(2*H+AA*AA)).as_numer_denom()[0]
            norm=4*DD*DD*x*x+AA*AA*y*y-16*AA**4*DD*DD-16*AA*AA*DD*DD*S
            unit=2*DD*DD*(S+2*H-2*AA*AA)
            for flip in (-1,1):
                N=sp.cancel(norm).as_numer_denom()[0]
                U=sp.cancel(unit-flip*J*y).as_numer_denom()[0]
                if not a:
                    g=next((z for z in (N,U) if z),None)
                    assert g
                    put(g,T,mask,(flip,))
                else:
                    g=next((g for k in (0,1,2) if (g:=sp.resultant(ap,N+k*U,w))),None)
                    assert g
                    put(g,T,mask,(flip,))
            counts["rank one"]+=1
    print("generic rows",sorted(counts.items()),"obstructions",len(R),flush=True)
    F={}
    for p,rows in R.items():
        for g,e in p.factor_list()[1]:
            g=g.monic()
            if g.degree()==0 or g in F and F[g] is None:continue
            if g not in F:
                good=g.as_expr() not in (t,t-1, t*t+2*t-1,t*t-sp.Rational(1,3)) and bool(g.count_roots(0,1))
                F[g]=set() if good else None
            if F[g] is not None:F[g].update(rows)
    F={g:S for g,S in F.items() if S is not None}
    print("finite angle factors",len(F), "row-clause incidences",sum(map(len,F.values())),
          "degrees",sorted(Counter(g.degree()for g in F).items()),flush=True)
    return F


from sympy.polys.polyclasses import ANP
class Field:
    def __init__(self,h):
        self.h=h
        mod=[sp.QQ.convert(x) for x in h.all_coeffs()]
        self.el=lambda L:ANP([sp.QQ.convert(x) for x in L],mod,sp.QQ)
        self.z,self.one,self.v=self.el([]),self.el([1]),self.el([1,0])
        self.add=lambda a,b:a+b
        self.sub=lambda a,b:a-b
        self.mul=lambda a,b:a*b
        self.div=lambda a,b:a/b
        self.is_zero=lambda a:not a
        self.intervals=[I for I,e in h.intervals()]
        self.cache={}
    def sign(self,p,i):
        if not p:return 0
        K=tuple(p.to_list()),i
        if K in self.cache:return self.cache[K]
        C=[sp.Rational(x) for x in K[0]]
        while True:
            a,b=self.intervals[i]
            A=B=sp.Integer(0)
            for c in C:
                V=(A*a,A*b,B*a,B*b)
                A,B=min(V)+c,max(V)+c
            if A>0:self.cache[K]=1;return 1
            if B<0:self.cache[K]=-1;return -1
            assert a<b
            self.intervals[i]=self.h.refine_root(a,b,steps=8)


def exact(F,rows):
    oo,zz,t=F.one,F.z,F.v
    def ev(x):
        y=zz
        for k in x[::-1]:y=y*t+k
        return y
    a,d=ev(A),ev(D);a2,d2=a*a,d*d
    if not d:return 0,0,[]
    lbs=list(map(ev,(B,neg(B),G,neg(G))))
    probe=[i for i in range(len(F.intervals)) if all(F.sign(x,i)>0 for x in (t,oo-t))]
    H=(-a2/2,zz,oo/(2*d2))
    J=(zz,oo)
    def term(R):return add((ev(R[0]),ev(R[2])),sc(H,ev(R[1])))
    def rem(p,q):
        p=list(p)
        while len(p)>=len(q):
            off=len(p)-len(q); m=p[-1]/q[-1]
            for j,e in enumerate(q):p[off+j]-=m*e
            p=list(trim(p))
        return tuple(p)
    def divide(p,q):
        p=list(p);R=[zz]*(len(p)-len(q)+1)
        while len(p)>=len(q):
            off=len(p)-len(q);m=p[-1]/q[-1];R[off]=m
            for j,e in enumerate(q):p[off+j]-=m*e
            p=list(trim(p))
        assert not p;return trim(R)
    def gcd(p,q):
        while q:p,q=q,rem(p,q)
        return tuple(x/p[-1] for x in p) if p else zero
    def at(p,w):
        z=zz
        for x in p[::-1]:z=z*w+x
        return z
    def ext(p,iseq,Qx,Qy):
        normal=lambda x:rem(x,p)
        def av(x,y):return normal(add(x,y))
        def su(x,y):return normal(sub(x,y))
        def mu(x,y):return normal(mul(x,y))
        def ss(x,c):return normal(sc(x,c))
        def ds(x,y):return av(mu(su(x[0],y[0]),su(x[0],y[0])),
                               mu(su(x[1],y[1]),su(x[1],y[1])))
        c=ev(C)/a;d=ev(D)/a
        anchors=[((x,),(y,)) for x,y in ((oo,zz),(-oo,zz),(c,d),(-c,-d),(c,-d),(-c,d))]
        anchors += [((zz,),ss(J,oo/(a*d))), (normal(Qx),normal(Qy))]
        radii=[(2+2*l/a2,)for l in lbs]+[av((2*oo,),ss(z,2*oo/a2)) for z in (H,add(H,J),sub(H,J))]
        N=0
        for r,s,t in product(radii,repeat=3):
            x=ss(su(s,r),oo/4)
            y=ss(su(su(ss(av(r,s),oo/2),t),ss(x,2*c)),oo/(2*d))
            P=x,y
            if not iseq(su(ds(P,anchors[0]),r)):continue
            if all(any(iseq(su(ds(P,T),r)) for r in radii) for T in anchors):
                N+=1
        return N
    guards=[J,H,sub((a2,),add(H,J)),add((a2,),sub(H,J))]
    so=0;sd=0;out=[]
    for T,mask,flip in rows:
        S=[va(L[i],L[j]) for i,j in T]
        Z=[vs(L[i],L[j]) if mask>>b&1 else vs(L[j],L[i]) for b,(i,j) in enumerate(T)]
        X,Y=term(Z[0]),term(vs(Z[1],Z[2]))
        eq=[term(vs(S[1],S[0])),term(vs(S[2],S[0])),
            term(vs(vm(va(Z[1],Z[2]),A),vm(Z[0],sc(C,2))))]
        eq.append(sub(sub(add(sc(mul(X,X),4*d2),sc(mul(Y,Y),a2)),(16*a2*a2*d2,)),
                      sc(term(S[0]),16*a2*d2)))
        eq.append(sub(sc(sub(add(term(S[0]),sc(H,2)),(2*a2,)),2*d2),sc(mul(J,Y),flip)))
        p=reduce(gcd,eq,zero)
        if not p:raise AssertionError((F.h,T,mask,flip,"identically free"))
        if len(p)<=1:continue
        so+=1
        p=divide(p,gcd(p,tuple(i*z for i,z in enumerate(p) if i)))
        for f in (H,add(H,J),sub(H,J)):
            for l in lbs:
                p=divide(p,gcd(p,sub(f,(l,))))
        for g in guards:p=divide(p,gcd(p,g))
        if len(p)<=1:continue
        sd+=1
        if len(p)==2:
            j0=-p[0]/p[1]
            sig=[at(g,j0) for g in guards]
            for k in probe:
                if all(F.sign(g,k)>0 for g in sig):
                    m=ext(p,lambda q:not at(q,j0),sc(X,flip*oo/(2*a2)),sc(Y,flip*oo/(4*a*d)))
                    out.append((T,mask,flip,k,tuple(j0.to_list()),"isolate count",m))
        elif len(p)==3:
            low,b,lead=p
            low,b=low/lead,b/lead
            Delta=b*b-4*low
            for k in probe:
                if F.sign(Delta,k)<=0:continue
                for flip0 in (-1,1):
                    def sign_q(g):
                        l,m=(list(rem(g,p))+[zz,zz])[:2]
                        X0,Y0=2*l-b*m,flip0*m
                        sx,sy=F.sign(X0,k),F.sign(Y0,k)
                        if not sx:return sy
                        if not sy or sx==sy:return sx
                        return sx*F.sign(X0*X0-Delta*Y0*Y0,k)
                    if all(sign_q(g)>0 for g in guards):
                        m=ext(p,lambda q:sign_q(q)==0,sc(X,flip*oo/(2*a2)),sc(Y,flip*oo/(4*a*d)))
                        out.append((T,mask,flip,k,flip0,"isolate count",m))
        else:
            out.append((T,mask,flip,"unresolved degree",len(p)-1))
    return so,sd,out
N=M=0;P=[]
for g,S in sorted(ledger().items(),key=lambda p:sp.default_sort_key(p[0].as_expr())):
    n,m,o=exact(Field(g),S)
    N+=n;M+=m
    if o:
        print("support",g.as_expr(),sorted(o),flush=True)
        P.extend((g.as_expr(),z)for z in o)
assert N==22 and M==8 and len(P)==2
assert all(q==sp.Symbol("t")**4-2*sp.Symbol("t")**2+sp.Rational(1,5)
           and z[-2:]==("isolate count",0) for q,z in P)
print("specialized nonconstant J polynomials",N,"after nonzero guards",M,"physical oriented rows",len(P))
print("admissible isolated points in either matched core",0)
