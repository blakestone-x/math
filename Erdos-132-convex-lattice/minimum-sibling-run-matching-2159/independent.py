"""Independent fan checks. Pure Python, exact integers/reduced rationals only."""
from fractions import Fraction as F
from itertools import combinations,product
from math import lcm

# For each angular profile enumerate all witness paths anchored to one contact,
# including unchosen singleton sites between selected leaves. Units: alpha=1.
paths=0
for n in range(2,25):
    for p,q in ((17,16),(15,14),(25,23),(31,30),(38,37),(53,52)):
        # lambda=p/q, t in {0,1/(2q),...,1/2}; scale angle by 2q
        a=2*q; lam=2*p
        for t in range(q+1):
            # positions in one path lie in a common residue
            contacts=[j*a for j in range(n)]
            residues={(y+e*t)%lam for y in contacts for e in (-1,1)}
            for x in residues:
                hits=[]
                for b in range(x-lam,n*a+lam,lam):
                    dist=min(abs(b-y) for y in contacts)
                    if dist<t: hits=[]
                    if dist!=t: continue
                    hits.extend(j for j,y in enumerate(contacts) if abs(y-b)==t)
                    assert len(set(hits))==len(hits)
                    assert len(hits)<=(hits[-1]-hits[0]+1)//2+1
                    paths+=1
print("contact-prefix tests:",paths)

# A different field and placement than the main checker: m is rational,
# both coordinates lie in Q(sqrt(3)); pivot -u/2 uses a unit direction u.
def plus(a,b): return tuple(x+y for x,y in zip(a,b))
def mul(x,y): return (x[0]*y[0]+3*x[1]*y[1],x[1]*y[0]+x[0]*y[1])
def scale(a,t): return tuple(x*t for x in a)
def rot(a,b):
    return plus(mul(a[:2],b[:2]),scale(mul(a[2:],b[2:]),-1))+plus(mul(a[2:],b[:2]),mul(a[:2],b[2:]))
def pos(a,b): # a+sqrt(3)b > 0
    if a>=0: return b>0 or (a>0 and a*a>3*b*b)
    return b>0 and 3*b*b>a*a
def det(a,b): return plus(mul(a[:2],b[2:]),scale(mul(a[2:],b[:2]),-1))
def norm2(a): return plus(mul(a[:2],a[:2]),mul(a[2:],a[2:]))
t=F(1,100000)
m=4*t/(1+t*t)
W=(1,m/2,-m/2,0) # D exp(-i alpha/2)
E=rot(W,W); D2=norm2(W)
assert D2==(1+m*m,m)
# A=exp(i alpha), J=exp(i lambda)
inv=(D2[0],-D2[1],0,0)
A=scale(rot(E[:2]+scale(E[2:],-1),inv),1/(D2[0]**2-3*D2[1]**2))
J=(1-m*m/2,0,m*(1-t*t)/(1+t*t),0)
assert norm2(A)==norm2(J)==(1,0)
def make(profiles):
    h=len(profiles)
    points=[]
    expected=set()
    diameter=set()
    unit=set()
    for step,row in enumerate(profiles):
        k=F(step,h)
        u=((1-k*k)/(1+k*k),0,2*k/(1+k*k),0)
        pivot=scale(u,F(-1,2))
        p=len(points)
        points.append(pivot)
        if not row:
            diameter.add((p,len(points))); points.append(plus(pivot,rot(u,W)))
            continue
        single=None;leaves=[]
        for L in row:
            if single is not None:
                angle=rot(last,J)
                bridge=len(points)
                expected.add(frozenset((single,bridge)))
                expected.add(frozenset((bridge,bridge+1)))
                unit.add((p,bridge));points.append(plus(pivot,angle))
                angle=rot(angle,J)
            else: angle=u
            for j in range(L):
                if j%2==0:
                    last=angle; single=len(points)
                    unit.add((p,single)); points.append(plus(pivot,angle))
                v=rot(angle,W); ix=len(points)
                # Verify cyclic leaf order, not just sorted component sizes.
                if leaves: assert pos(*det(leaves[-1],v))
                leaves.append(v)
                if j: expected.add(frozenset((prev,ix)))
                expected.add(frozenset((single,ix)))
                prev=ix
                diameter.add((p,ix));points.append(plus(pivot,v))
                angle=rot(angle,A)
        assert pos(*det(leaves[0],leaves[-1]))
    B=lcm(m.denominator,*(z.denominator for v in points for z in v))
    P=[tuple(int(B*z) for z in v) for v in points]
    one=B*B; low=int(one*m*m); diam=(one+low,int(one*m))
    active=set(); high=set(); got=set()
    for a,b in combinations(range(len(P)),2):
        x,y=norm2(plus(P[a],scale(P[b],-1)))
        if (x,y)==diam: active.add((a,b))
        elif (x,y)==(one,0): high.add((a,b))
        else:
            assert pos(one+low-x,-int(one*m)-y) # strict threshold at every subunit length
            if (x,y)==(low,0): got.add(frozenset((a,b)))
            else: assert pos(x-low,y)
    assert diameter==active and unit==high and expected==got
    return len(P)*(len(P)-1)//2
families=[[(3,2,4),(5,),(4,2,3),()],[(2,),(3,),(4,),(5,),(6,7)],
          [(3,4,2,3),(2,3,2),(),(6,3),(),(2,2,2),(4,)],
          [(7,4,3,8),(),(),(),(),(5,6),(),(2,),(),(9,3,2,2),()]]
print("simultaneous ordered families:",len(families),"pair comparisons:",sum(map(make,families)))
