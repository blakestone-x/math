#!/usr/bin/env python3
"""Threefold C9 trunk phase palette."""
import sympy as sp
from sympy.polys.rings import ring
from sympy.polys.domains import QQ
from itertools import combinations,product
from collections import Counter

K=QQ.algebraic_field(sp.sqrt(3))
R,t=ring('t',K)
one=R.one
T=(1+t*t)**2
d=1+t*t
def add(u,v):return u[0]+v[0],u[1]+v[1]
def sub(u,v):return u[0]-v[0],u[1]-v[1]
def scl(x,v):return x*v[0],x*v[1]
def cmul(u,v):return u[0]*v[0]-u[1]*v[1],u[0]*v[1]+u[1]*v[0]
def dot(u,v):return u[0]*v[0]+u[1]*v[1]
def cp(u,v):return u[0]*v[1]-u[1]*v[0]
def norm(u):return dot(u,u)
def ds(a,b):return norm(sub(a,b))
q=(t*t-1,2*t)
w=(R(K.from_sympy(-sp.Rational(1,2))),R(K.from_sympy(sp.sqrt(3)/2)))
e=[(T,R.zero),scl(d,q),cmul(q,q)]
dirs=e+[cmul(w,v) for v in e]+[cmul(w,cmul(w,v)) for v in e]
A=[(R.zero,R.zero)]
for v in dirs:A.append(add(A[-1],v))
assert A.pop()==(R.zero,R.zero)
assert all(ds(A[i],A[j])==ds(A[-i%9],A[-j%9]) for i,j in combinations(range(9),2))
assert all(ds(A[i],A[j])==ds(A[(i+3)%9],A[(j+3)%9]) for i,j in combinations(range(9),2))
L=list(dict.fromkeys(ds(A[i],A[j]) for i,j in combinations(range(9),2)))
assert len(L)==7 and L[0]==T*T
C0=tuple(x/R(3) for x in add(A[0],add(A[3],A[6])))
assert all(ds(A[i],C0)==ds(A[1],C0) for i in (1,2,4,5,7,8))
PHASE_CAP=sp.Rational(27,100)

def qnorm(f):
    # conjugate by sqrt(3)->-sqrt(3), then clear rational result.
    other=R.from_dict({k:K.from_sympy(K.to_sympy(v).subs(sp.sqrt(3),-sp.sqrt(3))) for k,v in f.items()})
    rat=f*other
    return sp.Poly(rat.as_expr(),sp.Symbol('t'),domain=QQ)
def clean(f):
    for z in (t,1-t,1+t,1+t*t):
        while f and not f.rem(z):f=f.exquo(z)
    return f
def roots(g):
    fs=[]
    for f,_ in g.factor_list()[1]:
        inc=f.intervals(eps=sp.Rational(1,10**30),inf=0,sup=PHASE_CAP)
        if inc:fs.append((f,inc))
    return fs
def cmap():
    ps={}
    for i,j in combinations(range(7),2):
        z=clean(L[i]-L[j])
        f=qnorm(z)
        for g,rr in roots(f):
            ps.setdefault(g.as_expr(),[]).append((i,j))
    for g,pairs in ps.items():
        print("collision",g,pairs,[(float((a+b)/2),m) for (a,b),m in sp.Poly(g).intervals(eps=sp.Rational(1,10**15),inf=0,sup=PHASE_CAP)])
    return ps


from functools import lru_cache
SIX=(1,2,4,5,7,8)
FOUR=list(combinations(SIX,4))
reps=sorted({min(tuple(sorted((sg*i+k)%9 for i in ix)) for sg in (-1,1) for k in (0,3,6)) for ix in FOUR})
assert reps==[(1,2,4,5),(1,2,4,7),(1,2,4,8),(1,2,5,7)]

def model(ix):
    a,b,c,e=[sub(A[i],C0) for i in ix]
    v=sub(b,a);w0=sub(c,a)
    den=2*cp(v,w0)
    assert den
    const=(R.zero,R.zero)
    return a,b,c,e,v,w0,den,const

