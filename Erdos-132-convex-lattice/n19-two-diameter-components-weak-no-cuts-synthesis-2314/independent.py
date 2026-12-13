"""Count all unordered pairs of unlabeled trees by their actual graph diameters."""
from math import comb
from collections import Counter
from itertools import combinations_with_replacement
N=17
def rooted(h):
    if h==0:return [0,1]+[0]*(N-1)
    # A root has a multiset of child subtrees, each of height at most h-1.
    r=[0,1]+[0]*(N-1)
    for k,c in enumerate(R[h-1]):
        if not c:continue
        old=r[:]
        for n in range(1,N+1):
            for j in range(1,(N-n)//k+1):
                r[n+k*j]+=old[n]*comb(c+j-1,j)
    return r
R=[]
for h in range(9):R.append(rooted(h))
def exact(h,k):return R[h][k]-(R[h-1][k] if h else 0)
trees=Counter()
for n in range(2,N+1):
    for h in range(9):
        if 2*h+1<n:
            # Central edge: unordered equal-height halves.
            for k in range(1,n//2+1):
                x,y=exact(h,k),exact(h,n-k)
                trees[n,2*h+1]+=x*y if 2*k<n else comb(x+1,2)
        if h and 2*h<n:
            # Single center: exclude a unique tallest branch.
            one=sum(exact(h-1,k)*R[h-1][n-k] for k in range(1,n))
            trees[n,2*h]=exact(h,n)-one
    assert trees[n,1]+trees[n,2]==1
    assert trees[n,3]==(n-2)//2
counts=Counter();sizes=Counter()
for (a,d),(b,t) in combinations_with_replacement(sorted(trees),2):
    if a+b>19:continue
    x,y=trees[a,d],trees[b,t]
    if not x*y:continue
    w=x*y if (a,d)!=(b,t) else comb(x+1,2)
    if min(d,t)>=3:case=2302
    elif max(d,t)<=2:case=2215
    elif max(d,t)>=4:case=2296
    elif (a if d==3 else b)==4:case=2244
    else:case=2228
    counts[case]+=w;sizes[a+b]+=w
print('unlabeled tree counts', [sum(trees[n,d] for d in range(1,n)) for n in range(2,18)])
print('by route',sorted(counts.items()))
print('by number of active vertices',sorted(sizes.items()))
assert sum(sizes.values())==sum(counts.values())
