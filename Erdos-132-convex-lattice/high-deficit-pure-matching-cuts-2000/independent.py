"""Outward dyadic boxes for the 21 sites; double-leg tangent endpoint checks."""
from math import isqrt
from itertools import combinations
from collections import defaultdict
from fractions import Fraction as F
S=2**84
def box(a):return a if isinstance(a,I) else I(a*S,a*S)
def ceildiv(a,b): return -((-a)//b)
class I:
    def __init__(self,a,b):
        self.a=a;self.b=b
        assert type(a) is int and type(b) is int and a<=b
    def __neg__(x):return I(-x.b,-x.a)
    def __add__(x,y):
        y=box(y);return I(x.a+y.a,x.b+y.b)
    __radd__=__add__
    def __sub__(x,y):return x+(-box(y))
    def __rsub__(x,y):return -x+box(y)
    def __mul__(x,y):
        y=box(y)
        z=[x.a*y.a,x.a*y.b,x.b*y.a,x.b*y.b]
        return I(min(z)//S,ceildiv(max(z),S))
    __rmul__=__mul__
    def __truediv__(x,y):
        y=box(y);assert y.a>0
        return x*I(S*S//y.b,ceildiv(S*S,y.a))
    def sqrt(x):
        assert x.a>0
        return I(isqrt(S*x.a),isqrt(S*x.b)+1)
def norm(a,b):
    dx=a[0]-b[0];dy=a[1]-b[1]
    return dx*dx+dy*dy
def left(p,q):
    # Equilateral-distance one corner on the left of directed pq.
    h=(box(4)/norm(p,q)-1).sqrt()
    return ((p[0]+q[0]-h*(q[1]-p[1]))/2,(p[1]+q[1]+h*(q[0]-p[0]))/2)

# At x=1/4, d=(sqrt(63)+sqrt(15))/12. Use the d parametrization
# x²=(1-d²)(9d²-1)/(4d²), rather than forming k via a small gap.
d=(box(63).sqrt()+box(15).sqrt())/12
d2=d*d
k=4*d2/(9*d2-1)
x=((1-d2)/k).sqrt()
assert 4*x.a<=S<=4*x.b
D=(d2+x*x).sqrt()
a=(3*d2+1)/(4*d)
assert a.a>d.b and 2*d.a>a.b and D.a>S>d.b
assert 2*k.a>S and k.b<S
P=[(-x/2,-d/2),(x/2,-d/2),(D*2/5,-D*3/10),(D*2/5,D*3/10)]
P += [(-xx,-yy) for xx,yy in P]
h=(1-(x*(1+k))*(x*(1+k))/4).sqrt()
pts={i:p for i,p in enumerate(P)}
pts.update({'J':(box(0),a-d/2),'M':(k*x/2,h-d/2),'N':(-k*x/2,h-d/2),'Y':(box(0),a-3*d/2)})
for i in [1,2,3]:
    t=left(P[i],P[i+1])
    pts['X'+str(i)]=t
    pts['L'+str(i)]=left(P[i+4],t)
    pts['T'+str(i)]=left(t,P[(i+5)%8])
pairs=defaultdict(set)
top=[(1,D*D),(2,box(1)),(3,d2)]
for i,j in combinations(pts,2):
    z=norm(pts[i],pts[j])
    assert z.a>0
    if z.b*2500<2401*S:r=0
    else:
        choices=[kind for kind,u in top if u.a<=z.b and z.a<=u.b]
        assert len(choices)==1
        r=choices[0]
    pairs[r].add(frozenset((i,j)))
def neigh(i,r):
    return set().union(*(e-{i} for e in pairs[r] if i in e))
assert [len(pairs[r]) for r in range(4)]==[177,4,22,7]
assert all(neigh(i,1)=={(i+4)%8} for i in range(8))
assert neigh('J',2)=={0,1} and neigh('Y',2)==set()
assert neigh('Y',3)=={'J',4,5} and neigh('J',3)=={'Y'}
assert neigh('N',2)=={1} and neigh('M',2)=={0}
assert neigh('N',3)=={0} and neigh('M',3)=={1}
assert neigh(4,3)=={'Y',1} and neigh(5,3)=={'Y',0}
for i in [1,2,3]:
    t=str(i)
    assert neigh('X'+t,2)=={i,i+1,'L'+t,'T'+t}
    assert neigh('L'+t,2)=={'X'+t,i+4}
    assert neigh('T'+t,2)=={'X'+t,(i+5)%8}
print("independent 84-bit dyadic fixture: 210 signs and contact groups consistent")
# For p=delta and x=2y take y=2z/(1+z²), d=(1-z²)/(1+z²).
# Then A=d and H=B automatically. Certify strict Z0P'<1 by squaring
# 2d²-y² < 2dB, the form JP'² < y².
for i in range(1,2001):
    z=F(i,10000)
    y=2*z/(1+z*z);d=(1-z*z)/(1+z*z);x=2*y
    assert 0<x<=d<1 and 1-d*d==y*y
    B2=d*d-y*y/4
    assert B2==d*d-(x-y)**2/4
    assert 2*d*d-y*y>0 and (2*d*d-y*y)**2 < 4*d*d*B2
print("2000 exact tangent-boundary parameter tests passed (not putative realizations)")
