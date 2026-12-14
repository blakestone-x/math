"""Rational bounds used by the proofs; the curvature argument is analytic."""
from fractions import Fraction as F

pi_lo,pi_hi = F(157,50),F(22,7)
sqrt3_lo,sqrt3_hi = F(433,250),F(1733,1000)
assert sqrt3_lo**2 < 3 < sqrt3_hi**2
g_lo=pi_lo/6+sqrt3_lo/4
g_hi=pi_hi/6+sqrt3_hi/4
mu_lo=pi_lo/3-sqrt3_hi/2
mu_hi=pi_hi/3-sqrt3_lo/2
assert 0 < mu_lo < mu_hi < F(19,100)
assert pi_hi*mu_hi < g_lo*g_lo
assert pi_lo/3>1
assert F(9,10)<g_lo<g_hi<1
S=F(6,25)
assert (S+g_hi)**2<2*pi_lo*S  # between equal-pair quarter/Y roots
assert S<F(2,3)<2-g_hi and g_hi<2-g_hi
assert mu_hi/2<g_lo and 2-g_lo<1+mu_lo/2
print('equal-pair root, chart endpoint comparisons, and widths: exact PASS')
