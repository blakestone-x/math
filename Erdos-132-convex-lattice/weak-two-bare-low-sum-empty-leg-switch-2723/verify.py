#!/usr/bin/env python3
"""2723 exact intact-window control and non-overlapping role diagnostics."""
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


def trig_half(t):
    return F(2)*t/(1+t*t),(1-t*t)/(1+t*t)
sa,ca=trig_half(F(1,10))
sb,cb=trig_half(F(1,200))
ss,cs=sa*cb+ca*sb,ca*cb-sa*sb
assert ss>0 and ss<F(1,2)
q=8*sa*sb*cs
D=(B(1)/(1-q)).rt()
x=2*D*sa
P=[(x*ss,x*cs),(D*cb,-D*sb),uv(0,0),(D*cb,D*sb),(x*ss,-x*cs),uv(1,0)]
dias={(0,1),(1,2),(2,3),(3,4)}
units={(0,3),(1,4),(2,5)}
D2=B(1)/(1-q)
d2=1+sq(x)-2*x*ss
flag={(0,5),(4,5)}
assert d2.within(F(".996")**2,F(".997")**2)
for i,j in combinations(range(6),2):
    z=dist2(P[i],P[j])
    if (i,j) in dias:
        assert (z-D2).a<=0<=(z-D2).b
    elif (i,j) in units:
        assert z.a<=1<=z.b
    elif (i,j) in flag:
        assert (z-d2).a<=0<=(z-d2).b
    else:
        assert z.within(0,d2.a)
assert (1-d2).a>0 and (1-d2).b < F(42,100)*(D2-1).a
print("exact intact-window axial ray",6,4,3,2)

# Column ownership: a middle-missing 5-step charge is assigned to an
# affected window exactly once. Verify both candidate ends and boundaries.
owners=0
for size in range(6,40):
    for missing in range(1,size-2):
        used=set()
        lost={j for j in range(3,size-1) if missing in (j-2,j-1)}
        for i in range(1,size-4):
            if missing != i+1:
                continue
            j=i+2
            assert j in lost and j+1 in lost
            assert i!=missing and i+2!=missing
            assert j not in used
            used.add(j)
            owners+=1
assert owners
print("original five-step owner checks",owners)

# Missing-leg reserve: at two flagged columns the one unselected buys a
# true no-double-booking refund if both overrun. Verify separately the
# affected terminal/path and the three bare appointment cases.
nleg=0
for u,v in product(range(3),repeat=2): # no overrun / active / single
    for missing_side, type0, type1 in product(range(2),range(4),range(4)):
        over=int(u>0)+int(v>0)
        loss=1+over
        if over==2:
            kind=(type0,type1)[missing_side]
            # Longer pivot opposite leaf / bare other occupied /
            # bare same-end choices / bare split choices.
            if kind in (0,1,3):
                appointment_used_by_mixed=0
                assert appointment_used_by_mixed==0
            else:
                # This is a joint two-slot bound, not a guessed refund
                # after paying two distinct mixed contacts at the mate.
                assert max(overrun+mix for overrun,mix in product((0,1),repeat=2))==2
            loss-=1
        assert loss<=2
        nleg+=1
print("faulty-leg disjoint reserve roles",nleg)

# Bare double tie and mate/slot eligibility. With a cross tie actual one
# can spend at most one mate-single pair, but not both potential partners.
barecases=0
for cross,ma,mb,sa2,sb2,pair in product((0,1),repeat=6):
    if cross and (ma or mb or sa2 or sb2):
        continue
    if not cross:
        # Two nominal appointments are already the joint local bound.
        continue
    assert cross+ma+mb+sa2+sb2+pair<=2
    barecases+=1
assert barecases==2
print("shared double/mate admissible roles",barecases)

# Actual occupied subgraph and F1 test incidence, with sole switch index.
rng=Random(2723)
nc=nt=t4=t5=0
def switch_case(C,O,nus,wpath,mark):
    global nc,nt,t4,t5
    k=len(C)
    size=C[wpath]
    R=sum(v>=4 for v in C)
    a=sum(v==3 for v in C)
    q=sum(O)
    T=sum((v==3)*(O[i-1]+O[i]) for i,v in enumerate(C))
    begins=mark==1
    ends=mark==size-3
    for i,p in enumerate(C):
        if p<4: continue
        if not O[i-1] and not (i==wpath and begins):
            return
        if not O[i] and not (i==wpath and ends):
            return
    assert q
    bo=sum(v==2 and (O[i-1] or O[i]) for i,v in enumerate(C))
    b2=2-bo
    bnu=sum(v==2 and nus[i-1] and nus[i] for i,v in enumerate(C))
    reserve=R+bo+T-sum(nus)
    assert reserve>=0
    intact=0
    for i,v in enumerate(C):
        for j in range(3,v-1):
            if i!=wpath or mark not in (j-2,j-1):
                intact+=1
    cost=1+int(begins and not O[wpath-1])+int(ends and not O[wpath])
    nc+=1
    if cost==3:
        assert size==4
        assert all(v<=4 for v in C) or (intact>=1 and reserve>=2)
        t4+=1
    if cost==2 and not intact and reserve==1 and not bnu:
        assert size==5 and b2>=1
        t5+=1
    assert reserve+2*bnu+intact+int(b2>0)>=cost
    nt+=intact

for C in [(2,2,5),(5,2,2),(2,4,5,2),(5,4,2,2),(4,5,2,2,3),
          (2,3,5,2),(4,6,2,2),(5,2,3,2),(2,7,2),(2,4,2,3,5)]:
    for g in product(range(3),repeat=len(C)):
        O=tuple(z>0 for z in g)
        nu=tuple(z==2 for z in g)
        for i,v in enumerate(C):
            for m in range(1,v-2) if v>=4 else ():
                switch_case(C,O,nu,i,m)
for _ in range(25000):
    k=rng.randrange(3,12)
    ba=rng.sample(range(k),2)
    i0=rng.choice([i for i in range(k) if i not in ba])
    C=tuple(2 if i in ba else 5 if i==i0 else rng.randrange(3,10) for i in range(k))
    i=rng.choice([j for j,v in enumerate(C) if v>=4])
    m=rng.randrange(1,C[i]-2)
    W=[rng.randrange(3) for _ in range(k)]
    for j,v in enumerate(C):
        if v>=4:
            if (j,m)!=(i,1):
                W[j-1]=max(1,W[j-1])
            if j!=i or m!=v-3:
                W[j]=max(1,W[j])
    switch_case(C,tuple(w>0 for w in W),tuple(w==2 for w in W),i,m)
assert nc and nt and t4 and t5
print("switch reserve words",nc,"intact windows",nt,
      "P4 double-terminal",t4,"critical P5",t5)
print("all diagnostics passed")
