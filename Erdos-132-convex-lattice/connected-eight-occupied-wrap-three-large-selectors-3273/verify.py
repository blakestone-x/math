#!/usr/bin/env python3
"""Exact rational inequalities for the analytical occupied-wrap bound."""
from fractions import Fraction as F

if not __debug__:
    raise SystemExit("Use Python with assertions enabled")

pi_hi=F(22,7)
rho_cap=F(5,16)
D_cap=1/(1-rho_cap*rho_cap)
assert D_cap==F(256,231)
assert 10*rho_cap+F(2,3)*rho_cap**3==F(19325,6144)>pi_hi

q_floor=F(1,9)
c0_cap=(D_cap-1)/q_floor
turn_floor=F(".408")
assert c0_cap==F(75,77)
assert 4*(1-c0_cap**2)/D_cap**2>turn_floor**2

c0_first=F(".866")
r0=F(".298")
assert 4*c0_first**2<3
D2_floor=1+q_floor**2+2*q_floor*c0_first
assert D2_floor*(1-r0**2)**2>1
def remaining(r):
    return pi_hi-4*r*(1+r**2/6)

assert remaining(r0)<F("1.934")
turn_cap=F(".645")
assert F("1.934")<3*turn_cap
c0_second=F(".933")
assert 1-(D_cap*turn_cap/2)**2>c0_second**2
r1=F(".306")
assert (1+q_floor*c0_second)*(1-r1**2)>1
assert remaining(r1)<F("1.900")

assert 0<r1<turn_floor
one=turn_floor+r1**2/turn_floor
assert 2*turn_floor+2*r1>=2*one
assert 3*one==F("1.9125")>F("1.900")
print("PASS exact angle and occupied-wrap constants")
