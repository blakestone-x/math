"""Rational envelope checks for the analytic local comparison."""
from fractions import Fraction as F
from math import comb, factorial, isqrt, prod

piL, piH = F(314,100), F(22,7)
K0,N0=10_000,100
ku, qs = F(1,100), F(1,4000)    # upper bounds Ku, Qs
s = qs/2
b=F(2,5)
Bmin=F(3,4)
# Thermal bootstrap: g/y >= N/2, exp(-pi*N/2) < 1/100.
assert 1/(1+piL*N0/2) < F(1,100)
y=F(1,500)
assert 2*y<1 and (2+4*y/100)/(1-F(4,100))<3
assert 2*(y+3)/100<1
assert 1/(1-4*piH*ku) < 2
assert 4*piH/(1-8*piH*ku*s**2) <= 26
assert 4/(1-F(1,100))**2 <= 8
assert F(K0,K0-1) < F(101,100)
assert (1-F(101,400))**(-4)<4  # exp(1.01)
assert 16/(2*(1+b)) > piH
assert ((1+b)/8 < 1 and (1-(1+b)/8)**(-8)<5)
assert 4*isqrt(N0)*(K0-1) > isqrt(K0)  # (K-1)/sqrt(K) increases
assert ku/(4*N0)<=F(1,40000)
assert (1-F(101,100)*b)*K0/(2*piH*s)>2
assert F(101,100)/(1-F(101,100)*b)<F(17,10)
assert 32*ku*qs<=F(1,1000)
assert 80*qs <= F(2,100)
assert 208*qs*s<=F(1,1000)
lower=4*piL-F(21,1000)/Bmin
assert lower>=F(125,10)
a=F(68,10)
assert a/(1-a*ku)<F(74,10)
upper=F(74,10)*(F(3,2)+F(1,1000)/Bmin)+1
assert upper<F(122,10)
print("PASS: thermal, Cauchy, clipping, padding; slope bounds",lower,upper)
# Recurring normalized derivatives of w^(-j-1) and Poisson peak ratios.
tests=0
for k in [1,2,3,7,10,99,100,1000,10000]:
    c=1
    for j in range(10):
        assert c==comb(k+j,j)
        assert c==prod(range(j+1,j+k+1))//factorial(k)
        c=c*(k+j+1)//(j+1)
        tests+=1
    t=F(1)
    for i in range(isqrt(k)):
        t*=F(k-i,k)
        assert t>=1-F((i+1)*i,2*k)>=F(1,2)
        tests+=1
print("PASS:",tests,"normalized derivative and peak-ratio checks.")
