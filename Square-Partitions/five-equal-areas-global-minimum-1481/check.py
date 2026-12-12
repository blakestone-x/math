"""Rational endpoint checks for the weighted perimeter and the repair."""
from fractions import Fraction as F
from math import isqrt

if not __debug__:
    raise RuntimeError("enable assertions")

def lo(x):
    x = F(x)
    q = 10**24
    a = F(isqrt(q*q*x.numerator // x.denominator),q)
    assert a*a <= x < (a+F(1,q))**2
    return a

def hi(x):
    return lo(x) + F(1,10**24)

def atan_inv(k):
    terms = [F((-1)**j,(2*j+1)*k**(2*j+1)) for j in range(20)]
    return sum(terms), sum(terms[:-1])

a,b = atan_inv(5)
c,d = atan_inv(239)
pi,Pi = 16*a-4*d,16*b-4*c
assert F("3.14159") < pi < Pi < F("3.14160")
z,Z = 1-hi(3)+pi/3,1-lo(3)+Pi/3
C = lo(z)
M = 2+2*hi(Z/5)
assert M < F("2.5022")
print("M < 2.5022")
# Half-plane, quadrant, nesting and deficit.
w = 2*lo(2*pi/3+lo(3)/4)
W = 2*hi(2*Pi/3+hi(3)/4)
c = 2*lo(5*pi/12+lo(3)/4+F(1,4))
assert c < 2*hi(5*Pi/12+hi(3)/4+F(1,4)) < w
v,D = F(".2"),F(".055")
assert W*hi(v) < F("1.5")
assert W < 2*lo(pi)
assert (1-hi(2)/2)*lo(pi) > W-c
assert lo(2)*(1-v) > 1
h = lo(v-D)+lo(D)-hi(v)
assert h > 0
assert (4*c+w)*lo(v)+w*h > F("7.0059") > 2*F("2.5022")+2
print("weighted floor at delta = .055 exceeds 7.0059")
# Forest bounds, linear guard 2.503 stronger than M.
cut = F("2.503")
assert pi*(2*v-D)>1
assert Pi*(v+D)<1
p = lo(pi*v)
q = lo(pi*(v-D))
assert 4*q > cut and 3*q+F(1,2)>cut
assert q+lo(2)+2*C*lo(v-D)>cut
assert (2+lo(2))*p + lo(2)*q + 2*q > 2*cut
for x in [F(0), D]:
    t = lo(pi*(v-x))
    s = lo(pi*x)/4
    assert 1+p+t+s > cut
    assert t+(2*p+1+lo(2)*t)/2+s > cut
print("all half-plane, nesting, volume and forest guards passed")
