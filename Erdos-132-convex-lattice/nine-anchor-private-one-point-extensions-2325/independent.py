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
# Independent exact completeness of the four extension positions for this
# fixture, without invoking a general interval calculation. For a position
# other than the origin, a single unknown distance hits at most two outer
# letters by intersection of circles. At least four outer-letter distances
# are known. Three suffice to determine a rational pair in Q[r]^2.
outer2=[(2,0),(1,1),(-1,1),(-2,0),(-1,-1),(1,-1)]
actual={d(i,j) for i,j in combinations(ank,2)}
assert len(actual)==8 and actual==set(known)
found=set();passed=0
for i,j,k in combinations(range(6),3):
    x0,y0=outer2[i]
    a,b=outer2[j][0]-x0,3*(outer2[j][1]-y0)
    c,e=outer2[k][0]-x0,3*(outer2[k][1]-y0)
    det=a*e-b*c
    assert det!=0
    for l,m,n in product(actual,repeat=3):
        s=sub(l,m);t=sub(l,n)
        x=sc(sub(sc(s,e),sc(t,b)),F(3,det))
        y=sc(sub(sc(t,a),sc(s,c)),F(3,det))
        if (x,y) in [pts[v] for v in ank]:continue
        pts.append((x,y))
        if d(i,-1)==l:
            assert d(j,-1)==m and d(k,-1)==n
            labels=actual|{d(v,-1) for v in ank}
            if len(labels)<=9:
                found.add((x,y));passed+=1
        pts.pop()
assert found=={pts[i] for i in aux}
assert (C(0),C(0)) in found and all(d(z,v) in actual for z in aux for v in ank)
print('noncollinear triples',20,' assignments',20*8**3,' accepted',passed,' positions',len(found))
# Independent signed count and strictness checks of the collision test.
# Values on a 1D scale; spacing = 10, extension squared difference <= t.
from collections import defaultdict
stats=Counter()
for t in (1,2,3,4):
    J=[10,20,30,40]
    for U,V in product((x for x in range(5,46) if x not in J),repeat=2):
        possible=[(j,k) for j,k in product(J+[U],J+[V]) if j!=k and abs(j-k)<=t]
        if 2*len(possible)<5:continue
        assert U!=V
        common=any(all(abs(s-j)<=t and abs(s-k)<=t for j,k in possible) for s in J)
        stats[t,common]+=1
        if 3*t<10:assert common
assert all((t,True) in stats for t in range(2,5))
assert (4,False) in stats
# At equality 3t=g the two nearby clusters need not collapse.
J=[1,4];U=2;V=3
P=[(j,k) for j,k in product(J+[U],J+[V]) if j!=k and abs(j-k)<=1]
assert len(P)==3 and not any(all(abs(j-s)<=1 for j,k in P) for s in J)
print('private-radius collision patterns',sorted(stats.items()))
