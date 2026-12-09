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

def check_collisions():
    u=sp.Symbol('t')
    expect={
      u**2-4*u+1:[(0,4),(0,5),(1,3),(2,5),(4,5)],
      3*u**6-27*u**4+33*u**2-1:[(1,6),(2,4),(3,5)],
      25*u**4-22*u**2+1:[(2,5)],
      9*u**4-54*u**2+1:[(5,6)],
    }
    seen={}
    for i,j in combinations(range(7),2):
        f=clean(L[i]-L[j])
        for p,rr in roots(qnorm(f)):
            g=p.as_expr()
            assert p.count_roots(0,PHASE_CAP)==1
            seen.setdefault(g,[]).append((i,j))
    assert seen==expect
    assert L[5]-L[6] == (1+t*t)**3*(3*t*t+4*R(K.from_sympy(sp.sqrt(3)))*t-1)
    assert L[2]-L[5] == (1+t*t)**2*(5*t*t+2*R(K.from_sympy(sp.sqrt(3)))*t-1)*(t*t-2*R(K.from_sympy(sp.sqrt(3)))*t-1)
    print('collision factors',len(seen),'one positive root each in (0,27/100)',flush=True)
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
def extend(t):
    A=core(t)
    K=groups([dists(a,b) for a,b in combinations(A,2)])
    assert len(K)==6 and all(x.lo>0 and x.lo<=Q for x in K)
    codes=core_classes(A,K)
    G=list(K)
    good=0
    def boxes():
        center=tuple(x/const(3) for x in add(A[0],add(A[3],A[6])))
        yield center
        for i,j in combinations(SIX,2):
            for a,b in product(range(6),repeat=2):
                for s,w in circum(A[i],A[j],K[a],K[b]):
                    # Canonical convex order is index 4j mod 9.
                    if any(codes[i,k]==a and codes[j,k]==b and
                           s==(-1 if (4*(k-i))%9 < (4*(j-i))%9 else 1)
                           for k in range(9) if k not in (i,j)):
                        continue
                    yield w
    for B in boxes():
        ds=[dists(B,a) for a in A]
        if any(d.lo>Q for d in ds) or len(groups(K+tuple(ds)))>8:continue
        assert all(d.lo>0 for d in ds)
        good+=1;G.extend(ds)
    bands=groups(G)
    cap=max(assigned(A,K+z) for z in combinations_with_replacement(bands,2))
    return good,len(bands),cap

if __name__=='__main__':
    check_collisions()
    for case,t in (('A',(ROOT3*ROOT5-TWO*ROOT3)/const(3)),('B',(TWO*ROOT2-ROOT3)/const(5))):
        print(case,extend(t),flush=True)
