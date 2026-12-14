#!/usr/bin/env python3
"""Exact high-ratio cut control and component-ledger diagnostics for 2705."""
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
b=1-p/2
x=(2*p-sq(p)/4).rt()
X,Y=x/2,b/2
P=[(-X,-Y),(X,-Y),(D/2,B(0)),(X,Y),(-X,Y),(-D/2,B(0))]
P += [uv(0,F(-1,2)),uv(0,F(1,2)),junc(P[1],P[2]),junc(P[2],P[3])]
t=F(1,1000)
P += [plus(P[2],uv(-(1-t*t)/(1+t*t),2*t/(1+t*t))),
      plus(P[2],uv(-(1-t*t)/(1+t*t),-2*t/(1+t*t)))]
for i,j,k in combinations(range(6),3):
    assert turn(P[i],P[j],P[k]).a>0
assert turn(P[0],P[1],P[6]).b<0 and turn(P[3],P[4],P[7]).b<0
for i,j in ((0,3),(1,4),(2,5)):
    assert (turn(P[i],P[j],P[6])*turn(P[i],P[j],P[7])).b<0
    assert (turn(P[6],P[7],P[i])*turn(P[6],P[7],P[j])).b<0
dias={(0,3),(1,4),(2,5)}
units={tuple(sorted(z)) for z in ((1,5),(2,4),(2,0),(3,5),(6,3),(6,4),
                                (7,0),(7,1),(6,7),(8,1),(8,2),(9,2),(9,3),
                                (10,2),(11,2))}
third={(1,10),(3,11)}
minimum={(10,11)}
assert (len(dias),len(units),len(third),len(minimum))==(3,15,2,1)
assert len(dias|units|third|minimum)==21
d2=dist2(P[1],P[10])
m=F(4)*t/(1+t*t)
assert d2.within(F(".900")**2,F(".901")**2)
low=0
for i,j in combinations(range(12),2):
    z=dist2(P[i],P[j])
    if (i,j) in dias:
        assert (z-(1+p)).a<=0<=(z-(1+p)).b
    elif (i,j) in units:
        assert z.a<=1<=z.b
    elif (i,j) in third:
        assert (z-d2).a<=0<=(z-d2).b
    elif (i,j) in minimum:
        assert P[i][0].a==P[j][0].a and P[i][0].b==P[j][0].b
        dz=sq(P[i][1]-P[j][1])
        assert dz.a==dz.b==m*m and z.a<=m*m<=z.b
    else:
        assert z.within(m*m,d2.a)
        low+=1
assert low==45
delta=1-d2
root3=B(3).rt()
assert delta.b<p.a and (delta/m+m).a>root3.b
w=(sq(D)-F(1,4)).rt()-root3/2
assert m<w.a
print("exact high-ratio all-bare cut control",12,3,15,2,1,45)

# Cone strictness at the equality m=w, independently of group costs.
for D0 in (F(10001,10000),F(101,100),F(11,10),F(23,20)):
    D=B(D0)
    p=sq(D)-1
    w=(sq(D)-F(1,4)).rt()-root3/2
    assert 0<w.a<w.b<p.rt().a
    cosine=(p+sq(w))/(2*D*w)
    assert cosine.a>root3.b/2
print("strict cone checked at four m=w controls")

# Finite independent check of the role ledger. Type 0 = bare, 1 = P3,
# 2 = longer. g_i specifies occupied eligible group slots, never sites.
states=tuple((typ,g) for typ in range(3) for g in range(2 if typ==1 else 3))
ncase=extra=wrap=0
def group(case,occupied,extra_c=0,extra_g=0):
    global ncase,extra,wrap
    k=len(case)
    q=sum(occupied)
    t=sum(2+typ for typ,g in case)
    a=sum(typ==1 for typ,g in case)
    g=extra_g+sum(u for typ,u in case)
    assert t>=2*k+a
    M=0
    pay=set()
    for i,(typ,gi) in enumerate(case):
        r=occupied[i-1]+occupied[i]
        if typ==0:
            spend=4 if gi else 2+r
            if not gi and r==2:
                pay.update(((i,(i-1)%k),(i,i)))
                wrap+=i==0
        elif typ==1:
            assert gi in (0,1)
            spend=3+2*gi
        else:
            spend=2+gi
        M+=spend
        assert spend <= (2+typ)+1+gi+int(typ==0 and not gi and r==2)
    assert len(pay)%2==0
    assert all(occupied[j] and j in ((i-1)%k,i) for i,j in pay)
    assert len(pay)<=2*q
    assert M<=t+k+g+len(pay)//2<=t+k+g+q
    c=2*q+extra_c
    e=g+3
    j=k-q
    n=t+c+e+j
    assert M+e-g+extra_c<=n
    assert 2*k+a+e-g+extra_c<=n
    ncase+=1
    extra+=len(pay)//2

for k in (3,4):
    for ca in product(states,repeat=k):
        for oc in product(range(2),repeat=k):
            group(ca,oc)
rng=Random(2705)
for k in range(5,16):
    for _ in range(1500):
        ca=tuple(rng.choice(states) for i in range(k))
        oc=tuple(rng.randrange(2) for i in range(k))
        group(ca,oc,rng.randrange(16) if any(oc) else 0,rng.randrange(5))
assert extra and wrap
print("finite component role checks",ncase,"bare overruns",extra,"wrap overruns",wrap)
print("all diagnostics passed")
