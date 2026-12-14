#!/usr/bin/env python3
"""2702 exact original-rank singleton fixture and disjoint-role checks."""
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

def poly(p): return -p*p*p+3*p*p+16*p-4
lo,hi=F(".24005930"),F(".24005931")
assert poly(lo)<0<poly(hi)
p=B(lo,hi)
assert (-3*sq(p)+6*p+16).a>0
D=(1+p).rt()
d=1-p/2
x=(2*p-sq(p)/4).rt()
X,Y=x/2,d/2
P=[(-X,-Y),(X,-Y),(D/2,B(0)),(X,Y),(-X,Y),(-D/2,B(0))]
P += [uv(0,F(-1,2)),uv(0,F(1,2)),junc(P[1],P[2]),junc(P[2],P[3])]
for i,j,k in combinations(range(6),3):
    assert turn(P[i],P[j],P[k]).a>0
assert turn(P[0],P[1],P[6]).b<0 and turn(P[3],P[4],P[7]).b<0
for i,j in ((0,3),(1,4),(2,5)):
    assert (turn(P[i],P[j],P[6])*turn(P[i],P[j],P[7])).b<0
    assert (turn(P[6],P[7],P[i])*turn(P[6],P[7],P[j])).b<0
dias={(0,3),(1,4),(2,5)}
units={tuple(sorted(z)) for z in ((1,5),(2,4),(2,0),(3,5),(6,3),(6,4),
                                   (7,0),(7,1),(6,7),(8,1),(8,2),(9,2),(9,3))}
third={(0,4),(1,3)}
assert (len(dias),len(units),len(third))==(3,13,2)
assert len(dias|units|third)==18
low=0
for i,j in combinations(range(10),2):
    z=dist2(P[i],P[j])
    if (i,j) in dias:
        assert (z-(1+p)).a<=0<=(z-(1+p)).b
    elif (i,j) in units:
        assert z.a<=1<=z.b
    elif (i,j) in third:
        assert (z-sq(d)).a<=0<=(z-sq(d)).b
    else:
        assert z.within(F(".246")**2,sq(d).a)
        low+=1
assert low==27
assert dist2(P[4],P[8]).b<F(".248")**2
assert d.within(".879",".881") and (D+d).b<2
delta=1-sq(d)
assert delta.b<p.a
assert delta.b/F(".246")+F(".248")<F(3,2)<B(3).rt().a
# All designated equalities were established from the analytic identities.
print("exact singleton with both crossed legs at d",10,3,13,2,27)

cap=F(13,42)+F(7,13)*(F(1,4)+F(91,3456))
assert cap==F(144139,314496)<F(1,2)
# The extra term from (7/13)*(p/4)^2 after p/σ<13/6 and σ<1/6.
assert F(7,13)*F(13,24)**2/6==F(91,3456)
print("bare two-source rational margin",F(1,2)-cap)

# Local negative control outside delta <= p, not a three-component forest.
U,V=uv(0,0),uv(F(21,20),0)
b=B(F(2,5))
a=V[0]-(1-sq(b)).rt()
P,Q=(a,b),(a,-b)
X,Y=junc(U,Q),junc(P,U)
third=dist2(X,P)
assert third.within(F(".908")**2,F(".909")**2)
assert (1-third).a>F(41,400)
for t in (X,Y):
    assert cross(Q,t).a>0 and cross(t,P).a>0
for c,e in ((U,P),(U,Q),(P,Q),(V,X),(V,Y),(X,Y)):
    assert dist2(c,e).within(0,third.a)
assert (dist2(Y,Q)-third).a<=0<=(dist2(Y,Q)-third).b
print("local two-source control requires delta greater than p")

