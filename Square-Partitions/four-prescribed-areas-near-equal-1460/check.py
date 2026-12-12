"""Outward rational bounds for the prescribed-area square theorem."""
from fractions import Fraction as F
from math import isqrt

if not __debug__:
    raise RuntimeError("run with assertions enabled")

def lower(x):
    x = F(x)
    q = 10**22
    return F(isqrt(q*q*x.numerator // x.denominator), q)

def upper(x):
    return lower(x) + F(1, 10**22)

def atan_inv(q):
    z = [F((-1)**j, (2*j+1)*q**(2*j+1)) for j in range(20)]
    return sum(z), sum(z[:-1])

# Alternating series and Machin's identity.
a0, a1 = atan_inv(5)
b0, b1 = atan_inv(239)
pi, Pi = 16*a0 - 4*b1, 16*a1 - 4*b0
p, r, R = lower(pi), lower(2), upper(2)
T = (upper(6)-r)/4
C = upper(1+Pi/3-lower(3))
alpha = lower(1/R-F(1,4))
goal = F('1.976')
small, big = F('.21'), F('.27')
m = F('1.995')
assert R+C < goal
assert big*Pi < 1
assert 2*goal/p < F('2.23')
assert 4*(lower(small)+2*lower(big))/3 > m
assert F('.235')*upper(big)/(2*(r-1)) < F('.15')
assert lower(pi*F('.31')) > F('.98')
simple = min(F('.98'), lower(3*pi*small/4))
assert p*(m/2+(lower(F(3,4))-F(1,2))*lower(small)) > goal
assert 3*simple > goal
assert simple + lower(pi*small) + F('.49') > goal
assert p*(m/2+2*(alpha-F(1,2))*lower(small)) > goal
assert alpha > F(1,2) and p/2 > C
assert (lower(3*pi/4)-C)*lower(small) > R*T
for a, b in [(21,25), (23,23), (25,25)]:
    x, y = F(a,100), F(b,100)
    z = (1-x-y)/2
    gap = (F(1,2)-R + (p*alpha-C)*lower(x)
           + (p/2-C)*lower(y) + p*lower(z)/2)
    assert gap > F('.0006')
    print("masses", x, y, z, z, "gap exceeds", int(gap*10**7), "x 10^-7")
print("all scalar guards passed")
