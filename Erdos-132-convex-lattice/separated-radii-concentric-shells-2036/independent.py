"""Independent interval and additive checks for 2036."""
from itertools import combinations
from fractions import Fraction as Q
from math import ceil

def pts(A):
    return sorted(set([Q(120),Q(180)]+[Q(b[1]-a[1],a[0]-b[0])
                    for a,b in combinations(A,2) if a[0]!=b[0]
                    and 120<Q(b[1]-a[1],a[0]-b[0])<180]))
def checks():
    # Exact potential cap changes: include all pair offsets 0...120 in steps 15.
    core=[(1,-120),(0,120),(0,240),(1,120),(3,-360),(2,-240),(-2,360),(-1,240)]
    points=pts([(a,b+s) for a,b in core for s in range(0,121,15)])
    points=points+[(x+y)/2 for x,y in zip(points,points[1:])]
    visited=0
    for x in points:
        if x<=120:continue
        lo=x-120;hi=120
        assert ceil((x+120-240)/15)<=4 # E alone
        if x==180:continue
        p,q=2*x,360-x
        # With P, restrict C to a line interval plus at most one point.
        count=ceil((min(hi,p-240)-lo)/15)+(lo<p+x-360<hi)
        assert count+3<=8
        if 120<=p-q:continue
        assert x<160
        assert ceil((min(hi,p-240)-lo)/15)+5<=8
        # With both extras no ordinary point in C satisfies both inequalities.
        assert p-240 < 240-x
        visited+=1
    print("exact beta breakpoints/probes; both-extra cases",len(points),visited)

def partitions():
    remaining=set();count=0
    for nB in range(10,15):
        for i in range(1,2**(nB-1)):
            cuts=[0]+[j+1 for j in range(nB-1) if i>>j&1]+[nB]
            f=[r-l for l,r in zip(cuts,cuts[1:])]
            d=max(f)
            # Compute cardinality lower bound by left- and right-extreme witnesses.
            necessary=d+2*max(sum(max(f[0],j) for j in f[1:]),
                              sum(max(f[-1],j) for j in f[:-1]))
            for nA in range(1,9):
                for e in [0,1]:
                    n=nA+nB+e
                    if n<19:continue
                    count+=1
                    total=n*(n-1)//2
                    l=(total-2)//(n+1)+1
                    if necessary<=2*l-1:remaining.add((nA,nB,e,tuple(f)))
    assert remaining=={(8,2*r,1,(r,r)) for r in [5,6,7]}
    print("ordered fiber populations; survivors",count,sorted(remaining))

def angle():
    total=0
    for r in [5,6,7]:
        # Arbitrary offsets in (0,1/r) split by exact visibility breakpoints
        # for angles 120 and 240 degrees.
        cuts=sorted({0,1,Q(r,3)%1,Q(2*r,3)%1,Q(1,2)})
        for x in cuts[1:-1]+[Q(u+v,2) for u,v in zip(cuts,cuts[1:])]:
            first={min(j,r-j) for j in range(r) if 3*min(j,r-j)>r}
            second={min(j+x,r-j-x) for j in range(r) if 3*min(j+x,r-j-x)>r}
            assert first and second and first.isdisjoint(second)
            total+=1
    print("regular translated-grid visibility cells and endpoints",total)
checks();partitions();angle()
print('PASS')