# Independent local role enumeration; r is the number of occupied ends.
cases=[0,0,0]
for state in product((0,1,2),repeat=2):  # 0/1 selects endpoint, 2 occupied
    r=state.count(2)
    for use_arm in product(range(2),repeat=4):
        for use_double in product(range(2),repeat=2):
            valid=True
            mixed={0:0,1:0}
            empty=set()
            forbids=set()
            paid=[]
            for g,t in enumerate(state):
                if t==2:
                    if use_double[g]: valid=False
                    for a in range(2):
                        if use_arm[2*g+a]:
                            mixed[a]+=1
                            empty.add(a)
                            paid.append(("cut",g,a))
                else:
                    if any(use_arm[2*g:2*g+2]): valid=False
                    if use_double[g]:
                        mixed[t]+=1
                        empty.add(t)
                        paid.append(("double",g,t))
                        forbids.add(g)
            if not valid or max(mixed.values())>1:
                continue
            for support_expense in product(range(2), repeat=2):
                allow=True
                for g,a in enumerate(state):
                    if not support_expense[g]:
                        continue
                    if a==2 or 1-a in empty:
                        allow=False
                    # With same-endpoint vacant selections the only
                    # eligible partner is the dual nominee's double.
                    if r==0 and state[0]==state[1] and g in forbids:
                        allow=False
                if not allow:
                    continue
                assert len(paid)==len(set(paid))
                assert len(paid)+sum(support_expense)<=2
                cases[r]+=1
assert all(cases)
print("disjoint bare role checks",*cases)

ncase=nu_checks=both_occ=wrap=0
def cycle(types,cuts,nu_flags):
    global ncase,nu_checks,both_occ,wrap
    k=len(types)
    q=sum(cuts)
    v=k-q
    a=types.count(1)
    beta2=sum(types[i]==0 and not cuts[i-1] and not cuts[i] for i in range(k))
    T=sum((types[i]==1)+(types[(i+1)%k]==1) for i in range(k) if cuts[i])
    assert sum(cuts[i-1]+cuts[i] for i in range(k) if types[i]!=1)==2*q-T
    heads=set()
    paid=set()
    for i in range(k):
        if nu_flags[i]:
            assert cuts[i]
            u=(i+1)%k
            assert u not in heads
            heads.add(u)
            if types[u]==1:
                paid.add(("triple incidence",u,i))
            else:
                assert types[u]>=2 or (types[u]==0 and (cuts[u-1] or cuts[u]))
                paid.add(("component",u))
            wrap+=i==k-1
    nu=sum(nu_flags)
    assert len(paid)==len(heads)==nu<=k-a-beta2+T
    t=sum(typ+2 for typ in types)
    e=k+1
    L=sum(typ>=2 for typ in types)
    c=2*q
    n=t+e+c+v
    bound=(c-q+nu)+(t+e-(2*k-a)-L)+(2*v+beta2+2*q-T)
    assert bound==n-(k-a-beta2)-L+nu-T<=n-L
    ncase+=1
    nu_checks+=nu
    both_occ+=sum(types[i]==0 and cuts[i-1] and cuts[i] for i in range(k))

for k in range(3,5):
    for C in product(range(3),repeat=k):
        for Q in product(range(3),repeat=k): # vacant / occupied regular / singleton overrun
            cycle(C,tuple(q>0 for q in Q),tuple(q==2 for q in Q))
rng=Random(2702)
for k in range(5,16):
    for _ in range(750):
        C=tuple(rng.randrange(3) for _ in range(k))
        Q=tuple(rng.randrange(3) for _ in range(k))
        cycle(C,tuple(q>0 for q in Q),tuple(q==2 for q in Q))
assert wrap and both_occ and nu_checks
print("cycle accounting checks",ncase,"distinct exceptional heads",nu_checks,
      "wrap heads",wrap,"double-occupied bare incidences",both_occ)

strips=0
for s1 in range(11):
    for s2 in range(11):
        c=2+s1+2*s2
        for overrun in (0,1):
            if overrun and s1+s2:
                continue
            if s1:
                cards=2+s1-1+2*s2
            elif s2:
                cards=2*s2
            else:
                cards=1+overrun
            assert cards<=c-1+overrun
            strips+=1
print("strip arithmetic checks",strips)
print("all diagnostics passed")
