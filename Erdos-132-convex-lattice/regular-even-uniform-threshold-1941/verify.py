"""Auxiliary exact arithmetic checks; the proof is analytic."""
from fractions import Fraction as F
z=F(1,100)
assert F(22,7)/316<z
t=F(1,2)+F(13,100)*z*z
assert F(28,10)/(1-(F(28,10)*z)**2/2)<F(281,100)
assert F(281,100)/(1-t)<F(599,100)<6-6**3*z*z/6
assert F(26,100)*z+t<F(51,100)
assert 2*(1-t)*(1-z*z/6)>F(99,100)
assert 1999*44+16==87972<100000
for k in (316,100000):
    h=k//2
    assert len(range(3,h-3))==h-6
    assert 2*3>=6 and 2*(h-4+1)==k-6
print("angle, bin count, and overlap-budget auxiliary arithmetic: PASS")
