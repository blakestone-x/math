"""Independent numerical-free guard and face tests for 2260."""
from fractions import Fraction as F
from itertools import product
z=F(31,200)
D=F(231,200)
r=F(433,250)
assert D*D*3>4 and r*r<3<F(1733,1000)**2
assert r-z>max(4*z,D)
assert D*D<2*(1-z)**2
assert (D+2*z)**2 < 4*(1-F(4,9))
assert 2*(1-z*z)>1
assert 1-z/4-F(1733,2000)>0
assert F(2,25)-F(2,25)**3/6 > z/2
assert F(1,4)-F(1,4)**3/6>z
assert F(3,2)*r/2 > F(2,25)
# Height reserve for skipped sectors and lower derivative above.
assert F(3,4)*F(4,25)<F(3,6)
count=0
for t in range(1,71):
    for j in range(7):
        for marked in range(t+1):
            for distinct in range(marked,t+1):
                if t==1 and j<distinct+marked: continue
                assert (distinct+marked>3*t+j-3)==(t==2 and marked==2 and j==0)
                count+=1
print('bounded face count triples',count)
# Test linked payment separately on all lists of singleton sites and 0/1/2
# multi-supported ends for any disjoint marked pairs, n<=12. Credit at most
# one reserved path break per interval; all selected transitions distinct.
def matchings(n,k=0,a=()):
    yield a
    for j in range(k,n-1):
        yield from matchings(n,j+2,a+(j,))
tests=0
for n in range(1,13):
    for pairs in matchings(n):
        if not pairs:continue
        for start,end in product((0,1),repeat=2):
            if start>=n-end:continue
            if not all(any(start<=k<n-end for k in (j,j+1)) for j in pairs):continue
            slots=[set(range(j+1,k)) for j,k in zip(pairs,pairs[1:])]
            assert all(seg and min(seg)>=start and max(seg)<n-end-1 for seg in slots)
            assert sum(map(len,slots))==len(set().union(*slots))
            assert all(max(a)+1<min(b) for a,b in zip(slots,slots[1:]))
            tests+=1
print('disjoint linked-pair endpoint configurations',tests)
# Check Euler algebra independently for arbitrary vertices and internal edges.
for i in range(1,30):
    for r in range(3,32):
        for e in range(3*i+1):
            V=i+r; E=e+2*r; bounded=1-V+E
            if bounded<1:continue
            deficit=2*E-r-3*bounded
            assert e+r==3*i+r-3-deficit
print('Euler and scalar tests: pass')