PR=65521
assert all(PR%p for p in range(2,256))
W=next(x for x in range(PR) if x*x%PR==3)
@lru_cache(maxsize=10000)
def image(v):
    a=0
    for b in v.to_list():
        if b.denominator%PR==0:return None
        a=(a*W+int(b.numerator)*pow(int(b.denominator),-1,PR))%PR
    return a

def modvec(f):
    a=[0]*(f.degree()+1)
    for (j,),c in f.items():
        v=image(c)
        if v is None:return None
        a[j]=v
    return a if a[-1] else None

def maybe(a,b):
    if a is None or b is None:return True
    a=list(a);b=list(b)
    while b:
        u=pow(b[-1],-1,PR)
        while len(a)>=len(b):
            j=len(a)-len(b)
            c=a[-1]*u%PR
            for i,v in enumerate(b):a[i+j]=(a[i+j]-c*v)%PR
            while a and a[-1]==0:a.pop()
        a,b=b,a
    return len(a)>1

@lru_cache(None)
def dfactors(den):
    return tuple(z for z,_ in den.factor_list()[1])

def clean_all(f,den):
    for z in dfactors(den):
        while f and not f.rem(z):
            f=f.exquo(z)
    return clean(f)


from math import comb
@lru_cache(maxsize=40000)
def poss(f):
    if not f:return True
    d=f.degree()
    if d<=0:return False
    v=[K.zero]*(d+1)
    for (i,),x in f.items():
        v[i]=x*K(27**i*100**(d-i))
    def sg(x):
        if not x:return 0
        l=x.to_list()
        if len(l)==1:return 1 if l[0]>0 else -1
        b,a=l
        if a>=0 and b>=0:return 1
        if a<=0 and b<=0:return -1
        return (1 if a>0 else -1) if a*a>3*b*b else (1 if b>0 else -1)
    signs=set()
    for j in range(d+1):
        q=K.zero
        for i in range(j+1):
            if v[i]:q+=v[i]*K(comb(d-i,j-i))
        k=sg(q)
        if k:signs.add(k)
        if len(signs)>1:return True
    return False

def weights(ix):
    B=[A[i] for i in ix]
    w=[]
    for i in range(4):
        a,b,c=(B[j] for j in range(4) if j!=i)
        w.append((-1)**i*cp(sub(b,a),sub(c,a)))
    g=w[0].gcd(w[1]).gcd(w[2]).gcd(w[3])
    W=[x.exquo(g) for x in w]
    # The initial (unreduced) weights are nonzero 3-anchor circle determinants.
    return W

def ledger():
    stats=Counter()
    keep={}
    identities=[]
    l0=[p.exquo(T) for p in L]
    for ix in reps:
        print('quadruple',ix,flush=True)
        a,b,c,e,v,w0,den,offset=model(ix)
        W=weights(ix)
        # All scalar linear relations precomputed as short univariate polynomials.
        terms=[[m*x for x in l0] for m in W]
        for labels in product(range(1,7),repeat=3):
            if max(map(labels.count,labels))>=3:continue
            i,j,k=labels
            z=terms[0][i]+terms[1][j]+terms[2][k]
            options=[]
            for l in range(1,7):
                if labels.count(l)>=2:continue
                g=clean(z+terms[3][l])
                stats['fourth checked']+=1
                if poss(g):options.append((l,g))
            if not options:continue
            C=add(offset,(L[i]-L[j],L[i]-L[k]))
            X=(C[0]*w0[1]-v[1]*C[1],v[0]*C[1]-C[0]*w0[0])
            if any(X==scl(den,sub(x,C0)) for x in [*A,C0]):
                stats['identity core or center trajectory']+=1
                continue
            f=clean_all(norm(sub(X,scl(den,a)))-den*den*L[i],den)
            if not poss(f):continue
            if not f:stats['initial identity']+=1
            m0=modvec(f) if f else None
            for l,f4 in options:
                f4=clean_all(f4,den)
                if f and f4 and not maybe(m0,modvec(f4)):continue
                g=f.gcd(f4)
                if not g:
                    stats['full identity trajectory']+=1
                    identities.append((ix,labels,l))
                    print('identity',ix,labels,l,flush=True)
                elif g.degree()>0:
                    g=g.monic()
                    stats['nonconstant gcd']+=1
                    if g not in keep:keep[g]=[]
                    keep[g].append((ix,labels,l))
    return stats,keep,identities

