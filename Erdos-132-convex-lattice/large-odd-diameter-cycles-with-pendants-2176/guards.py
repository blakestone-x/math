"""Supplementary rational guards for 2176; run with Python 3, no packages.

The proof in the Markdown files is analytic except for the cited 2151
local obstruction. This file only checks convenient scalar bounds.
"""
from fractions import Fraction as Q

def sin_upper(x):
    return x - x**3/6 + x**5/120

def cos_lower(x):
    return 1 - x*x/2 + x**4/24 - x**6/720

D = Q(1062, 1000)
half = Q(1, 2)
pi6 = Q(11, 21)  # pi/6 < 11/21
assert 1/(2*cos_lower(Q(22, 91))-1) < D   # pi/13 < 22/91
assert 4 > 3*D**2                           # every spare angle > sigma
assert 13 - 3 - 1 == 9
assert pi6 + 3*(D-1) < Q(71, 100)
assert cos_lower(Q(71, 100)) > Q(2, 3)
print("spare-angle guards: OK")

Y = Q(312, 1000)
R = Q(836, 1000)
assert pi6 + Y < R
assert 4*sin_upper(Y) < Q(123, 100)
assert D**-2 > Q(886, 1000)
assert cos_lower(R) > Q(669, 1000)
assert sin_upper(R) < Q(743, 1000)
assert Q(886, 1000) - Q(743, 1000)**2 > (Q(124, 100)-Q(669, 1000))**2
assert 4*Y > 2*pi6
assert Y + Y**3/3 > Q(322, 1000)
assert Q(1732, 1000)**2 < 3 < Q(1734, 1000)**2
assert 1/Q(322, 1000) - Q(1732, 1000) < Q(1374, 1000)
assert Q(1374, 1000)*(Q(867, 1000)-Q(161, 1000)) < 1
print("far-target and active-second guards: OK")

assert D + D**2 - 1 < Q(6, 5)
assert (D-1)*Q(6, 5) < Q(991, 1000)**2
assert cos_lower(Q(121, 1000)+pi6) > Q(79, 100)
assert 1+half/Q(79, 100)**2 < Q(181, 100)
assert 2*Q(991, 1000)/D > Q(186, 100)
print("symmetric level and one-leaf guards: OK")
