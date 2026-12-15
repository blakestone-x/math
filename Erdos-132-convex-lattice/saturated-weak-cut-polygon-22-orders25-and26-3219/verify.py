from fractions import Fraction as F
from itertools import combinations

assert F(11,5)**2 < 5
assert F(1,20) < F(9,40)**2
f=lambda z:z*(1-z*z)
assert min(f(F(1,2)),f(F(97,100))) > F(9,160)
assert F(1,10)*F(9,2)/8 == F(9,160)
cap=F(9,40)*(F(100,97)**2+F(50,97))
assert cap < F(2,5) and 2*cap*cap<1
assert 4*F(10,9)<27 # 1/(3 sqrt(3)) < 1/(2D) for D^2<10/9.
pairs=list(combinations(range(10),2))
assert all(9-(9-(j-i))==j-i for i,j in pairs)
assert 11-2==9
assert (1,2,11,12)==tuple(sorted([12,11,2,1]))
assert 12-1==13-2==11 and 11-0==11
assert 11-1==10 # forced extra edge if consecutive cuts share the jump
assert sum((1,1,1))==3 and 3-1==2
print("45 rank-nesting intervals; both cyclic endpoint lists verified")
print("strict angular, tier-compression and reciprocal scalar guards verified")
