#!/usr/bin/env python3
"""Exact D-short/AB-long collision shard for reflected C7."""
#!/usr/bin/env python3
"""Exact D-short/AD-long reflected C7 shard, C=r+1/2."""
import sympy as sp
from sympy.polys.rings import ring
from sympy.polys.domains import QQ
from functools import lru_cache
from itertools import combinations,product
from collections import Counter


R,r=ring('r',QQ)
half=R(sp.Rational(1,2))
A=1-r*r; B=4*r*r-R(sp.Rational(1,4)); K=1-r+4*r*r
zp=R.zero;op=R.one
# D = (1/2-r)^2 + (T-Q)^2 = K - 2 TQ
# V^2 = D(4-D) lives in the TQ subfield.
G=(4*K-K*K-4*A*B,zp,zp,4*K-8)
los=(op,A,B,A*B)
rad=((A,),(B,zp),G)
mult={}
for i in range(8):
    for j in range(8):
        e=(i^j)&3
        a=los[(i&j)&3]
        if i&j&4:
            mult[i,j]=tuple((e^k,a*v*los[e&k]) for k,v in enumerate(G) if v)
        else:
            mult[i,j]=((i^j,a),)
def prod(a,b):
    z=[zp for _ in a]
    for i,x in enumerate(a):
        if x:
            for j,y in enumerate(b):
                if y:
                    for k,c in mult[i,j]:z[k]+=x*y*c
    return tuple(z)
def halfnorm(a,j):
    n=2**j;x,y=a[:n],a[n:]
    return tuple(b-c for b,c in zip(prod(x,x),prod(prod(y,y),rad[j])))
class K2:
    __slots__=('v',)
    def __init__(self,y):
        self.v=y.v if isinstance(y,K2) else y if isinstance(y,tuple) else (R(y),)+(zp,)*7
    def __add__(a,b):return K2(tuple(x+y for x,y in zip(a.v,K2(b).v)))
    __radd__=__add__
    def __neg__(a):return K2(tuple(-x for x in a.v))
    def __sub__(a,b):return a+-K2(b)
    def __rsub__(a,b):return K2(b)+-a
    def __mul__(a,b):return K2(prod(a.v,K2(b).v))
    __rmul__=__mul__
    def __pow__(a,n):
        assert n>=0;z=K2(1)
        for _ in range(n):z=z*a
        return z
    def __bool__(a):return any(a.v)
    def __hash__(a):return hash(a.v)
    def __eq__(a,b):return a.v==K2(b).v
    def norm(a):
        d=a.v
        for j in (2,1,0):d=halfnorm(d,j)
        assert bool(d[0])==bool(a)
        return d[0].monic() if d[0] else d[0]
def basis(k):return K2(tuple(op if i==k else zp for i in range(8)))
zero=K2(0);one=K2(1);rg=K2(r);hh=K2(half)
T=basis(1);S=basis(2);gg=basis(4)
k0=hh-rg;h0=T-S
D=k0**2+h0**2
CS=h0*gg+k0*D;SS=h0*gg-k0*D
CG=k0*gg-h0*D;SG=k0*gg+h0*D
X=((zero,zero),(-2*D*rg,-2*D*T),(CS-D,SG-2*D*T),(-D,-2*D*S),(D,-2*D*S),(D-CS,SG-2*D*T),(2*D*rg,-2*D*T))
assert D*(4-D)==K2(G+(zp,)*4)
def add(A,B):return A[0]+B[0],A[1]+B[1]
def sub(A,B):return A[0]-B[0],A[1]-B[1]
def sc(A,c):return A[0]*c,A[1]*c
def dot(A,B):return A[0]*B[0]+A[1]*B[1]
def dist(A,B):return dot(sub(A,B),sub(A,B))
def cross(A,B):return A[0]*B[1]-A[1]*B[0]
def clean(p):
    for f in (r,r-half,1-r,1+r):
        while p and not p.rem(f):p=p.exquo(f)
    return p.monic() if p else p
@lru_cache(None)
def norm(x):
    return clean(x.norm())
@lru_cache(None)
def phase0(f):
    if f.degree()<=0:return ()
    out=[]
    for q,n in sp.Poly(f.as_expr(),sp.Symbol('r'),domain=sp.QQ).factor_list()[1]:
        for (l,h),m in q.intervals(eps=sp.Rational(1,10**42),inf=0,sup=sp.Rational(1,2)):
            if h<=0 or l>=sp.Rational(1,2):continue
            out.append((q.monic(),l,h))
    return tuple(out)
def add_phases(P):
    out=set()
    for p in P:
        for f,_ in p.factor_list()[1]:
            out.update(phase0(f.monic()))
    return out

@lru_cache(None)
def crop(f):
    if f.degree()<=0:return f
    q=R.one
    for g,n in f.factor_list()[1]:
        if sp.Poly(g.as_expr(),sp.Symbol('r'),domain=sp.QQ).count_roots(sp.Rational(1,4),sp.Rational(1,2)):
            q*=g
    return q.monic()
