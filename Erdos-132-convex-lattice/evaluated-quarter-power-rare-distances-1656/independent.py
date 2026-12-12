"""Independent stress checks: evaluate quadric restrictions by samples,
group motion intersections, check every integer richness near the cutoff.
No external modules; finite diagnostics, not a proof.
"""
from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import product, combinations
from math import isqrt
if not __debug__: raise RuntimeError("run without optimization")

def line(p,q):
    x,y=p; u,v=q
    return (x+u,y+v),(y-v,u-x)

def values(K,p,q):
    # Three values remove the need for any coefficient formulas in q.
    xx,xy,yy,a,b,c,d=K
    (x,y),(u,v)=line(p,q)
    def f(X,Y,t):
        return xx*X**2+2*xy*X*Y+yy*Y**2+(a+c*t)*X+(b+d*t)*Y
    return f(x-u,y-v,-1),f(x,y,0),f(x+u,y+v,1)

def rank(K):
    xx,xy,yy,a,b,c,d=K
    if xy or xx!=yy: return 'nonscalar'
    if xx: return 'scalar'
    if not (a or b or c or d): return 'zero'
    return 'one' if (c,d)==(-b,a) else 'two'

count=Counter(); worst=Counter(); seen=0
U=list(product(range(-1,2),repeat=2))
V=list(product(range(-3,4),repeat=2))
for K in product(range(-1,2),repeat=7):
    typ=rank(K)
    if typ=='zero':
        # Nonzero F(t) cannot vanish for all t; all signatures here are zero.
        assert all(values(K,p,q)==(0,0,0) for p in U for q in V)
        continue
    signatures=defaultdict(Counter)
    for p,q in product(U,V):
        signatures[values(K,p,q)][p]+=1
        seen+=1
    # Equal signatures correspond exactly to a common offset c+et+ft^2.
    # Checking every bucket thus tests every possible real offset on these pins.
    for fibers in signatures.values():
        top=max(fibers.values()); count[typ]+=1; worst[typ]=max(worst[typ],top)
        if typ=='nonscalar':
            assert top<=4
        elif typ=='scalar':
            assert sum(m>2 for m in fibers.values())<=1
        elif typ=='one':
            assert len(fibers)<=1
        else:
            assert top<=1
assert worst['one']>4 and worst['scalar']>4
print("Pins/quadric evaluations:",seen,"offset buckets:",sorted(count.items()))
print("Largest fibers:",sorted(worst.items()))

def diff(p,q):
    return p[0]-q[0],p[1]-q[1]
def dist(p,q):
    x,y=diff(p,q)
    return x*x+y*y
def cross(A,B):
    T=[line(x,y) for x,y in product(A,B)]
    S=[line(y,x) for x,y in product(A,B)]
    assert len(set(T+S))==2*len(A)*len(B)
    incid=defaultdict(lambda:(set(),set()))
    parallel=0
    for i,((x,y),(u,v)) in enumerate(T):
        for j,((a,b),(c,d)) in enumerate(S):
            if (u,v)==(c,d):
                parallel+=1
                continue
            if (a-x)*(v-d)!=(b-y)*(u-c):
                continue
            t=F(a-x,u-c) if u!=c else F(b-y,v-d)
            Z=(x+t*u,y+t*v,t)
            incid[Z][0].add(i);incid[Z][1].add(j)
    rotations=sum(len(X)*len(Y) for X,Y in incid.values())
    energy=sum(z*z for z in Counter(dist(x,y) for x,y in product(A,B)).values())
    shifts=Counter(diff(y,x) for x,y in product(A,B))
    assert parallel==sum(m*shifts[-x,-y] for (x,y),m in shifts.items())
    assert parallel+rotations==energy
    assert all(max(len(X),len(Y))<=min(len(A),len(B)) for X,Y in incid.values())
    print("Parts, rotation parameters, rotation energy, translation energy:",len(A),len(B),len(incid),rotations,parallel)

for n,m in ((3,4),(4,7),(5,8)):
    W=list(product(range(n),range(m)))
    cross([p for p in W if sum(p)%2],[p for p in W if not sum(p)%2])
cross([(-1,0),(1,0)],[(x,y) for x,y in V if y])
cross([(x,0) for x in range(-3,4)],[(x,0) for x in range(-9,10) if abs(x)>3])

# Repeated, shared and even-multiplicity roots: count strict sign vectors
# using the individual bisectors, not the sign of their squarefree product.
samples=0
for roots in product(range(5),repeat=6):
    functions=(roots[:2],roots[2:4],roots[4:])
    classes=set()
    distinct=sorted(set(roots))
    for v in range(-1,10,2):
        classes.add(tuple((v-2*i)*(v-2*j)>0 for i,j in functions))
    assert len(classes)<=len(distinct)+1
    samples+=1
print("Independent strict-sign sweeps:",samples)

# Keep the integer endpoint floor(2 sqrt L), even when that endpoint is odd.
n=nodd=0
for L in range(1,8193):
    top=isqrt(4*L)
    for k in range(2,top+1):
        S=1
        while (S*k)**2<L: S*=2
        assert L<=(S*k)**2<=4*L
        if k<40:
            assert 32*k*k<=2**27*(k-1)
        n+=1
    nodd+=top%2
assert F(291,10)+2<32
assert 16**3 * 13**2 <128**3
assert 16+3<=20 and 208+12*(1+8*32+3)<=4096
assert max((4*128)**3, 4*4096*2)==2**27
assert 1+4*2**27*3<2**32
assert 2*(32+1)<=15+2*26
assert 1240+20*26+(20-16)*4==1776==444*4
print("Richness endpoints tested:",n,"line counts with odd top:",nodd)
print("Combined threshold exponents in 2, K, log:",1776,4,20)

