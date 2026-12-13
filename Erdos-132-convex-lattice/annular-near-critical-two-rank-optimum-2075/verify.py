"""Exact scalar margins for the near-critical projection proof."""
from fractions import Fraction as F
from math import factorial

# Angles between 0 and 90 degrees; elementary decimal enclosure of pi.
def poly(j,a,k):
    return sum((-1)**l*j**(2*l+a)/factorial(2*l+a) for l in range(k+1))
def cs(angle,upper=False):
    return poly(angle*F(314159 if upper else 314160,18000000),0,6 if upper else 5)
def sn(angle,upper=False):
    return poly(angle*F(314160 if upper else 314159,18000000),1,6 if upper else 5)
w=F(955,1000)
a=F(16,10)
b=F(17,10)
assert 1-1/(4*b*b)>w*w
p=F(103,128)
assert p==1-1/(2*a*a) and p>a/2 and 2*p*p>1
assert 4*p*p*(1-p*p)>w*w
assert cs(31)>b/2 and cs(37,True)<a/2
assert sn(17,True)<1/(2*b) and sn(19)>1/(2*a)
assert a*sn(62)>w
assert sn(73)>w and cs(17)>w
assert a*cs(52)>w
assert cs(19)>F(945,1000) and sn(1)>F(1,100)
assert cs(19)+a*sn(1)>w
assert a*cs(22)>w
assert sn(F(1,2))>F(1,200)
assert a*sn(52)>1
print('angle and projection inequalities PASS')