@lru_cache(None)
def mod_dense(p,P0):
    ans=[0]*(p.degree()+1)
    for (i,),c in p.items():
        d=int(c.denominator)%P0
        if not d:return None
        ans[i]=int(c.numerator)*pow(d,-1,P0)%P0
    if not ans[-1]:return None
    return tuple(ans)
def fastgcd(f,g):
    if not f or not g or min(f.degree(),g.degree())<=0:return f.gcd(g)
    P0=1009;a,b=mod_dense(f,P0),mod_dense(g,P0)
    if a is None or b is None:return f.gcd(g)
    if len(a)<len(b):a,b=b,a
    a,b=list(a),list(b)
    while len(b)>1:
        k=pow(b[-1],-1,P0)
        while len(a)>=len(b):
            q=a[-1]*k%P0
            i=len(a)-len(b)
            for j,v in enumerate(b):a[i+j]=(a[i+j]-q*v)%P0
            while a and not a[-1]:a.pop()
        a,b=b,a
        if not b:break
    if len(b)==1:return R.one
    return f.gcd(g)

L=list(dict.fromkeys(dist(u,v) for u,v in combinations(X,2)))
assert len(L)==8
cols=add_phases({norm(a-b) for a,b in combinations(L,2)})
print('collision phases',len(cols),flush=True)
T0,T1,T2=X[:3]
V,W=sub(T1,T0),sub(T2,T0);E=cross(V,W);E2=E**2
A1=dot(T0,T0)-dot(T1,T1);A2=dot(T0,T0)-dot(T2,T2)
missing=set();tot=Counter()
EL=[E*l for l in L]
for i,j,k in product(range(8),repeat=3):
    b=(L[i]-L[j]-A1)*hh;d=(L[i]-L[k]-A2)*hh
    XP=(b*W[1]-d*V[1],V[0]*d-W[0]*b)
    if any(XP==sc(Q,E) for Q in X):
        tot['reference']+=1;continue
    f=crop(norm(dist(XP,sc(T0,E))-E2*L[i]))
    if f==R.one:
        tot['abs impossible']+=1;continue
    if not f:tot['abs identity']+=1
    else:tot['abs projection']+=1
    for j0,K0 in enumerate(X[3:],3):
        f0=2*dot(XP,sub(K0,T0))-E*(L[i]-dot(T0,T0)+dot(K0,K0))
        pcs=[f0+l for l in EL]
        if any(not x for x in pcs):continue
        g0=R.one
        for x in pcs:
            f1=norm(x)
            if f:f1=fastgcd(f1,f)
            g0=(g0*f1).exquo(g0.gcd(f1)).monic()
            if g0==f:break
        f=g0
        if f==R.one:
            tot['additional rejection '+str(j0)]+=1;break
    if f!=R.one:
        assert f
        missing.add(crop(f));tot['projected assignment']+=1
print('normal counts',sorted(tot.items()),flush=True)
ex=add_phases(missing)
assert len(cols)==14 and len(missing)==2 and len(ex)==2 and ex<=cols
print('extension phase equations',len(missing),'phase rows',len(ex),flush=True)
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
def icross(a,b): return a[0]*b[1]-a[1]*b[0]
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

CR,r0=ring('r',QQ)
@lru_cache(None)
def sign_r(P,phase):
    if not P:return 0
    p=sp.Poly(P.as_expr(),sp.Symbol('r'),domain=sp.QQ)
    H,a,b=phase
    p=p.rem(H)
    if p.is_zero:return 0
    def rng(c,d):
        f=g=0
        for q in p.all_coeffs():
            v=f*c,f*d,g*c,g*d
            f,g=min(v)+q,max(v)+q
        return f,g
    eps=sp.Rational(1,10**44)
    while True:
        l,m=rng(a,b)
        if l>0:return 1
        if m<0:return -1
        assert a<b
        a,b=H.refine_root(a,b,eps=eps)
        eps/=sp.Integer(10)**20

@lru_cache(None)
def sign_level(v,j,h):
    if j<0:return sign_r(v[0],h)
    n=2**j
    a,b=sign_level(v[:n],j-1,h),sign_level(v[n:],j-1,h)
    if not a:return b
    if not b or a==b:return a
    return a*sign_level(halfnorm(v,j),j-1,h)
@lru_cache(None)
def sign_bq(x,h):return sign_level(x.v,2,h)
def evp(f,RI):
    if not f:return Z
    z=Z
    for j in range(f.degree(),-1,-1):
        z=z*RI+I.rat(f.get((j,),QQ.zero))
    return z
def evalBQ(f,RI,TI,SI,GI):
    g=Z
    for k,y in enumerate(f.v):
        if y:
            z=evp(y,RI)
            if k&1:z=z*TI
            if k&2:z=z*SI
            if k&4:z=z*GI
            g=g+z
    return g
