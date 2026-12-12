"""Exact scalar guards for the three-region square proof."""
from fractions import Fraction as F
from math import isqrt

if not __debug__:
    raise RuntimeError("run with assertions enabled")

def lo(x):
    x = F(x)
    q = 10**24
    return F(isqrt(q*q*x.numerator // x.denominator), q)

def hi(x):
    return lo(x) + F(1,10**24)

def arctan_inv(k):
    t = [F((-1)**j, (2*j+1)*k**(2*j+1)) for j in range(20)]
    return sum(t), sum(t[:-1])

# Alternating-series brackets and Machin's identity.
a, b = arctan_inv(5)
c, d = arctan_inv(239)
pi, Pi = 16*a-4*d, 16*b-4*c
lower = F(2,3)+pi/6+lo(3)/4
upper = F(2,3)+Pi/6+hi(3)/4
assert F("1.623278144157") < lower < upper < F("1.623278144158") < F("1.624")
assert F(2,3)-Pi/6+lo(3)/4 > 0
assert F(2,3)-pi/6-hi(3)/4 < 0
assert 3 < pi < Pi < 6
z = F(1,40)
assert 2+lo(6*pi)/3 > F("3.248")
p = lo(pi*(F(1,3)-z))
assert Pi*(F(1,3)-z) < 1
assert p > F(".98")
assert p+lo(pi*z)-1 > F(".248")
assert 4*p > F("3.248")
assert (2+lo(2))*p > F("3.248")
assert lo(pi*z)/3 > F(3,2)*z
# Exact maximum of (1+2d)(.812-d).
assert F(".812")+F(".624")**2/8 < F(".861") < 1
assert F(4,3)*F(".624")**2 < 1
print("1.623278144157 < internal length < 1.623278144158 at the candidate")
print("all scalar guards passed")
