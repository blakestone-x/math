#!/usr/bin/env python3
"""Exact double-ν geometry and one-defect reserve diagnostics for 2717."""
from fractions import Fraction as F
from itertools import combinations, product
from math import isqrt
from random import Random

# Minimal closed rational intervals; square roots use exact integer floors.
class B:
    def __init__(self,a,b=None):
        self.a,self.b=F(a),F(a if b is None else b)
        assert self.a<=self.b
    @staticmethod
    def of(x):
        return x if isinstance(x,B) else B(x)
    def __add__(self,y):
        y=B.of(y);return B(self.a+y.a,self.b+y.b)
    __radd__=__add__
    def __neg__(self):
        return B(-self.b,-self.a)
    def __sub__(self,y):
        return self+-B.of(y)
    def __rsub__(self,y):
        return B.of(y)+-self
    def __mul__(self,y):
        y=B.of(y)
        v=[x*w for x in (self.a,self.b) for w in (y.a,y.b)]
        return B(min(v),max(v))
    __rmul__=__mul__
    def __truediv__(self,y):
        y=B.of(y);assert y.a>0
        return self*B(1/y.b,1/y.a)
    def __rtruediv__(self,y):
        return B.of(y)/self
    def rt(self):
        assert self.a>=0
        s=10**14
        def lo(x):
            return isqrt((x.numerator*s*s)//x.denominator)
        return B(F(lo(self.a),s),F(lo(self.b)+1,s))
    def within(self,a,b):
        return F(a)<self.a<=self.b<F(b)


def sq(x):
    if x.a >= 0:
        return B(x.a*x.a,x.b*x.b)
    if x.b <= 0:
        return B(x.b*x.b,x.a*x.a)
    return B(0,max(x.a*x.a,x.b*x.b))
def uv(x,y): return B.of(x),B.of(y)
def plus(x,y): return tuple(a+b for a,b in zip(x,y))
def minus(x,y): return plus(x,mul(-1,y))
def mul(t,x): return tuple(t*a for a in x)
def J(x): return -x[1],x[0]
def cross(x,y): return x[0]*y[1]-x[1]*y[0]
def n2(x): return sum(sq(a) for a in x)
def dist2(x,y): return n2(minus(x,y))
def turn(a,b,c): return cross(minus(b,a),minus(c,a))

def junc(a,b):
    z=minus(b,a)
    s=n2(z)
    return plus(mul(F(1,2),plus(a,b)),mul((1-s/4).rt()/s.rt(),J(z)))


def dot(x,y): return sum(a*b for a,b in zip(x,y))
def f(x): return (1-sq(B.of(x))/4).rt()
root3=B(3).rt()
assert (1-B(F(8,9)).rt()).b*9 < F(".52")
# Standard inequality 1-sqrt(1-p²) <= p²/(1+sqrt(8/9)).
assert (1/(1+B(F(8,9)).rt())).b < F(".52") < F(81,100)

# Equal-width: regular active hexagon, six radius-1/2 opposite-cap cuts.
D=(B(15).rt()-root3)/2
d=root3*D/2
rays=[uv(1,0),uv(F(1,2),root3/2),uv(F(-1,2),root3/2),
      uv(-1,0),uv(F(-1,2),-root3/2),uv(F(1,2),-root3/2)]
cut=[uv(root3/2,F(1,2)),uv(0,1),uv(-root3/2,F(1,2)),
     uv(-root3/2,F(-1,2)),uv(0,-1),uv(root3/2,F(-1,2))]
P=[mul(D/2,x) for x in rays]+[mul(F(1,2),x) for x in cut]
a2=sq(D);d2=sq(d)
cnt=[0,0,0,0]
for i,j in combinations(range(12),2):
    z=dist2(P[i],P[j])
    if j<6 and abs(i-j)==3:
        assert (z-a2).a<=0<=(z-a2).b
        cnt[0]+=1
    elif ((i>=6 and j-i==3) or
          (i<6<=j and (2*(j-6)+1-2*i)%12 in (5,7))):
        assert z.a<=1<=z.b
        cnt[1]+=1
    elif j<6 and abs(i-j) in (2,4):
        assert (z-d2).a<=0<=(z-d2).b
        cnt[2]+=1
    else:
        assert z.within(0,d2.a)
        cnt[3]+=1
assert cnt==[3,15,6,42]
assert (D+d).b<2 and (1-d2-F(2,3)*(a2-1)).a>0
print("equal-width three-exception control",*cnt)

# Unequal-width: two ν trapezoids attached about the actual bare UV.
x,y=B(F(2,5)),B(F(3,5))
h=f(x)+f(y)-1
V,U=(-x/2,B(0)),(y/2,h)
D=dist2(V,U).rt()
d=dist2(V,(-y/2,h)).rt()
E=mul(1/D,minus(U,V))
def reflected(P):
    v=minus(plus(P,((y-x)/2,B(0))),U)
    return plus(U,minus(mul(2*dot(v,E),E),v))
P=[V,U,(x/2,B(0)),(-y/2,h),uv(0,f(x)-1),uv(0,f(x))]
P += list(map(reflected,[(y/2,B(0)),(-x/2,h),uv(0,f(y)-1),uv(0,f(y))]))
order=(0,4,2,7,9,1,5,3,6,8)
for i,j,k in combinations(order,3):
    assert turn(P[i],P[j],P[k]).a>0
dias={(0,1),(2,3),(6,7)}
units={(0,5),(1,4),(2,5),(3,4),(4,5),(0,9),(1,8),(6,9),(7,8),(8,9)}
third={(0,3),(1,2),(0,7),(1,6)}
cnt=[0,0,0,0]
d2=sq(d);D2=sq(D)
for i,j in combinations(range(10),2):
    z=dist2(P[i],P[j])
    if (i,j) in dias:
        assert (z-D2).a<=0<=(z-D2).b
        cnt[0]+=1
    elif (i,j) in units:
        assert z.a<=1<=z.b
        cnt[1]+=1
    elif (i,j) in third:
        assert (z-d2).a<=0<=(z-d2).b
        cnt[2]+=1
    else:
        assert z.within(0,d2.a)
        cnt[3]+=1
assert cnt==[3,10,4,28]
assert d.within(".939",".940") and (D+d).b<2
assert dist2(P[4],P[9]).within(F(".905")**2,F(".907")**2)
assert dist2(P[5],P[8]).within(F(".856")**2,F(".859")**2)
print("unequal-width two-exception control",*cnt)

# High-sum coverage uses reserve at least R+q; record all defect caps.
rows=[("none",1,0,0),("simultaneous",1,2,0),("pin",1,2,1),
      ("empty",1,1,2),("leg",1,1,2),("arm",1,2,3),
      ("switch-one",1,1,2),("switch-two-nonhinge",2,2,3),
      ("hidden-terminal",1,1,2),("hidden-interior",1,2,3)]
hchecks=0
for _,R0,q0,cost in rows:
    for R,q in product(range(R0,9),range(q0,10)):
        assert cost<=R+q
        hchecks+=1
print("high-sum defect reserve roles",hchecks)

# Low-sum graph ledger. B is the number of bare components both of
# whose incident jumps are genuine full-armed ν. Its slots are unspent.
rng=Random(2717)
ncase=[0,0]
saved=[0,0]
def low(types,occ,nu,damaged):
    k=len(types)
    assert types.count(0)==2 and types.count(2)>=1
    assert all(not n or o for n,o in zip(nu,occ))
    R=types.count(2)
    q=sum(occ)
    T=sum(typ==1 and occ[i-1] for i,typ in enumerate(types))+sum(
          typ==1 and occ[i] for i,typ in enumerate(types))
    bocc=sum(typ==0 and (occ[i-1] or occ[i]) for i,typ in enumerate(types))
    B=sum(typ==0 and nu[i-1] and nu[i] for i,typ in enumerate(types))
    if not all(occ[i-1] and occ[i] for i,typ in enumerate(types) if typ==2):
        return
    reserve=R+bocc+T-sum(nu)+2*B
    if damaged is None:
        assert reserve>=1
        ncase[0]+=1
        saved[0]+=B
    else:
        assert occ[damaged] and not nu[damaged]
        # In the sole unit-reserve exception the failed arm is the only
        # bad direction on a fully occupied all-nonfork word, at bare-bare.
        ecost=(0 if q==k and types[(damaged+1)%k]==types[damaged]==0 else 1)
        assert reserve>=1+ecost
        ncase[1]+=1
        saved[1]+=B

for k in range(3,7):
    for B0 in combinations(range(k),2):
        for others in product((1,2),repeat=k-2):
            if 2 not in others: continue
            a=list(others)
            C=tuple(0 if i in B0 else a.pop(0) for i in range(k))
            for O in product(range(3),repeat=k):
                occ=tuple(u>0 for u in O)
                nu=tuple(u==2 for u in O)
                low(C,occ,nu,None)
                for j in range(k):
                    if O[j]==1: low(C,occ,nu,j)
for k in range(7,16):
    for _ in range(1200):
        B0=rng.sample(range(k),2)
        longest=rng.choice([i for i in range(k) if i not in B0])
        C=tuple(0 if j in B0 else 2 if j==longest else rng.randrange(1,3)
                for j in range(k))
        occult=[rng.randrange(3) for j in range(k)]
        # Enforce the actual F1 incidence restriction, not assumed by random mask.
        for i in range(k):
            if C[i]==2:
                occult[i]=max(1,occult[i])
                occult[i-1]=max(1,occult[i-1])
        occ=tuple(u>0 for u in occult)
        nu=tuple(u==2 for u in occult)
        low(C,occ,nu,None)
        for j in range(k):
            if occult[j]==1: low(C,occ,nu,j)
assert all(ncase) and all(saved)
print("low-sum sole-pin and sole-arm roles",*ncase,"double-ν savings",*saved)
print("all diagnostics passed")
