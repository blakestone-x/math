"""Exact exponent and local incidence diagnostics. Run python3 -IB verify.py."""
from fractions import Fraction as F
from itertools import combinations
from math import gcd
if not __debug__:
    raise RuntimeError("assertions required")

for i in range(1,701):
    theta=F(4,15)+F(i,3000)
    eps=min(F(1,42),(15*theta-4)/126)
    gamma=min(F(1,2),(15*theta-4)/4)
    p=F(10,21)/(F(2,21)-eps)
    q=1/(F(2,21)-eps)
    assert p==10/(2-21*eps) and q==21/(2-21*eps)
    assert q>3 and 3-p-theta*(3-q)>=gamma>0
    if theta==F(27,100):assert gamma==F(1,80)
    assert F(5,2)<=3-gamma
print("rational exponent checks",i)

def det(a):
    if not a:return 1
    return sum((-1)**j*c*det([r[:j]+r[j+1:] for r in a[1:]])
               for j,c in enumerate(a[0]) if c)
def xy(p):
    x,y=p
    return [x*x,x*y,y*y,x,y,1]
def inhomogeneous(p):
    a,b,c,d,e,f=p
    # Four times the determinant of the homogeneous matrix.
    return 4*a*c*f-a*e*e-b*b*f+b*d*e-c*d*d
def primitive(p):
    q=gcd(*p)
    if next(x for x in p if x)<0:q=-q
    return tuple(x//q for x in p)
def test(P,L):
    assert len(set(P))==len(P) and L>=4
    triples=set(combinations(range(len(P)),3))
    collinear={tr for tr in triples if not det([list(P[i])+[1] for i in tr])}
    rows=list(map(xy,P))
    rich={}
    for five in combinations(range(len(P)),5):
        c=[(-1)**j*det([rows[i][:j]+rows[i][j+1:] for i in five]) for j in range(6)]
        if not inhomogeneous(c): continue
        c=primitive(c)
        sites={i for i,r in enumerate(rows) if sum(x*y for x,y in zip(c,r))==0}
        assert set(five)<=sites
        if len(sites)>L:rich[c]=sites
    assert all(len(a&b)<=4 for a,b in combinations(rich.values(),2))
    bad=set(collinear)
    for T in rich.values():
        on=set(combinations(sorted(T),3))
        assert not on&collinear
        bad.update(on)
    print("sites, cap, rich proper conics, collinear ordered, bad ordered, good ordered:",
          len(P),L,len(rich),6*len(collinear),6*len(bad),6*(len(triples)-len(bad)))
    return len(rich),len(bad)
# A conic-rich configuration with coincident triples across different conics.
assert test([(x,y) for x in range(4) for y in range(4)],5)[0]>0
# A parabola and an exterior line with four sites.
assert test([(x,x*x) for x in range(-4,5)]+[(x,-2) for x in range(4)],7)[0]==1
# Parallel line family in the sharpness example (here k=2).
K=2;A=8
assert test([(x,y) for x in range(A) for y in range(K)],4)==(0,K*A*(A-1)*(A-2)//6)
print("PASS")
