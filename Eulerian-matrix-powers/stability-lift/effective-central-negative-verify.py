#!/usr/bin/env python3
"""Exact rational constants/closed intervals, 0 <= v <= 12, n >= 1121."""
from fractions import Fraction as Q
from math import factorial

def expbounds(x,m=40):
    assert x >= 0 and x < m+2
    a = s = Q(1)
    for k in range(1,m+1):
        a *= x/k
        s += a
    return s,s+a*x/(m+1)/(1-x/(m+2))

def exneg(x,m=40):
    if x < m+2:
        return 1/expbounds(x,m)[0]
    return factorial(m)/x**m

def logsmall(x):
    assert 1 <= x <= 2
    z = (x-1)/(x+1)
    m = 16
    base = sum((2*z**(2*k+1)/(2*k+1) for k in range(m)),Q(0))
    rem = 2*z**(2*m+1)/(2*m+1)/(1-z*z)
    return base,base+rem

def ln_bounds(x):
    assert x >= 1
    k = 0
    while x >= 2:
        k += 1
        x /= 2
    a,b = logsmall(x)
    c,d = logsmall(Q(2))
    return a+k*c, b+k*d

def E(x):
    return expbounds(x)[1]

assert expbounds(Q(32,25))[0] > Q(25,7)
assert ln_bounds(Q(1121)/Q(7,25))[0] > Q(829,100)
assert ln_bounds(Q(1089,12))[1] < Q(451,100)
assert ln_bounds(Q(1089,4))[1] < Q(561,100)
assert ln_bounds(Q(33))[1] < Q(7,2)
assert ln_bounds(1+exneg(Q(1)))[1] < Q(314,1000)
assert exneg(Q(4)) < Q(19,1000) and exneg(Q(12)) < Q(1,1000)
assert Q(1)/Q(501,1000)-Q(1,33) > Q(19,10)
assert Q(1)/Q(3,10)-Q(1,33) > Q(33,10)
assert Q(1)/Q(116,100)/Q(1176,1000)-2/Q(809,100)**2 > Q(7,10)
assert Q(1)/(1-(3+Q(1,2)/Q(19,10))/33)**2 < Q(5,4)
assert Q(1)/(1-(2+Q(1,2)/Q(33,10))/33)**2 < Q(29,25)
assert Q(1001,1000)*4*exneg(Q(901,1000)*4-Q(926,1000)) < Q(7,25)
assert Q(7,25)*E(Q(132,1000)) < Q(8,25)
assert 2*exneg(Q(1868,1000)) < Q(8,25)
assert Q(1001,1000)*Q(8,25)*E(Q(68,100)) < 1-Q(365,1000)
assert Q(1001,1000)*Q(7,25)*E(Q(246,1000)) < 1-Q(64,100)
assert 2*exneg(Q(35,4)-Q(7,80)/Q(19,10)**2)*(
    25/Q(19,10)+Q(50,7)+Q(40,49)+Q(16,343)) < Q(9,1000)
assert 1121**3*exneg(Q(297),96)/Q(19,10)**3 < Q(1,1000)
assert Q(44,7)/Q(7,10)**3 < Q(429,100)**2
assert 2*61*exneg(Q(30),96)/(1-4*exneg(Q(90),96)) < Q(1,10000)
assert Q(429,100)*Q(10001,10000) < Q(43,10)
p = Q(157,50)
assert 2*p/Q(5,4) > Q(2241,1000)**2
assert 2*p/Q(29,25) > Q(2326,1000)**2
F = 1-2*exneg(Q(14))/(1-exneg(Q(42),96))
assert Q(2241,1000)*F-2*exneg(Q(45,8))*(Q(4,15)+Q(10,19)) > Q(223,100)
assert Q(2326,1000)*F-2*exneg(Q(58,25))*(Q(25,58)+Q(10,33)) > Q(217,100)
assert Q(2326,2000)-exneg(Q(58,25))*Q(25,58)-Q(10,33) > Q(81,100)
U = Q(43,10)*E(Q(7,80)/Q(19,10)**2)+Q(1,100)
assert U/(Q(72,100)*Q(223,100)) < 3
assert U/(Q(365,1000)*Q(217,100)+Q(275,1000)*Q(81,100)) < 5
print("analytic tilt envelope constants passed")

lowest=Q(1)
for i in range(2,24):
    a,b=Q(i,2),Q(i+1,2)
    B=max(Q(809,100),a+ln_bounds(1121/a)[0]-Q(1,5))
    mass=1-Q(1,1121)-Q(107,20)/B
    loss=mass*4*a*a/(9*a*a+10)/(1+b*b/(9*p*p))
    gain=Q(9,4)*(5 if a<4 else 3)*ln_bounds(1+b*b/(p*p))[1]/B**2
    gap=loss-gain
    assert gap > Q(9,1000)
    lowest=min(lowest,gap)
print("closed half-unit intervals",22,"loss-minus-gain lower millionths",
      (lowest*10**6).__floor__())
assert Q(107,100)/Q(809,100) < Q(133,1000)
assert 1-Q(1,1121)-5*Q(133,1000) > Q(33,100)
assert Q(33,100)*4/19/(1+Q(1,81)) > Q(9,4)*Q(133,1000)/9
assert Q(10,9)*(Q(1,9)+Q(1,6)) < Q(31,100)
assert 7*exneg(Q(1121,125)) < Q(1,1000)
print("PASS: central negative dominance on every 0 <= v <= 12, every n >= 1121")