def cap(h,RI,TI,SI,GI,old,pts):
    n=len(old);k=8-n
    DI=(HALF-RI).sq()+(TI-SI).sq()
    diamI=(TWO*DI).sq()
    OLD=[evalBQ(z,RI,TI,SI,GI) for z in old]
    out=[]
    def equal(P,Q):return sign_bq(P-Q,h)==0
    def equals(x,y):return all(equal(a,b) for a,b in zip(x,y))
    for tr in (combinations(range(7),3) if k else ((0,1,2),)):
        a,b,c=tr
        P0,P1,P2=X[a],X[b],X[c]
        V,W=sub(P1,P0),sub(P2,P0)
        E=cross(V,W);E2=E*E
        U0,U1,U2=[pts[x] for x in tr]
        V0,W0=isu(U1,U0),isu(U2,U0)
        EI=icross(V0,W0)
        assert not EI.zero()
        n0=dot(P0,P0)-dot(P1,P1);n1=dot(P0,P0)-dot(P2,P2)
        m0,m1=sqnorm(U0)-sqnorm(U1),sqnorm(U0)-sqnorm(U2)
        refer=set()
        for O0 in X:
            z=[]
            for p in (P0,P1,P2):
                q=dist(O0,p)
                z.append(next((i for i,l in enumerate(old) if equal(q,l)),-1))
            refer.add(tuple(z))
        def quotient(b,d):
            return ((b*W0[1]-d*V0[1])/EI,(V0[0]*d-W0[0]*b)/EI)
        def num(b,d):
            return (b*W[1]-d*V[1],V[0]*d-W[0]*b)
        def assess_out(XI):
            ds=[dists(XI,p) for p in pts]
            if any(t.lo>diamI.hi for t in ds):return True
            nov=sorted((t for t in ds if all(not t.ov(l) for l in OLD)),key=lambda t:t.hi)
            hit=0;last=None
            for t in nov:
                if last is None or last<t.lo:
                    last=t.hi;hit+=1
            return hit>k
        def candidate(XP):
            if any(equals(XP,sc(q,E)) for q in X):return
            base=[l*E2 for l in old]
            novel=[]
            for P in X:
                v=dist(XP,sc(P,E))
                if not any(equal(v,l) for l in base+novel):novel.append(v)
                if len(novel)>k:return
            if not any(equals(sc(ZP,E),sc(XP,D)) for ZP,D in out):
                out.append((XP,E))
        if k:
            XI=quotient(-HALF*m0,-HALF*m1)
            if not assess_out(XI):candidate(num(-hh*n0,-hh*n1))
        for i,j,k0 in product(range(n),repeat=3):
            if (i,j,k0) in refer:continue
            XI=quotient(HALF*(OLD[i]-OLD[j]-m0),HALF*(OLD[i]-OLD[k0]-m1))
            if not dists(XI,U0).ov(OLD[i]) or assess_out(XI):continue
            XP=num((old[i]-old[j]-n0)*hh,(old[i]-old[k0]-n1)*hh)
            if sign_bq(dist(XP,sc(P0,E))-E2*old[i],h)==0:candidate(XP)
    return len(out)
def resolve(cols,ex):
    stats=Counter()
    cos_angles=(rg*SS+T*SG,2*D-D**2,CS,2*D*(one-2*rg**2))
    for phase in sorted(cols|ex,key=lambda a:a[1]):
        f,a,b=phase
        RI=rn(a,b)
        if sign_r(4*r-1,phase)<=0:
            stats['outside physical radius']+=1;continue
        TI=(ONE-RI.sq()).sqrt();SI=(FOUR*RI.sq()-I.rat(sp.Rational(1,4))).sqrt()
        DI=(HALF-RI).sq()+(TI-SI).sq();GI=(DI*(FOUR-DI)).sqrt()
        if sign_bq(CG,phase)<=0 or sign_bq(CS-D,phase)<=0:
            stats['outside physical curve']+=1;continue
        pts=[tuple(evalBQ(z,RI,TI,SI,GI) for z in P) for P in X]
        if any(sign_bq(z,phase)==0 for z in (a-b for a,b in combinations(cos_angles,2))):
            stats['equal deficits']+=1;continue
        old=[]
        for l in L:
            if not any(sign_bq(l-q,phase)==0 for q in old):
                old.append(l)
        n=len(old)
        if n==8 and phase not in ex:
            stats['full no-extension']+=1;continue
        if n<6:
            print('small unresolved',float((a+b)/2),n,flush=True);stats['small unresolved']+=1;continue
        k=cap(phase,RI,TI,SI,GI,old,pts)
        print('phase cap',float((a+b)/2),n,k,flush=True)
        stats[(n,k)]+=1
    assert stats=={'equal deficits':1,'full no-extension':4,'outside physical curve':7,'outside physical radius':1,(7,0):1}
    print('outcomes',sorted(stats.items(),key=str),flush=True)
resolve(cols,ex)
