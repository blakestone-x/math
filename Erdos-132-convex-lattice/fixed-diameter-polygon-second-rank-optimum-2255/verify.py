"""Optional exact fixtures. Run python3 verify.py with SymPy.
No floating-point predicates; strict signs use outward rational enclosures.
"""
from sympy import Rational as F,sqrt,simplify
from math import isqrt
from itertools import combinations
from functools import lru_cache
from fractions import Fraction as Q
@lru_cache(None)
def enclosure(e):
    if e.is_Rational:
        u=Q(int(e.p),int(e.q));return u,u
    if e.is_Add:
        l,h=zip(*(enclosure(t) for t in e.args))
        return sum(l),sum(h)
    if e.is_Mul:
        l=h=Q(1)
        for t in e.args:
            a,b=enclosure(t)
            l,h=min(l*a,l*b,h*a,h*b),max(l*a,l*b,h*a,h*b)
        return l,h
    if e.is_Pow:
        l,h=enclosure(e.base)
        if e.exp==F(1,2):
            assert l>=0
            B=10**30
            floor=lambda t:isqrt((t.numerator*B*B)//t.denominator)
            return Q(floor(l),B),Q(floor(h)+1,B)
        if e.exp==-1:
            assert l*h>0
            return 1/h,1/l
        if e.exp==2:return min(l*l,l*h,h*h),max(l*l,l*h,h*h)
    raise ValueError(e)
def sign(e):
    l,h=enclosure(e+F(0))
    if l>0:return 1
    if h<0:return -1
    assert simplify(e)==0,e
    return 0
def d2(P,Q):
    return (P[0]-Q[0])**2+(P[1]-Q[1])**2
def circle(P,Q):
    a,b=P;c,d=Q
    r=sqrt(1/d2(P,Q)-F(1,4))
    return [((a+c)/2-s*(d-b)*r,(b+d)/2+s*(c-a)*r) for s in [1,-1]]
def check(name,A,D2):
    edges=[]; deg=[0]*len(A); J=[];e=0
    for i,j in combinations(range(len(A)),2):
        P,Q=A[i],A[j]
        v=d2(P,Q)
        assert sign(v)>0 and sign(v-D2)<=0
        if sign(v-D2)==0:
            edges.append((i,j));deg[i]+=1;deg[j]+=1
        else:
            assert sign(v-1)<=0
            e+=sign(v-1)==0
        for C in circle(P,Q):
            if all(sign(d2(C,X)-1)<0 for k,X in enumerate(A) if k not in (i,j)):J.append(C)
    assert min(deg)>0 and J
    pairs=[(i,j,sign(d2(X,Y)-1)) for (i,X),(j,Y) in combinations(enumerate(J),2) if sign(d2(X,Y)-1)>=0]
    assert len(set(x for i,j,_ in pairs for x in (i,j)))==2*len(pairs)
    T=len(J);c=sum(k==0 for i,j,k in pairs);v=len(pairs)-c
    print(name,'vertices, degrees, active units, T,c,v:',len(A),deg,e,T,c,v)
    return T,c,v
def pt(x,y):return F(x),F(y)
def box(x,y):return [(-x,y),(x,y),(x,-y),(-x,-y)]
for D,Tc in [(F(6,5),(2,0,1)),(sqrt(3),(2,1,0)),(F(9,5),(2,0,0))]:
    assert check('segment',[(F(0),F(0)),(D,F(0))],D**2)==Tc
# The two disks for (-1,0),(1,0) have exactly one common point.
assert circle(pt(-1,0),pt(1,0))==[pt(0,0)]*2
D=F(17,10)
assert D**2<3
assert check('small triangle body',[pt(0,0),(D,F(0)),(D/2,D*sqrt(3)/2)],D**2)==(3,0,0)
x,y=F(49,100),F(24,100)
A=box(x,y)
for t in [F(1,200),F(1,100)]:
    u,v=(1-t*t)/(1+t*t),2*t/(1+t*t)
    L=x-2*x*u+2*y*v;B=-y+2*x*v+2*y*u
    A.extend([(L,B),(-L,B)])
assert check('two genuine stars',A,4*(x*x+y*y))==(6,0,1)
x,y=F(5,13),F(11,26)
A=box(x,y)
assert check('mixed rectangle',A,4*(x*x+y*y))==(4,1,1)
u=sqrt(1-y*y)-x
P=(u,F(0)); E=circle(P,(x,y))[0]
assert sign(E[0]+x)<0
Z=[pt(0,F(1,2)),pt(0,F(-1,2)),P,E,(E[0],-E[1])]
for j in range(23,31):
    t=F(j,100)
    Z.append((-x+(1-t*t)/(1+t*t),-y+2*t/(1+t*t)))
mu=0
for f,C in enumerate(Z,1):
    for X in A+Z[:f-1]:
        assert sign(d2(X,C))>0 and sign(d2(X,C)-1)<=0
        mu+=sign(d2(X,C)-1)==0
    assert mu==f+min(6,f+min(f//2,1))
print("mixed rectangle: joint equality at f=1 through",len(Z))
count=0
# Compare formula with a dynamic program over independent opportunities.
for T in range(2,31):
    for c in range(T//2+1):
        for v in range(T//2-c+1):
            cap=T+c+v+5
            dp=[0]*(cap+1)
            for item in [[0,1]]*(T-2*c-2*v)+[[0,1,3]]*c+[[0,1,2,3]]*v:
                dp=[max(dp[f-i]+x for i,x in enumerate(item) if i<=f) for f in range(cap+1)]
            for f,g in enumerate(dp):
                assert g==min(T+c+v,f+min(f//2,c))
                count+=1
print('finite optimization counts',count)
