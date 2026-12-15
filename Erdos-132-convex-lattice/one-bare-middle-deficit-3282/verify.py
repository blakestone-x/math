#!/usr/bin/env python3
"""Exact rational guards, independent of the geometric source lemmas."""
from fractions import Fraction as Q

# Six induced diameter edges give D <= sec(pi/12).
assert Q(17,10)**2 < 3
assert (2 + Q(17,10))/4 > Q(25,26)**2
upper_D = Q(26,25)
upper_delta = Q(4,5)*(upper_D**2 - 1)
assert upper_delta < Q(1,15)
assert upper_D**2 < 2*Q(14,15)
assert Q(4,5)*(upper_D+1) < 3-upper_D

C = (upper_D+1)*(1-Q(4,5)*upper_D)
assert C == Q(1071,3125) > Q(1,15)
K = Q(47,40)
assert Q(15,56) < 1 - 1/K**2
t = Q(29,100)
assert C/K > t and t**2 > Q(2,25)
assert 4-2*Q(1,15)-1-Q(1,15)**2/Q(2,25) > Q(14,5)
# On t in [29/100, 1], (14/5)t > t^2 + (1/15)^2.
assert (Q(14,5)-1)*t > Q(1,15)**2
assert 4*t - (t+Q(1,15))**2 > 1
assert K*(1-C) < 1

gamma = Q(83,100)
assert gamma*Q(39,361) < 1-Q(19,20)**2
assert Q(433,250)**2 < 3
assert 1-gamma-20*gamma*Q(433,250)/19 < 0
assert 1-20*gamma/361 > 0
assert Q(433,250)*(1-20*gamma/361)-2*gamma+(1-gamma)/19 == Q(1177,902500)

print("PASS exact rational guards: induced matching, cut scale, terminal columns, and circle arcs")