from fractions import Fraction
from math import isqrt
from itertools import combinations, combinations_with_replacement, product

Q=1<<190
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

from itertools import combinations,product,combinations_with_replacement
def cmul(a,b):return a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0]
def const(a):return I(a*Q)
ROOT2=const(2).sqrt();ROOT3=const(3).sqrt();ROOT5=const(5).sqrt()
ROT=(-HALF,HALF*ROOT3)
SIX=(1,2,4,5,7,8)
def core(t):
    d=ONE+t.sq()
    q=(t.sq()-ONE)/d,(TWO*t)/d
    E=[(ONE,Z),q,cmul(q,q)]
    edges=E+[cmul(ROT,x) for x in E]+[cmul(cmul(ROT,ROT),x) for x in E]
    ans=[(Z,Z)]
    for e in edges[:-1]:ans.append(add(ans[-1],e))
    assert all(not (a[0].ov(b[0]) and a[1].ov(b[1])) for a,b in combinations(ans,2))
    assert all(dists(ans[i],ans[j]).ov(ONE) for i,j in [(k,(k+1)%9) for k in range(9)])
    return ans
def groups(z):
    out=[]
    for x in sorted(z,key=lambda y:(y.lo,y.hi)):
        if out and out[-1].ov(x):
            out[-1]=out[-1].join(x)
        else:out.append(x)
    return tuple(out)
def circum(a,b,L,M):
    v=sub(b,a);vv=sqnorm(v)
    k=(L-M+vv)/(TWO*vv)
    z=(L-k.sq()*vv)/vv
    if z.hi<0:return
    foot=add(a,mul(k,v));step=mul(z.sqrt(),turn(v))
    yield 1,add(foot,step)
    yield -1,sub(foot,step)
def core_classes(A,K):
    codes={}
    for i,j in combinations(range(9),2):
        u=dists(A[i],A[j])
        got=[k for k,L in enumerate(K) if L.ov(u)]
        assert len(got)==1
        codes[i,j]=codes[j,i]=got[0]
    return codes
def assigned(A,L):
    a,b,c=[A[k] for k in (1,2,4)]
    v,w=sub(b,a),sub(c,a)
    D=cross(v,w)
    assert not D.zero()
    A2=sqnorm(a);B2=sqnorm(b);C2=sqnorm(c)
    boxes=[]
    for i,j,k in product(L,repeat=3):
        u=HALF*(B2-A2+i-j);z=HALF*(C2-A2+i-k)
        y=(u*w[1]-z*v[1])/D,(v[0]*z-w[0]*u)/D
        ds=[dists(y,x) for x in A]
        if any(d.lo>Q or not any(d.ov(l) for l in L) for d in ds):continue
        z=y
        k0=0
        while k0<len(boxes):
            b=boxes[k0]
            if z[0].ov(b[0]) and z[1].ov(b[1]):
                z=z[0].join(b[0]),z[1].join(b[1])
                boxes.pop(k0)
                k0=0
            else:k0+=1
        boxes.append(z)
    assert all(sum((v.hi-v.lo)**2 for v in b)<Q*min(x.lo for x in L) for b in boxes)
    return len(boxes)


@lru_cache(maxsize=30000)
def coef(x):
    v=Z
    for y in x.to_list():
        v=v*ROOT3+I.rat(y)
    return v
def ev(p,t0):
    q=Z
    if p:
        for k in range(p.degree(),-1,-1):
            q=q*t0+coef(p.get((k,),K.zero))
    return q
