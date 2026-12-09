#!/usr/bin/env python3
"""Rational replay: 12 <= v <= 2*sqrt(n), every n >= 1121."""
from fractions import Fraction as Q
from functools import lru_cache
from math import factorial

@lru_cache(None)
def exneg(x, m=22, lower=False):
    assert x >= 0
    a = z = Q(1)
    for k in range(1,m+1):
        a *= x / k
        z += a
    if lower:
        assert x < m+2
        z += a*x/(m+1)/(1-x/(m+2))
    return 1/z

# Compact fractional-lattice envelope. Each closed rectangle is checked
# all at once with upper numerator and lower denominator.
ceiling = Q(0)
for i in range(22,50):
    a,b = Q(i,50),Q(i+1,50)
    for k in range(25):
        c,d = Q(k,50),Q(k+1,50)
        U,D = Q(3,25)*b,Q(0)
        for j in range(-5,6):
            h = max(abs(j-c),abs(j-d))
            x,y = j*j-2*j*c,j*j-2*j*d
            U += (h/a)**2 * exneg(Q(3,10)*min(x,y)/(b*b))
            if h <= 3*a:
                D += Q(499,500)*exneg(Q(27,40)*max(x,y)/(a*a),22,True)
        assert D > 0 and U < 3*D
        ceiling=max(ceiling,U/D)
print("rectangle count", 28*25,
      "normalized second-moment upper millionths", (ceiling*10**6).__ceil__())

def e_trunc(x, m=30):
    return sum((x**i/factorial(i) for i in range(m+1)),Q(0))

# Outer tilt tails and the large lattice-width Poisson estimates.
assert 2*exneg(Q(15,2)-Q(3,40)/Q(11,25)**2)*(
    25/Q(11,25)+Q(25,3)+Q(10,9)+Q(2,27)) < Q(119,1000)
assert (1121**3/Q(11,25)**3)*exneg(Q(2*1121),96) < Q(1,1000)
assert Q(44,7)/Q(3,5)**3 < Q(27,5)**2
assert 2*61*exneg(Q(30),96)/(1-4*exneg(Q(90),96)) < Q(1,10000)
assert Q(27,5)*Q(10001,10000) < Q(541,100)
assert Q(157,25)/Q(27,20) > Q(21568,10000)**2
assert (Q(21568,10000)*(1-2*exneg(Q(14),96)/(1-exneg(Q(42),96)))
        -2*exneg(Q(243,40),32)*(1+Q(20,81))) > Q(43,20)
assert (Q(541,100)/(1-Q(3,40))+Q(3,25))/(Q(499,500)*Q(43,20)) < 3
assert (Q(1001,1000)*12)*exneg(Q(874,1000)*12-Q(112,100),32) < Q(1,500)

# Small logarithm comparisons used in the continuous v-bounds.
assert e_trunc(Q(7,2)) > 33
assert e_trunc(Q(11,10)) > 3
assert e_trunc(Q(191,50)) > 1+Q(400,9)
assert e_trunc(Q(282,100)) > Q(335,20)
def e_upper(x,m=32):
    return 1/exneg(x,m,True)
assert e_upper(Q(9,2)) < Q(1121,12)
assert e_upper(Q(21,5)) < Q(1121,16)
assert e_upper(Q(14,5))**2 < Q(1121,4)
p2 = Q(157,50)**2
assert 1-Q(1,1121)-Q(53,10)/Q(163,10) > Q(2,3)
assert 1-Q(1,1121)-Q(53,10)/Q(226,10) > Q(19,25)
assert Q(11,25)*Q(2,3)*Q(4,5)*p2-Q(27,2)*Q(11,80)>Q(9,20)
assert exneg(Q(9,10))/(1-exneg(Q(9,5))) < Q(1,2)
assert Q(11,25)*Q(2,3)*24*p2/(400+25*p2)-Q(27,4)*Q(191,50)/Q(163,10)**2 > Q(1,100)
for hi,loL in [(16,Q(163,10)),(20,Q(20))]:
    assert Q(11,25)*Q(2,3)*8*p2/(hi**2+9*p2) - Q(27,2)*Q(11,10)/loL**2 > Q(1,100)
assert Q(11,25)*Q(19,25)*Q(4,5)*(Q(1,4)-Q(1,40))-Q(27,4)*Q(191,50)/Q(226,10)**2 > Q(9,1000)
assert 70*exneg(Q(9*1121,1000),48) < Q(1,200)
print("PASS: total positive remote ratio < 101/200 for all 12 <= v <= 2*sqrt(n), n >= 1121")
