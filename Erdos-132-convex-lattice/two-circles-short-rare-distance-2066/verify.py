"""Exact diagnostics for the two-circle short theorem. Standard library only.
No numerical tolerances, no exhaustive claim over the plane.
"""
from fractions import Fraction as F
from collections import Counter
from itertools import combinations

# Rational sweep: q=sqrt(3) tan(gamma), q_15=2sqrt(3)-3.
# gamma=15 equality is tested algebraically below; the proof handles continua.
outer=inner=0
for k in range(1,1000):
    q=F(k,1000)
    c2=3/(3+q*q)
    if (3+q)**2<12:
        t2=c2*(1-q)**2
        y2=1+2*c2*(1-q)
        assert t2*(4*c2-1)**2>y2
        assert 4*c2>y2
        outer+=1
    else:
        d2=c2*(1+q)**2
        Y2=1+2*c2*(1+q)
        assert 2<d2<3
        assert d2*c2*c2>1
        assert d2<4*c2<Y2<4<d2*4*c2
        assert 4*c2-1>2
        inner+=1
for k in range(1,500):
    U=F(86+k,100)
    if U**2<=F(3,4):
        continue
    # The unit-square branch.
    u2=U**2+F(1,4)
    v2=(U+1)**2+F(1,4)
    assert (2*U+1)**2>2*v2
    if u2<4:
        assert v2>2*u2
print("strict radial margins:",outer,"outer and",inner,"inner equality branch samples")

# Q[zeta_120], Phi_120(X)=X^32+X^28-X^20-X^16-X^12+X^4+1.
# Equality only. Angles are integers in units of 3 degrees.
def red(p):
    a=list(p)+[0]*max(32-len(p),0)
    for k in range(len(a)-1,31,-1):
        r=a[k]
        for j in (0,4,28):
            a[k-32+j]-=r
        for j in (12,16,20):
            a[k-32+j]+=r
    return tuple(a[:32])
def plus(x,y):
    return tuple(a+b for a,b in zip(x,y))
def minus(x,y):
    return tuple(a-b for a,b in zip(x,y))
def mul(x,y):
    z=[0]*63
    for i,a in enumerate(x):
        if a:
            for j,b in enumerate(y):
                z[i+j]+=a*b
    return red(z)
def power(j):
    return red([0]*(j%120)+[1])
def c(j):
    return plus(power(j),power(-j))
def sq(z):
    return mul(z,z)
def dist(P,Q):
    r,i=P
    s,j=Q
    return minus(plus(sq(r),sq(s)),mul(mul(r,s),c(i-j)))
def slots(vertices):
    hits={}
    for i,x in enumerate(vertices):
        for j,y in enumerate(vertices):
            if i!=j:
                hits[i,j]=dist(x,y)
    return hits
I=power(0)
s2,s3=c(15),c(10)
assert sq(s2)==plus(I,I)
assert sq(s3)==plus(sq(s2),I)

# The exceptional 12+6 profile, including the third relevant label.
u=c(5)
v=mul(s2,u)
assert v==plus(I,s3)
assert mul(u,c(25))==I
P=[(u,j) for j in range(0,120,10)]+[(v,j) for j in range(5,120,20)]
T=slots(P)
h2=sq(u)
l2=plus(red([5]),plus(s3,s3))
assert dist((u,0),(u,30))==sq(v)==dist((v,0),(v,20))
assert dist((u,0),(v,25))==l2
assert len({I,h2,l2,sq(v)})==4
counts=Counter(T[i,j] for i,j in combinations(range(18),2))
assert (counts[I],counts[h2],counts[l2])==(24,24,12)
print("dodecagon+apices: 153 unordered pairs; multiplicities 1,h,75-degree mixed:",counts[I],counts[h2],counts[l2])

# A true gamma=18-degree triple on B.  Three copies at 120-degree offsets.
# Each B pin sees A at gamma and sigma=42 deg, B at 60 deg on a common
# sign when all four vertices of that gadget survive.  y=phi.
u=c(12)
v=mul(c(14),u)
assert sq(u)==plus(I,u)
assert mul(u,c(24))==I
assert mul(v,c(26))==I
assert sq(u)!=sq(c(14))
P=[(rad,offset+j) for offset in (0,40,80)
   for rad,j in ((u,0),(v,6),(v,14),(u,20))]
T=slots(P)
Y=sq(u)
assert T[0,1]==T[1,2]==T[2,3]==I
assert T[0,3]==T[0,2]==T[1,3]==Y
# Preset partner lists are read afresh from distances, not the pattern.
def sign(i,j):
    h=(P[j][1]-P[i][1])%120
    assert h not in (0,60)
    return 1 if h<60 else -1
raw={(i,s):[] for i in range(12) for s in (-1,1)}
for (i,j),d in T.items():
    if d in (I,Y):
        raw[i,sign(i,j)].append((j,d))
charged=cases=0
for mask in range(1<<12):
    V={i for i in range(12) if mask>>i&1}
    active={k:[z for z in U if z[0] in V] for k,U in raw.items() if k[0] in V}
    transferred=set()
    for (i,t),neighbors in active.items():
        assert len(neighbors)<=3
        if len(neighbors)==3:
            assert P[i][0]==u
            j,=[j for j,d in neighbors if d==I and P[j][0]==v]
            to=(j,-t)
            assert to not in transferred
            assert active[to]==[(i,I)]
            transferred.add(to)
    assert sum(map(len,active.values()))<=4*len(V)
    charged+=len(transferred)
    cases+=bool(transferred)
assert charged==1536
print("gamma=18-degree subconfigurations: 4096;",cases,"with triples;",charged,"injective deficiency transfers")
print("PASS")