def seed(row):
    ix,labels,l=row
    a,b,c,e,v,w0,den,offset=model(ix)
    i,j,k=labels
    C=(L[i]-L[j],L[i]-L[k])
    X=(C[0]*w0[1]-v[1]*C[1],v[0]*C[1]-C[0]*w0[0])
    return den,X
def clean_identities(ids):
    extra={}
    for row in ids:
        den,X=seed(row)
        E=[norm(sub(X,scl(den,sub(a,C0)))) for a in A]
        D=den*den
        known=[D*v for v in L]
        novelty=list(dict.fromkeys(e for e in E if e not in known))
        assert len(novelty)==3
        c,d=novelty[:2]
        for g in [c-d,*[x-y for x in (c,d) for y in known]]:
            g=clean_all(g,den).monic()
            if g.degree()>0:extra.setdefault(g,[]).append(row)
    return extra

t0_sym=sp.Symbol('t')
COLLISIONS={t0_sym**2-4*t0_sym+1,3*t0_sym**6-27*t0_sym**4+33*t0_sym**2-1,
            9*t0_sym**4-54*t0_sym**2+1,25*t0_sym**4-22*t0_sym**2+1}
@lru_cache(maxsize=15000)
def isol(g):
    gp=qnorm(g)
    out=[]
    # Use irreducible rational factors to recognize the exceptional phases.
    for p,_ in gp.factor_list()[1]:
        for (lo,hi),_ in p.intervals(eps=sp.Rational(1,10**45),inf=0,sup=PHASE_CAP):
            if hi<=0 or lo>=PHASE_CAP:continue
            out.append((p.as_expr(),lo,hi))
    return out

def physical(row,poly,lo,hi):
    if poly in COLLISIONS:return 'exceptional phase'
    ti=I(I.rat(lo).lo,I.rat(hi).hi)
    if ti.lo>=I.rat(Fraction(27,100)).hi or (TWO-ROOT3).hi<=ti.lo:return 'endpoint'
    TT=ev(T,ti)
    Z0=tuple(ev(x,ti)/TT for x in C0)
    AA=[tuple(ev(x,ti)/TT for x in a) for a in A]
    LL=[ev(v,ti)/TT.sq() for v in L]
    assert len(groups(LL))==7
    if any(y.lo>Q for y in LL):return 'core diameter'
    den,X=seed(row)
    D=ev(den,ti)
    assert not D.zero()
    P=tuple(ev(x,ti)/(D*TT)+z for x,z in zip(X,Z0))
    dd=[dists(P,z) for z in AA]
    if any(x.lo>=Q for x in dd):return 'noncontact'
    ix,labels,l=row
    if any(not dd[i].ov(LL[j]) for i,j in zip(ix,(*labels,l))):return 'assigned distances'
    pal=groups(LL+dd)
    if len(pal)>8:return 'too many labels'
    assert len(pal)==8
    cap=assigned(AA,pal)
    assert cap<=3
    return ('eight-label cap',cap)

def main():
    stats,D,ids=ledger()
    print("algebra",sorted(stats.items()),"unique gcds",len(D),flush=True)
    E=clean_identities(ids)
    print("identity collision equations",len(E),flush=True)
    for g,v in E.items():
        D.setdefault(g,[]).extend(v)
    counts=Counter()
    for i,(g,rr) in enumerate(sorted(D.items(),key=lambda x:str(x[0]))):
        z=isol(g)
        if not z:continue
        co=Counter()
        for poly,lo,hi in z:
            for row in rr:
                a=physical(row,poly,lo,hi)
                if isinstance(a,tuple):print('support row',row,poly,a,flush=True)
                co[a]+=1
        print("phase rows",i,len(rr),len(z),sorted(co.items(),key=str),flush=True)
        counts.update(co)
    print("results",sorted(counts.items(),key=str),flush=True)

if __name__=='__main__':main()
