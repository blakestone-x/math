"""Exact diagnostics for the detached-inner proof; standard-library Python 3.

These small and local checks do not enumerate arbitrary real configurations.
Cyclotomic arithmetic below is used only for equalities.  Decisions about
separation/order in the proof are analytic.
"""
from fractions import Fraction as F
from itertools import combinations, product
from collections import Counter

# Endpoint margins and rational tests for the mixed span.
assert F(4,3)**2 * F(36,35) < F(9,4)
assert F(11,3)-2>0 and (F(11,3)-2)**2 < 3
assert F(11,3)<4-F(1,9)
assert 4*F(3,4)*2*(1-F(3,36))>3
assert F(3,4)*3>2
assert 2*F(3,4)*F(98,100)>F(7,5)
assert F(3,4)*2*F(98,100)*(4*F(98,100)**2-1)>3
assert F(1,4)<1-F(5,7)**2
assert F(11,12)>F(3,4)
assert F(1,12)<F(1,8) and F(3,4)**2>F(1,2)
assert 2*F(314,100)/18-F(1,3)*F(22,126)**3>F(1,3)
nr=0
for i,j in product(range(72),range(49)):
    u=3+F(i,13)
    d=F(j,24)
    v=u+d
    low=max(1,d*d)+4*u/v-u/v**3
    assert low>4-1/u**2
    nr+=1
print("span margin:",nr,"rational radius pairs")

# Signed-slot pool counts, with no assumption that e(1), e(y) are independent.
survived=[]
for b in range(1,7):
    assert b*(b+1)//2 < 3*b+6
    # u1,uy are the active counts minus active population.
    for a,e in product(range(b+1),repeat=2):
        for u1,uy in product(range(-4,5),repeat=2):
            if u1+a<2 or uy+e<b+2:
                continue
            for excess in range(2*uy,9):
                if 2*(u1+uy)<=-excess:
                    survived.append((b,a,e,u1,uy,excess))
assert survived==[(6,6,6,-4,2,4)]
print("saturation:",survived[0],"(b,e1,ey,E1-s,Ey-s,excess)")

# Unit-circle contamination.  A 36-grid probes shared/disjoint unit chords,
# including the antipodal equality. Count only angular gaps strictly below 160.
shortpatterns=two=forced=0
for n in range(3,7):
    for tail in combinations(range(6,31),n-1):
        verts=(0,)+tail
        gaps=[min(y-x,36-y+x) for x,y in combinations(verts,2)]
        if min(gaps)<6 or gaps.count(6)<2:
            continue
        shortpatterns+=1
        others={d for d in gaps if 6<d<16}
        if len(others)>=2:
            two+=1
        else:
            assert others=={12}
            forced+=1
print("detached ring:",shortpatterns,"anchored patterns;",two,"multiple other labels;",forced,"force sqrt(3)")

# Cyclic gap-count test. At most y-gap number unit gaps without neighbors.
feas=Counter()
for count in range(4,17):
    for places in combinations(range(count),4):
        if all(i in places or (i+1)%count in places for i in range(count)):
            feas[count]+=1
assert max(feas)==8
print("cyclic words with four y gaps, no adjacent unit gaps:",sorted(feas.items()))

# Exact resonance in Q[zeta_60].  Unit of LENGTH is 2 sin(6deg).
# Work with polynomials modulo Phi_60.  No numerical tolerance.
def norm(vals):
    a=list(vals)+[0]*max(16-len(vals),0)
    for k in range(len(a)-1,15,-1):
        c=a[k]
        for j in (0,2,14):
            a[k-16+j]-=c
        for j in (6,8,10):
            a[k-16+j]+=c
    return tuple(a[:16])
def add(x,y):
    return tuple(a+b for a,b in zip(x,y))
def sub(x,y):
    return tuple(a-b for a,b in zip(x,y))
def mul(x,y):
    c=[0]*31
    for i,a in enumerate(x):
        if a:
            for j,b in enumerate(y):
                c[i+j]+=a*b
    return norm(c)
def zz(i):
    return norm([0]*(i%60)+[1])
def c2(i):
    return add(zz(i),zz(-i))
