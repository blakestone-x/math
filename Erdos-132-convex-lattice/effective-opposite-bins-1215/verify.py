"""Rational and integer margins for the opposite-frame proof."""
from fractions import Fraction as F

def require(condition):
    if not condition: raise ArithmeticError()

n = 10**7650
J = 10000
q = 10**71
h = F(1,10000*J)
require(2**864 < 10**261)
require(max(128,2**64*q**8,2**864*q**104) < n)
require(max(10*J**2,12*J/h) <= q)
require(n>2*J**2+2 and 2*J <= h*n/2)
lower = (J-1)*(F(1,3)-h-8*J*h)
require(lower>3320)
print("lower coefficient:",lower,"> 3320")

theta_upper = F(22,7*36)
require(theta_upper/(1-theta_upper**2/2) < F(1,10))
require(F(99,100)**2*(1+F(1,100)) < 1)
require(F(99,200)-F(2,10)>F(1,10))
arcs = 2*36
pairs = arcs*2//2
boundary = F(arcs*2*J*J,10*J**2)
require(boundary<15)
print("strict slope, vertical margin and boundary: PASS")

require(128*J**2 <= 2396**3 and 2396+4==2400)
good = 2400*J*(2*(F(2,3)+h)/J+F(4*pairs,n))
bad = F(pairs*16*42*J**17,q)
require(good<3210 and bad<49 and 3210+49+15<3320)
print("good < 3210, bad =",bad,"< 49, boundary =",boundary,"< 15")
print("n >= 10^7650: arithmetic PASS")

