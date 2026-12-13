"""Independent scaled Cartesian Q[r] test, (X=sqrt(3)x,Y=y), r^2+r=2/3."""
from fractions import Fraction as F
from itertools import combinations,product
from collections import Counter
def C(a,b=0):return F(a),F(b)
def sub(u,v):return u[0]-v[0],u[1]-v[1]
def sc(x,q):return q*x[0],q*x[1]
def sq(u):
    a,b=u
    return (a*a+F(2,3)*b*b,(2*a-b)*b)
def sign(u):
    a,b=u
    # sign of a-b/2 + b*sqrt(33)/6
    X,Y=6*a-3*b,b
    if X*Y>=0:return int(X+Y>0)-int(X+Y<0)
    return (1 if X>0 else -1)*(1 if X*X>33*Y*Y else -1)
def d(i,j):
    x=sq(sub(pts[i][0],pts[j][0]));y=sq(sub(pts[i][1],pts[j][1]))
    return tuple((a+3*b)/3 for a,b in zip(x,y))
A=[(C(F(x,2)),C(F(y,2))) for x,y in [(2,0),(1,1),(-1,1),(-2,0),(-1,-1),(1,-1)]]
Z=[(C(0,F(x,2)),C(0,F(y,2))) for x,y in [(3,1),(0,2),(-3,1),(-3,-1),(0,-2),(3,-1)]]
pts=A+Z+[(C(0),C(0))]
outer=set(range(6))
aux=[7,8,11,12]
ank=sorted(set(range(13))-set(aux))
D2=C(F(4,3))
known=Counter(d(i,j) for i,j in combinations(range(13),2))
assert all(sign(v)==1 and sign(sub(v,D2))<=0 for v in known)
assert len(known)==8
palette=set(known)|{C(F(1,4))}
L=sorted(palette,key=lambda x:sum((1 if sign(sub(x,v))>0 else 0) for v in palette))
assert L[-2:]==[C(1),D2] and len(L)==9
assert all(sign(sub(b,a))>0 and sign(sub(sc(a,4),b))>0 for a,b in zip(L,L[1:]))
assert {i for i in combinations(range(6),2) if d(*i)==D2}=={(0,3),(1,4),(2,5)}
assert d(0,4)==d(1,3)==C(1)
for i,E in ((9,{0,1}),(6,{3,4}),(10,{1,2})):
    assert {j for j in outer if d(i,j)==C(1)}==E
assert all(sign(sub(d(i,j),C(1)))<0 for i,j in combinations(range(6,13),2))
print('original counts:',[known[v] for v in L])
# Both signs of a rational parametrization centered on B. 96 extensions.
for a in range(101,149):
    for j in [-a,a]:
        pts.append((C(F(6,j*j+3)),C(F(2*j,j*j+3))))
        i=len(pts)-1
        assert {v for v in ank if d(v,i) in palette}=={0}
        for v in range(i):
            assert sign(d(i,v))==1 and sign(sub(C(1),d(i,v)))==1
t=0;b=0
for z in aux+list(range(13,len(pts))):
    t+=1
    b+=sum(d(z,v) not in palette for v in ank)
    assert b==8*max(0,t-4)
    assert all(2*h*b>=h*(17-h)*t-2*5508 for h in range(1,9))
print('all sharp site-count orders through n =',t+9,'; b final',b)
# Sweep all pairs of the four all-good sites and every allowed choice of a missing
# rung in the original good fixture. Distances checked in exact ring.
for z,w in combinations(aux,2):
    for q in L[:-2]:
        B=[v for v in L if v!=q]
        gaps=[sub(y,x) for x,y in zip(B,B[1:])]
        assert any(sign(sub(sc(d(z,w),F(64,3)),sq(g)))>=0 for g in gaps)
        assert sum(d(i,z)!=d(i,w) for i in ank)>=5
assert all(g*(g-1)>=2*h*g-h*(h+1) for h,g in product(range(1,9),range(10)))
print('42 common-missing choices; all 80 tangent inequalities')