def dst(P,Q):
    p,i=P
    q,j=Q
    return sub(add(mul(p,p),mul(q,q)),mul(mul(p,q),c2(i-j)))
one=zz(0)
zero=norm([])
outer=one
inner=c2(11) # 2 cos(66 deg)
m=c2(14)
z=c2(13)
y=mul(inner,z)
m2,y2,z2=[mul(a,a) for a in (m,y,z)]
assert len({m2,y2,z2,zero})==4
assert dst((outer,0),(outer,2))==dst((outer,0),(inner,1))==m2
assert dst((outer,0),(inner,3))==dst((inner,0),(inner,4))==y2
assert dst((outer,0),(outer,4))==z2
active=[(outer,i) for i in range(0,60,2)]+[(inner,j) for j in range(1,60,4)]
def census(S):
    count=Counter(dst(x,y) for x,y in combinations(S,2))
    assert not count[zero]
    return tuple(count[t] for t in (m2,y2,z2))
assert census(active)==(60,45,30)
# Radius bounds here are in outer-radius units: s(k)=2 sin(k*6 deg).
# 3.14 < pi < 22/7; alternating series at the two endpoints.
def lower(k):
    x=F(314,100)*k/30
    return 2*(x-x**3/6)
def upper(k):
    x=F(22,7)*k/30
    return 2*(x-x**3/6+x**5/120)
mi,ma=lower(1),upper(1)
zi,za=lower(2),upper(2)
qi,qa=lower(4),upper(4)
assert qi*zi>ma and qi*(1-za)>2*ma   # t=y is a full separated example
assert qa-zi<2*mi                   # t=z is a local fixture only!
for t,tag in ((y,'y'),(z,'z')):
    S=active+[(t,j) for j in range(0,60,10)]+[(zero,0)]
    a,b,c=census(S)
    assert a>len(S) and b+c<=2*len(S)
    if tag=='y':
        assert b>len(S)>c  # the active y label really can be spoiled
    print("cyclotomic resonance (t=z local only): t="+tag,"n",len(S),"multiplicities m,y,z",a,b,c)

# Exact excess triangles in coordinates (x,y sqrt(11)); square minimum is 12.
# Different signs give both possible assignments of larger pin radius.
def turn(P,t):
    x,y=P
    if t is None:
        return (-x,-y)
    r=F(1-11*t*t,1+11*t*t)
    s=F(2*t,1+11*t*t)
    return (r*x-11*s*y,s*x+r*y)
def d2(P,Q):
    return (P[0]-Q[0])**2+11*(P[1]-Q[1])**2
def rad(P):
    return d2(P,(0,0))
def sign(P,Q):
    a=P[0]*Q[1]-P[1]*Q[0]
    assert a
    return 1 if a>0 else -1
tested=charges=0
for h,tau in product(range(5,24),(-1,1)):
    P,X,Y=(-3,h),(3,h),(2,h+tau)
    assert rad(P)>=108 and rad(X)==rad(P) and rad(Y)>=108
    assert d2(P,X)==d2(P,Y)==36 and d2(X,Y)==12
    V=[turn(U,t) for U in (P,X,Y) for t in (F(0),F(1,3),None,-F(1,3))]
    assert all(d2(A,B)>=F(140,3) or d2(A,B) in (12,36) for A,B in combinations(V,2))
    # The ray sign of a short pair is nonzero. Read the geometry directly.
    slots={(A,j):[(B,d2(A,B)) for B in V if B!=A and d2(A,B) in (12,36) and sign(A,B)==j]
           for A in V for j in (-1,1)}
    paid=set()
    for (A,j),group in slots.items():
        assert len(group)<=2
        if sum(rr==36 for B,rr in group)==2:
            assert rad(A)==rad(P)
            B,=[B for B,rr in group if rad(B)!=rad(A)]
            sk=(B,-j)
            assert sk not in paid and slots[sk]==[(A,36)]
            paid.add(sk)
    assert len(paid)==4
    tested+=1
    charges+=len(paid)
print("signed excess fixtures:",tested,"injective singleton charges:",charges)
print("PASS")

