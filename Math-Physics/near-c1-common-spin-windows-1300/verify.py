"""Exact arithmetic checks for common prescribed high windows. Standard Python."""
from fractions import Fraction as F
from math import comb, gcd, factorial

lo,hi = F(314,100),F(22,7)
Qmin = 2
aQ2 = F(1,10**5)
Xmin = 70000 # lower bound on X/Q^2
Kmin = 10000
assert 3**8 < 1000*Qmin*4  # e < 3, so Z > 16
assert 16**2 / (32*hi**2*aQ2) > Xmin
assert lo*Xmin/4 > Kmin
assert lo*Xmin/8 > 1  # ceiling factor <=2
assert 32*hi*aQ2 < F(2,1000)  # v <=4pi a/s
assert 4*hi*aQ2 < F(1,100)
assert 4*F(2,1000) < F(1,10)**2
# (1-x)^(-1/2) <= 1+x for 0<=x<=.01 since 1-x-x^2 >=0
assert 1-F(1,100)-F(1,10000)>0
vprime = F(2,1000)*F(100,99)
assert vprime < F(1,2)
assert F(100,99)/(1-vprime)/(1-F(1,10))+F(3,Kmin)<F(6,5)
assert 2*F(6,5) <= 4*F(3,4)
# Put U=Q(W+4)>=8. Then B>=1000U/3; D>=3(B-1)/4
assert F(3,4)*(F(1000,3)-F(1,8)) > 20*4
assert F(1,2)*F(1000*4,3)-F(3,2*Qmin) > 400
assert 20*F(2,5)**9 < F(1,100) # e>5/2
assert 100*4/lo < 12**2
assert 8*lo>25 and F(9,10)*5/2>2
assert Xmin>52**2 and Xmin>4
assert hi*(104+F(16,Qmin)) < 400
assert 2*52**2<80**2
print("PASS: threshold, temperatures, response, localization and reference constants.")

# [v^j] exp(v) L_K(-v) from product, and the Gaussian monomial overlap.
for K in range(41):
    for j in range(41):
        coef = sum(F(comb(K,h),factorial(h)*factorial(j-h))
                   for h in range(min(j,K)+1))
        assert coef == F(comb(K+j,j),factorial(j))
        # [z^K t^(2j)] exp(tz) (z-t)^K
        val = sum(F((-1)**h*comb(K,h),factorial(h))
                  for h in range(K+1) if 2*h==2*j)
        assert val == F((-1)**j*comb(K,j),factorial(j))
print("PASS: 1681 Laguerre coefficient and overlap tests.")

def divisors(n):
    return [i for i in range(1,n+1) if n%i==0]
def mob(n):
    if n==1:
        return 1
    return -sum(mob(d) for d in divisors(n) if d<n)
from functools import lru_cache
mob = lru_cache(None)(mob)
checks = 0
for Q in range(2,65):
    for r in range(Q):
        for j in range(6):
            e = 2*j+1
            raw = sum(F(sum(h*mob(d//h) for h in divisors(gcd(d,r))),d**e)
                      for d in divisors(Q))
            rhs = 0
            for h in divisors(gcd(Q,r)):
                v = F(1,h**(2*j))
                for p in divisors(Q//h):
                    if len(divisors(p))==2:
                        v *= 1-F(1,p**e)
                rhs += v
            assert raw==rhs and rhs>0
            if j: assert F(3,4)<=rhs<=2
            checks += 1
print("PASS:",checks,"Ramanujan moment factorizations through modulus 64.")
