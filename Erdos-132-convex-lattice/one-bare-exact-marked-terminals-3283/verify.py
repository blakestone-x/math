#!/usr/bin/env python3
"""Check the rational margins of the exact marked-flank argument."""
from fractions import Fraction as Q

D = Q(29, 28)
p = D**2-1
gamma = Q(19, 20)
delta = gamma*p
assert Q(1732, 1000)**2 < 3
assert (2+Q(1732, 1000))/4 > 1/D**2
assert p == Q(57, 784) and delta < Q(7, 100)
assert Q(93, 100) > gamma**2
assert D**2 < 2*Q(93, 100)
assert gamma*(D+1) < 3-D
assert 4*(1-delta)-3*gamma**2 > 1
assert 1-delta-3*gamma**2/4 > Q(1, 4)
c = (D+1)*(1-D*gamma)
assert c == Q(513, 15680) and c > Q(9,50)**2
assert (Q(9,50)+Q(7,100)/Q(9,50))/2 < Q(1,2)
assert Q(1,6)-Q(13,48)*Q(1,10)-Q(1,12)*Q(1,10)**2 > 0
assert Q(1,5)*2 > Q(1,6)
assert Q(1,2)-(p+delta)/18 > Q(19,39)
print("PASS exact rational guards: scale, marked terminals, star angles, and occupied singleton")
