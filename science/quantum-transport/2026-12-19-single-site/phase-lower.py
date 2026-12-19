"""Rational bounds for the shifted periodization constants."""
from fractions import Fraction as F
from math import factorial
z=F('.705')
sin=lambda m:sum((-1)**j*z**(2*j+1)/factorial(2*j+1) for j in range(m))
cos=lambda m:sum((-1)**j*z**(2*j)/factorial(2*j) for j in range(m))
pi=F('3.14159265358')
# Machin, alternating partial sums
at=lambda x,n:sum(F((-1)**j,(2*j+1)*x**(2*j+1)) for j in range(n))
assert pi<16*at(5,10)-4*at(239,5)
h_lo,h_hi=F('.78767094'),F('.78767095')
assert h_lo*h_lo*(F(11,2)-6*sin(10))<1
assert h_hi*h_hi*(F(11,2)-6*sin(11))>1
assert F(11,24)<h_lo*pi*cos(10)/4
B=(pi+z/h_hi)**2/4
print('constant above',float(B))
assert B>F('4.07360')
