# Extra independent diagnostics. Integer counts are not proof cutoffs.
from fractions import Fraction as R
from itertools import product
from collections import Counter
assert __debug__
half=R(1,2)
d=R(43,50);D=R(28,25);r=R(433,250)
assert (1325-1568*R(7,10))**2<159*327 and 2*7**2<10**2
assert r*r<3 and (1+D)*(1-D/r)>R(187,250)
assert D*D<2*d*d and 1-R(51,200)>d*d and D**2-1<R(51,200)
assert 3*(3-D)**2>(D+1)**2 and 2*(R(59,50)**2)<3
u=R(7,10);c=R(187,250)
assert u*u<R(3,4) and u*u>R(51,200)
assert 4*d*d*(R(3,5)**2)>1
assert u-c/u+(1-c)/R(4,5)<0 and (1-c)/R(4,5)<1
assert 4*u*u*R(4,5)**2>1
assert R(733,1000)**2 > R(1,2)
assert R(707,1000)**2 < R(1,2) and R(867,1000)**2>R(3,4)
assert (1+R(415,1000))**2>2 and R(415,1000)**2+R(16,100)**2 < d*d
assert r*(r-(D-1)) > D+1 and r*(r-1)>D**2-1
# a=1,2,3,4 charges from defects at a nonfull jump.
# The slack is actually stronger than the signed theorem needs.
letters=0
for m,j in product(range(3),repeat=2):
    missed=4-m-j
    op=(2-j)*(m==0)
    assert max(0,missed-1)>=op
    letters+=1
# For each shore put extremal singles next to the seam (outer)
# and to the ordinary boundary (inner); add optional true
# junction. Inspect all possible subsets of ties.
states=Counter();maxima=Counter()
for leaf,occ,nums in product(product((0,1),repeat=2),product((0,1),repeat=2),product(range(5),repeat=4)):
    # A support is indexed by shore s, offset j. (s,leaf[s]) is NOT
    # its leaf rule; rather leaf[j] tells which shore carries leaf j.
    def shore(s):
        left,right=nums[2*s:2*s+2]
        return [(0,t) for t in range(left)]+([(2,None)] if occ[s] else [])+[(1,t) for t in range(right-1,-1,-1)]
    def supports(x):
        return {0,1} if x[0]==2 else {x[0]}
    def ok(s,x,y):
        j,l=x
        if j==2:return True
        ordinary=(l+1==nums[2*s+j] and not occ[s])
        seam=(l==0 and leaf[j]==s and j in supports(y))
        return ordinary or seam
    a,b=map(shore,range(2))
    edges=[(i,j) for i,x in enumerate(a) for j,y in enumerate(b) if ok(0,x,y) and ok(1,y,x)]
    for full in range(1+int(sum(occ)==2)):
        # full removes all mixed single/junction pairs, not junction-junction
        pool=[(i,j) for i,j in edges if not full or (a[i][0]==2)==(b[j][0]==2)]
        best=0
        for mask in range(1<<len(pool)):
            chosen=[e for l,e in enumerate(pool) if mask>>l&1]
            if len(chosen)<=best:continue
            if any((i-u)*(j-v)<0 or i==u and j!=v and supports(b[j])&supports(b[v]) or j==v and i!=u and supports(a[i])&supports(a[u])
                   for i,j in chosen for u,v in chosen):continue
            best=len(chosen)
        states[sum(occ),full]+=1
        maxima[sum(occ),full]=max(maxima[sum(occ),full],best)
assert maxima=={(0,0):3,(1,0):2,(2,0):2,(2,1):1}
print('guard signs OK; compressed jump signatures',letters)
print('ordered layouts',sum(states.values()),'four caps',*[maxima[k] for k in sorted(maxima)])
