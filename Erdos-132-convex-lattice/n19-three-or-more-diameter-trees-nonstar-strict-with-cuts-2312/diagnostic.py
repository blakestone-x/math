"""Independent component, matching and length checks for batch 2312."""
from itertools import combinations,combinations_with_replacement,product
from fractions import Fraction as F
from collections import Counter

def expand(n,k):
    if k==1:yield (n,)
    else:
        for h in range(n+1):
            for z in expand(n-h,k-1):yield (h,)+z

def credit(P,u):
    # Nondecreasing numbers of internal positions per path. Give each
    # zero, one or two terminal leaves and add arbitrary repeat counts.
    leaves=[(j==0)+(j==p-1) for p in P for j in range(p)]
    n=best=0
    for x in expand(u,len(leaves)):
        n+=1
        counts=[l+q for l,q in zip(leaves,x)]
        best=max(best,sum(max(0,t-1) for t in counts))
    assert best==u+P.count(1)
    return best,n

def unsupported(i):
    edges=list(combinations(range(i),2))
    value=0
    for mask in product([False,True],repeat=len(edges)):
        for deg in product((2,3),repeat=i):
            if any(on and deg[a]==deg[b]==3 for (a,b),on in zip(edges,mask)):continue
            value=max(value,sum(deg)+sum(mask))
    return value
inc=[unsupported(i) for i in range(4)]
assert inc==[0,3,6,10]
scores=Counter();units=Counter();pop=0;last=[]
for L in range(3,9):
    for P in combinations_with_replacement(range(12),L):
        R=2*L+sum(P)
        if R>17 or P[-1]<2:continue
        for u in range(max(0,9-R),18-R):
            scores[L]+=1
            eps,n=credit(P,u)
            pop+=n
            for b in range(2,20-R-u):
                i=19-R-u-b
                for r in range(1,L+1):
                    # Every vacant jump permits both cross-legs. The
                    # internal corners are changes of consecutive runs.
                    active=sum(max(t-1,0) for t in P)+2*(L-r)
                    for c in range(2*r,b+1):
                        for singles in range(b-c+1):
                            doubles=b-c-singles
                            if active+4*r+(c-r)+singles+2*doubles<20:continue
                            units[L]+=1
                            assert i<=3
                            # Explicit numbers of matched singles/doubles.
                            for ms in range(singles+1):
                                for md in range(min(doubles,sum(P))+1):
                                    q=ms+md
                                    total=eps+q+(b-1)+inc[i]
                                    if total<20:continue
                                    assert total==20 and b==7 and (c,r,i,u)==(2,1,3,0)
                                    # No loss to a second path component.
                                    assert md==sum(P)
                                    sizes=tuple(t+2 for t in P[::-1])
                                    last.append((sizes,doubles,b-c-q,q,eps,ms,md))
print("retained sizes and excess by component count",sorted(scores.items()))
print("full omitted-leaf placements",pop)
print("unit-compatible rows",sorted(units.items()))
print("joint rows: sizes, doubles, unmatched E, A-B, sibling, matched singles and doubles")
for t in sorted(last,reverse=True):print(t)
assert sorted(last,reverse=True)==[((5,2,2),4,1,4,0,1,3),((4,3,2),5,2,3,1,0,3)]
# For both final lists, construct four disjoint edges and test extra links.
for sizes,*_ in last:
    n=sum(sizes)
    a=0;D=[]
    for t in sizes:
        D.append([(j,j+1) for j in range(a,a+t-1)])
        a+=t
    E={D[0][0],D[0][-1],D[1][0],D[2][0]}
    A=set(sum(E,()))
    assert len(A)==8
    extra={e for T in D for e in T if e not in E and set(e)<=A}
    assert len(extra)==(sizes[0]==4)
# The only same-component gap can be between the two terminal edges.
assert min(4-((j-i)%4 in (1,3)) for i,j in combinations(range(4),2))==3
# cos(alpha+beta) at 9/8 from rational squares.
ca=F(8,9);cb=(1+ca)/2
s2=(1-ca**2)*(1-cb**2)
assert s2>F(24,162)**2 and (ca*cb-F(24,162))**2<F(1,2)
wtop=(F(9,8)**2-1)
assert all(((j-i)*wtop)**2<3 for i,j in combinations(range(7),2))
print("four disjoint diameter directions and every cut span on seven positions: pass")
