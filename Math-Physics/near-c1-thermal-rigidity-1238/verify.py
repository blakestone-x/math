"""Rational bounds for all s in the given interval, not a modular solver."""
from fractions import Fraction as F
from math import factorial

N0=100
S=F(1,10*N0)             # upper bound for s
U=F(1,100)               # upper bound for u=a/s
pi_lo,pi_hi=3,F(22,7)
assert sum(F(3)**j/factorial(j) for j in range(4))>10 # pi>3>ln 10
assert sum(F(1,factorial(j)) for j in range(8))+F(2,factorial(8))<10 # ln10>1
assert 1000*N0<10**N0   # N*10^(-N) decreasing since 1/N < ln 10
assert 10*N0>=1000       # exp(-pi N) <= a <= u/1000
assert 4*pi_lo*(1-S*S)>11
assert 4*pi_hi*U*(1+S*S/2)<F(1,4)
assert 1-2*U/1000>=F(3,4)
assert 2*F(4,3)*F(4,3)<=4
# (1-4u/1000)(1-2u/1000) >= 1-6u/1000.
lower=11-F(6,1000)*(1+11*U)
assert lower>10
assert 2*pi_lo/(1+U)>=2  # h >= 2u
assert 4/(1-U/1000)**2<=8
assert F(8,1000)<=F(1,100)
assert 2*pi_hi*U<1 and 2*pi_hi/(1-2*pi_hi*U)<=7
# The nonconstant coefficients of the upper product are all positive.
upper=((1+7*U)*(1+U)*(1+U/100)-1)/U
assert upper<9
print("PASS: nonempty interval; relative thermal ratio <= 4; vacuum and theta bounds.")
print("Uniform lower coefficient >=",lower,"> 10; upper <=",upper,"< 9.")
