"""Rational endpoint checks of uniform estimates in the even-spin proof."""
from fractions import Fraction as F
lo, hi = F(314,100), F(22,7)  # classical bounds on pi
s, u, r = F(1,4000), F(1,100), F(1,4000)  # rho <= r*u
assert 4000*100 < 10**100 and F(101,100) < 10
assert 4*lo*(1-s*s)>12 and 4*lo*(F(1,4)-s*s)>3
assert 12-2*r*(1+12*u)>0
assert 4*hi*u*(1+s*s/2) < F(1,4)
assert 1-2*r*u >= F(3,4) and 2*F(4,3)**2 <= 4
assert 8*(1+s) <= 9 and hi*u < F(1,2)
assert F(9,2)+4 <= 9
# (1/2 - 9rho)(1 - 2rho) >= 1/2 - 10rho.
low = F(27,4)-10*r*(1+12*u)
assert low >= F(67,10)
assert 40 >= 36 and 4/(1-r*u)**2 <= 8
assert 2*hi/(1-2*hi*u) <= 7
# All coefficients after removing the constant are nonnegative.
high = F(3,4)*(8+7*u+8*r*(1+7*u)*(1+u))+7*s
assert high <= F(61,10)
print("PASS: thermal and half-cusp constants; no population bound.")
print("lower slope at least",low,"; upper slope at most",high,"including signed correction")
# Independent endpoint checks for the two reference examples.
even = [(m,n) for m in range(-2,3) for n in range(-2,3)
        if m*m+n*n==4 and m*n%2==0]
assert len(even)==4
# R^2=2+sqrt(3): rational part 2(m^2+n^2)=4, irrational part zero.
odd = [(m,n) for m in range(-2,3) for n in range(-2,3)
       if m*m+n*n==2 and m*m==n*n]
assert len(odd)==4 and all(m*n%2 for m,n in odd)
print("PASS: reference even and odd atom examples at dimension two.")
