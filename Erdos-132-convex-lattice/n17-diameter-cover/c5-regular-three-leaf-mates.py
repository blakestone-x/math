#!/usr/bin/env python3
"""Regular pentagon: three-leaf mate phase and extension certificates."""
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

E0=[scl((ell-one)*d, v) for v in S]
# r_axis=ell-1 and the ray points away from the host anchor.
E0=[scl(-1,v) for v in E0]
EP=[mulc(a,X) for a in S]
EN=[mulc(a,(X[0],-X[1])) for a in S]
CORE=[scl(d,a) for a in S]
def ckey(mask,sgn):
    return tuple(sorted(zip(mask,sgn)))
def can(key):
    return min(tuple(sorted(((s*i+k)%5,s*j) for i,j in key)) for s in (-1,1) for k in range(5))
def leaves(sig):
    return [E0[a] if b==0 else EP[a] if b>0 else EN[a] for a,b in sig]
def supports():
    keys=set()
    for mask in combinations(range(5),3):
        for sgn in product((-1,0,1),repeat=3):
            if sgn.count(0)>1:continue
            keys.add(can(ckey(mask,sgn)))
    for sig in sorted(keys):
        pts=CORE+leaves(sig)
        p=list(dict.fromkeys(nc(sub(u,v)) for u,v in combinations(pts,2)))
        yield sig,pts,p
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

def groups(z):
    out=[]
    for x in sorted(z,key=lambda y:(y.lo,y.hi)):
        if out and out[-1].ov(x):out[-1]=out[-1].join(x)
        else:out.append(x)
    return tuple(out)

TH=sp.Rational(4,25)
@lru_cache(None)
def isolate(g):
    bounds=[]
    if g.degree()<=0:return ()
    for f,_ in rqnorm(g).factor_list()[1]:
        for (lo,hi),_ in f.intervals(eps=sp.Rational(1,10**42),inf=0,sup=TH):
            if hi<=0 or lo>=TH:continue
            bounds.append((f.as_expr(),lo,hi))
    return bounds

def fcan(g):
    g=clean(g)
    return g.monic()
def support_roots(pal):
    F={fcan(a-b) for a,b in combinations(pal[:9],2)}
    ans=set()
    for g in F:
        ans.update(isolate(g))
    return ans

RB=rqnorm(clean(nc(X)-d*d))
assert RB.count_roots(-sp.Rational(4,25),sp.Rational(4,25))==2

def physical(sig,pts,tform):
    f,lo,hi=tform
    b0=RB.gcd(sp.Poly(f,sp.Symbol('t'),domain=QQ))
    if b0.degree()>0 and b0.count_roots(lo,hi):return 'exact radius boundary'
    ti=bc(lo,hi)
    E=ev(d,ti)
    ref=[tuple(ev(z,ti)/E for z in v) for v in pts]
    if any(sqnorm(p).lo>=Q for p in ref[5:]):return 'radius'
    ds=[dists(a,b) for a,b in combinations(ref,2)]
    if any(x.lo>D0.hi for x in ds):return 'diameter'
    pal=groups(ds)
    if len(pal)>8:return 'palette'
    return ref,pal

D2=d*d
V0=sub(S[1],S[0]);W0=sub(S[2],S[0]);E0v=2*cross(V0,W0)
assert E0v.degree()==0
def cand(i,j,k,PAL):
    a,b=PAL[i]-PAL[j],PAL[i]-PAL[k]
    return ((a*W0[1]-b*V0[1]).exquo(E0v),(V0[0]*b-W0[0]*a).exquo(E0v))
def gen_ext(pts,PAL):
    cnt=Counter()
    known=[D2*g for g in PAL]
    F={}
    identities=set()
    for i,j,k in product(range(8),repeat=3):
        Y=cand(i,j,k,PAL)
        if any(Y==scl(d,a) for a in pts):
            cnt['identity reference']+=1
            continue
        f=clean(nc(sub(Y,scl(D2,S[0])))-D2*PAL[i])
        if f and f.degree()<=0:continue
        h=2*dot(sub(S[3],S[0]),Y)-PAL[i]
        for l in range(8):
            f4=clean(h+PAL[l])
            g=f.gcd(f4)
            if g:
                if g.degree()>0:
                    cnt['nonconstant']+=1
                    F.setdefault(g.monic(),[]).append((i,j,k,l))
                continue
            cnt['identity fourth hit']+=1
            bad=next((g for a in pts if (g:=nc(sub(Y,scl(d,a)))) not in known),None)
            if bad is None:
                identities.add(Y)
            else:
                for r,l0 in enumerate(known):
                    g=clean(bad-l0)
                    if g.degree()>0:F.setdefault(g.monic(),[]).append((i,j,k,l))
    return cnt,F,identities
def cap(ref,L0):
    a,b,c0=ref[:3]
    v,w=sub(b,a),sub(c0,a)
    E=cross(v,w)
    assert not E.zero()
    boxes=[]
    for i,j,k in product(L0,repeat=3):
        u=HALF*(i-j);z=HALF*(i-k)
        X=(u*w[1]-z*v[1])/E,(v[0]*z-w[0]*u)/E
        if sqnorm(X).lo>=Q:continue
        ds=[dists(X,a0) for a0 in ref]
        if any(x.lo>D0.hi or not any(x.ov(y) for y in L0) for x in ds):continue
        b0=X;i0=0
        while i0<len(boxes):
            p=boxes[i0]
            if in_box(b0,p):
                b0=b0[0].join(p[0]),b0[1].join(p[1]);boxes.pop(i0);i0=0
            else:i0+=1
        boxes.append(b0)
    assert all(sum((v.hi-v.lo)**2 for v in u)<Q*min(v.lo for v in L0) for u in boxes)
    return len(boxes)


def run():
    cnt=Counter()
    for j,(sig,pts,PAL) in enumerate(supports()):
        F=support_roots(PAL)
        if len(PAL)==8:
            rows,trigroots,I0=gen_ext(pts,PAL)
            assert len(I0)==2
            for g,rr in trigroots.items():F.update(isolate(g))
            print('generic',j,'trajectories',len(I0),'gcds',len(trigroots),sorted(rows.items()),flush=True)
        print('signature',j,sig,'core labels',len(PAL),'phase rows',len(F),flush=True)
        cc=Counter()
        for f,lo,hi in sorted(F,key=lambda x:(x[1],str(x[0]))):
            ans=physical(sig,pts,(f,lo,hi))
            if isinstance(ans,str):cc[ans]+=1
            else:
                ref,pal=ans
                assert len(pal)==8
                n=cap(ref,pal)
                assert n<=2
                cc[('cap',n)]+=1
        print('outcomes',j,sorted(cc.items(),key=str),flush=True)
        cnt.update(cc)
    assert cnt==Counter({'exact radius boundary':22,'palette':100,('cap',0):13,('cap',2):42})
    print('total',sorted(cnt.items(),key=str),flush=True)
if __name__=='__main__':run()
