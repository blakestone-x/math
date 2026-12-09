#!/usr/bin/env python3
"""Exact rational replay for the local two-pole overlap band."""
from fractions import Fraction as Q

def expo_upper(x):
    if x >= 0:
        assert x < 1
        return 1 / (1-x)
    a = b = Q(1)
    for i in range(1, 97):
        a *= -x / i
        b += a
    return 1 / b

q, B = expo_upper(Q(-7)), expo_upper(Q(-15))
assert 2*B*(16*q/(1-q)+8*q/(1-q)**2+q*(1+q)/(1-q)**3) < Q(9,10**7)
assert 1121**3 * expo_upper(Q(-18*1121)) < Q(1,10**7)
for d in [-Q(1,2), Q(1,2)]:
    l = z = R = Q(0)
    for m in range(1,5):
        u = Q(m)-Q(1,2)+d
        dl = -3*(Q(m)-Q(1,2)-d) + Q(3,500)
        dz = -3*u/(1+u/16) + Q(3,100)
        l += dl
        z += dz
        R += (m*m-Q(13,20)) * (expo_upper(l)+expo_upper(z))
    assert max(l,z) <= -15 and max(dl,dz) <= -7
    R = (R + Q(1,10**6)) / Q(9999,10000)
    assert R < Q(13,20)
    print("offset", d, "variance-test upper millionths", (R*10**6).__ceil__())

# A truncated series verifies log 3 < 11/10 without transcendental arithmetic.
x = Q(11,10)
assert sum((x**k/Q(__import__('math').factorial(k)) for k in range(9)), Q(0)) > 3
assert Q(99,250)*Q(4,5)*Q(1,4)*9 - Q(117,40)*Q(11,80) > Q(31,100)
assert expo_upper(-Q(31,100)*8)/(1-expo_upper(-Q(31,100)*16)) < Q(9,100)
assert Q(99,250)*(Q(1,4)-(Q(22,7)/Q(569,10))**2)*Q(4,5) > Q(7,100)
assert Q(117,40)*Q(71,10)/1121 < Q(2,100)
assert Q(70)*expo_upper(-Q(1121,20)) < Q(1,100)
print("PASS: remote pole sum < 1/10 throughout the lower selection band, n >= 1121")
