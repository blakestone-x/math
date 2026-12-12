"""Exact scalar guards for the five-piece interior-face theorem."""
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
Z, ZZ = 1-hi(3)+pi/3, 1-lo(3)+Pi/3
C, CC = lo(Z), hi(ZZ)
M, MM = 2+2*lo(Z/5), 2+2*hi(ZZ/5)
assert F("2.502112930427") < M < MM < F("2.502112930428") < F("2.503")
assert (hi(3)-1)*hi(1/(5*Z)) < 1
assert F("14.5385") < lo(5)*(4+M) < hi(5)*(4+MM) < F("14.5395")
print("2.502112930427 < M < 2.502112930428")
D, U, V = F(".016"), F(".1"), F(".2")
E, W = F(".035"), F(".165")
cap = F("5.006")
def r(t):
    return lo(pi*t)
p, P, q = r(V), hi(Pi*V), r(W)
assert lo(2)*(1-V) > 1
assert lo(F(1,2)) > hi(2)-1
assert Pi*F(".251")<1
for x in (D,U):
    baseline = 4*p+2*r(V-x)+r(x)
    assert baseline > F("4.852")
    assert baseline+(lo(2)-1)*r(x) > cap
assert P+F(".154") < 1
assert 2*r(V-D)+r(D) > 2*P
assert (lo(2)-1)*p > cap-6*p
assert r(V-E)+r(E)-P > cap-6*p
assert 2*q > cap-5*p
assert 2*r(V-D)+r(D)/2 > 2*P
assert 2*C*lo(V-D)+r(D)/4 > 2*CC*hi(V)
print("deficit, repair and both endpoint savings guards passed")
assert 7*q > cap
assert 2*p+(2+2*lo(2))*q > cap
assert 2*p+1+(2+lo(2))*q > cap
assert lo(2)+2*C*lo(W)+r(V-D) > cap/2
assert 3*p+q+lo(2)+C*(lo(W)+F(1,2)) > cap
assert pi*F(".4") > 1
assert 7*p > cap
assert 2*p+1 > cap/2
assert p+(3+lo(2))*p/2 > cap/2
print("all component, corner, branching and forest guards passed")
