"""Standalone exact-geometry diagnostics for the planar multiplicity audit."""
from fractions import Fraction as F
from itertools import combinations,permutations,product
from collections import Counter

def d(x,y):return sum((a-b)**2 for a,b in zip(x,y))
def sig(P):return tuple(d(a,b) for a,b in combinations(P,2))
def triangle(T):
    (a,b),(c,d),(e,f)=T
    return (c-a)*(f-b)!=(d-b)*(e-a)
def mat(x):a,b=x;return (a*a,a*b,b*b,a,b,1)
# The six unisolvent test points fix a quadratic in its original coordinates.
basis=[(0,0),(1,0),(-1,0),(0,1),(0,-1),(1,1)]
def verify(label,form,trials):
    lifted={}
    count=0
    sites=set()
    for a,b,P,Q in trials:
        # The linear map is (x,y)->(ax,by); every anchor pair
        # must generate the same scaled polynomial in the physical plane.
        assert a>0 and b>0 and a!=1
        lam=1-a*a
        assert len(P)==len(set(P))==len(Q)
        assert sites.isdisjoint(P)
        sites.update(P)
        for p,q in zip(P,Q):
            values=[d(x,p)-d((a*x[0],b*x[1]),q) for x in basis]
            assert values==[lam*form(*x) for x in basis]
            assert lifted.setdefault(p,lam)==lam
        for i,j,k in permutations(range(len(P)),3):
            T=P[i],P[j],P[k]
            U=Q[i],Q[j],Q[k]
            assert triangle(T) and triangle(U) and sig(T)!=sig(U)
            count+=1
    assert count==len(sites)*(len(P)-1)*(len(P)-2)
    print(label,'sites',len(sites),'comparison pairs at full first-anchor cap',count)
U=[F(i,3) for i in range(-4,5)]
C=[((1-u*u)/(1+u*u),2*u/(1+u*u)) for u in U]
verify('circle',lambda x,y:x*x+y*y-1,
       [(k,k,[(k*x,k*y) for x,y in C],C) for k in (2,3,4,5)])
H=[((u+1/u)/2,(u-1/u)/2) for u in map(F,range(1,10))]
verify('hyperbola',lambda x,y:x*x-y*y-1,
       [(a,b,[(a*x,b*y) for x,y in H],H) for a,b in
        [(F(1,5),F(7,5)),(F(7,5),F(1,5)),(F(7,13),F(17,13))]])
verify('parabola',lambda x,y:x*x-2*y,
       [(a,1,[(a*u,(u*u+1-a*a)/2) for u in U],
              [(u,(u*u-1+a*a)/2) for u in U]) for a in (2,3,4,5)])

# On each fixed mirror line, classify transformed anchors by three squared
# distances *to sites on the mirror*. No reflection choices are supplied.
G=list(product(range(-2,3),repeat=2))
ctr=Counter()
for tests in [[(-2,0),(0,0),(1,0)],[(1,-2),(1,0),(1,1)],[(-2,-2),(0,0),(1,1)],[(1,-1),(-1,1),(-2,2)]]:
    def row(x):return tuple(d(x,y) for y in tests)
    targets={}
    for T in permutations(G,3):
        if triangle(T):targets.setdefault(tuple(map(row,T)),set()).add(sig(T))
    for group in targets.values():
        assert 1<=len(group)<=4
        ctr[len(group)-1]+=1
        for A,B in combinations(group,2):
            assert any(x==y for x,y in zip(A,B))
assert ctr[3]>0
print('mirror fibers grouped by number of other shapes',dict(sorted(ctr.items())))
print('PASS')
