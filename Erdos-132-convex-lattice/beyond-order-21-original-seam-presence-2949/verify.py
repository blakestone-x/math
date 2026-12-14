"""Exact discrete/rational diagnostics for the above-order-21 seam-presence transfer."""
from fractions import Fraction as F
from itertools import product

# Three separated diameter directions yield D <= (1+sqrt(3))/2 < sqrt(2).
# At D=5/4 the cosine of the two cross-gap and one same-gap sum is negative.
assert 3 < 4
assert 63**2 < 24**2*19
assert 2+10*23 > 22*21//2

# The only possible outcomes under the analytical upper bounds.
def cap(h,occupied,beta):
    if h==1:
        return 2*(h-occupied)+occupied-beta
    return h-beta
assert cap(1,1,1)==0
assert cap(1,0,1)==1
assert all(cap(2,r,2)==0 and cap(2,r,1)==1 for r in range(3))
for J,M,u,i,L in product(range(3),range(3),range(2),range(2),range(2)):
    if J-M-1-u-i-L>0:
        assert (J,M,u,i,L)==(2,0,0,0,0)
for r in range(3):
    for score,K,beta,u,i,L,g_excess in product(range(-4,3),range(3),(1,2),range(2),range(2),range(2),range(2)):
        if score>2-r: continue
        if score+r-K-beta-u-i-L-g_excess>0:
            assert score==2-r and (K,beta,u,i,L,g_excess)==(0,1,0,0,0,0)
print("strict feasibility scalar, weak-gap scale, order-22 pair budget and unit saturation: pass")

# Parity labels in the original connected bare terminal F2 block.
for a in range(7,257):
    W,R,Z=1,2,3
    N=a if a%2==0 else a-1
    S=a if a%2==1 else a-1
    assert len({W,R,Z,N,S})==5
    assert all(abs(i-j)==1 for i,j in [(W,R),(R,Z),(N,S)])
    assert abs(W-N)>=a-3 and abs(R-S)>=a-3
    assert abs(W-Z)==2
    assert min(abs(Z-N),abs(Z-S))>=a-4
    cyclic=list(range(1,a+1,2))+list(range(2,a+1,2))
    assert [j for j in [cyclic[0]]+cyclic[1:][::-1] if j in {W,N,R,S,Z}]==[W,N,R,S,Z]
print("original terminal roles in both bare path parities: pass")
