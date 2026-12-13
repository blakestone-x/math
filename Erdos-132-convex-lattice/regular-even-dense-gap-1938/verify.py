"""Exact arithmetic checks of auxiliary constants. Does not prove the geometric argument."""
from fractions import Fraction as F

# Bounds used below hold throughout 0 < theta <= 1/100.
t0 = F(1,100)
t = F(1,2) + F(13,100)*t0**2
assert F(1,2)/(2-t0**2/2) < F(26,100) # 2w - 1
assert F(4,5)**2/2 - F(4,5)**4*t0**2/24 > F(26,100)
assert F(28,10)/(1-(F(28,10)*t0)**2/2)<3
assert t/(1-t)+1 < F(21,10)
assert 8-8**3*t0**2/6 > F(79,10)
assert 4-4**3*t0**2/6 > F(39,10)
assert F(1,2)*(8**2/2-8**4*t0**2/24)>F(26,100)
assert (1-t)*F(39,10)>F(26,100)
print("small-angle coefficient checks: PASS")

# Test the multiaffine polynomial identity in k,q,b,i,deficit
# on its binary cube (exact interpolation).
from itertools import product
for k,q,b,i,d in product((0,1),repeat=5):
    upper=2*(k+b+i)-(k-18)*(q-d-1)-b+18*q
    bound=4*k+36*q-(k*q-b)+k*d
    assert bound-upper==k-2*i+18+18*d
print("rank-budget multiaffine identity (32 vertices): PASS")

for k,q in [(12000,12000),(100000,2000)]:
    ratio=F(4,q)+F(36,k)
    assert ratio<=F(1,300)
    assert F(20,k)+28*ratio<=F(95,1000)
    assert F(20,k)+63*ratio<F(212,1000)
    assert ratio*F(5,4)<F(1,28)
    assert F(27*q,28)-3>22*(F(q,28)+6)+6
    print(f"k>={k}, q>={q}: F/(kq)<={ratio}, deficit and surplus tests PASS")
assert 1000-212>500
assert 212<250
print("each direction and final disjoint-pair tests: PASS")
