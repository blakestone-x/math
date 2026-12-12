"""Rational bounds beyond 1252 and independent finite response tests."""
from fractions import Fraction as F
from math import comb, factorial, gcd, prod

K, N, Q = 10000, 100, 2
piL, piH = F(314,100), F(22,7)
ku, q2s = F(1,100), F(1,2000)
s = q2s/Q**2
assert (2*ku+F(1,8))/K < 2*Q**2*N  # h < g after dividing by s
z=F(786,1000)
assert piH*(K+1)/(4*K) < z
assert F(8,3)*z*(1+F(1,K+1))/4<1 and 1-z>F(21,100)
y=4*q2s
assert (2+4*y/100)/(1-F(4,100)) < 3
assert 2*(y+3)/100<1  # P(1/y) <= L + (1+L)
err = F(42,1000)
assert 80*q2s+208*q2s*s/K<err and err*ku<F(1,1000)
loss = F(1001,5000)
assert F(209,1000)>loss
slope = 4*piL - err/Q/F(3,4) - loss
assert slope>F(123,10)
print("PASS: h, alternating series, thermal bounds, Q-uniform absorption; slope", slope)

def mob(n):
    if n==1: return 1
    return -sum(mob(k) for k in range(1,n) if n%k==0)
def phi(n):
    return sum(gcd(k,n)==1 for k in range(n))
tests=0
for q in range(2,65):
    ds=[d for d in range(1,q+1) if q%d==0]
    C=sum(F(phi(d),d) for d in ds)
    for r in range(q):
        c=[sum(h*mob(d//h) for h in ds if d%h==0 and r%h==0) for d in ds]
        assert all(abs(u)<=phi(d) for d,u in zip(ds,c))
        A,B=[sum(F(u,d**j) for d,u in zip(ds,c)) for j in (1,3)]
        assert F(1,q)<=A<=C and F(3,4)<=B<=min(C,2)
        assert min(1,A/B)>=F(1,2*q)
        if r==0: assert A==C and A>=B
        tests+=1
print("PASS:", tests, "residue and common-cutoff checks.")

# Gamma-average moments vs derivatives vs product with Laguerre polynomial:
# [v^j] e^{-v} L_k(v) = (-1)^j sum_i binom(k,i)/(i!(j-i)!).
tests=0
for k in [1,2,3,10,100,10000]:
    for j in range(21):
        gamma=F(prod(range(k+1,k+j+1)),factorial(j)**2)
        derivative=F(comb(k+j,j),factorial(j))
        laguerre=sum(F(comb(k,i),factorial(i)*factorial(j-i))
                     for i in range(min(k,j)+1))
        assert gamma==derivative==laguerre
        tests+=1
print("PASS:",tests,"gamma, normalized derivative and Laguerre coefficients.")
