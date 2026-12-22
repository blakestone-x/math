#!/usr/bin/env python3
"""Exact rational scalar inequalities for the RP^2 alpha=7/4 threshold proof.
No floating-point arithmetic, numerical optimization, or external libraries.
Uses standard bounds 3.14 < pi < 3.142 < 22/7.
All geometric/probabilistic arguments appear in the manuscript.
"""
from fractions import Fraction as F
pi_lo=F(314,100); pi_hi=F(22,7); two_pi=F(637,1000)
a=F(7,4); c=F(1,8); delta0=F(234,10**6); delta=F(79,10**6)
assert 2/pi_lo < two_pi
# Localized majorant
assert F(1,8)*(two_pi/F(998,1000))**14 < delta0
assert 1-F(1,10)**2/6>F(998,1000)
assert two_pi**7*10 < F(82,100)**4
assert F(99,100)**2-F(82,100)>c
assert 1-F(1,5)**2/6>F(99,100)
assert two_pi**7*5 < F(68,100)**4
assert F(9,10)**2-F(68,100)>c
assert F(1414,1000)**2<2
assert 2*F(1414,1000)/F(3142,1000)>F(9,10)
assert (11-pi_hi**2)/(4*pi_hi)>F(8,100)
assert c/2<F(8,100)
assert (1-F(1,2)**2/2+F(1,2)**4/24)**2 < F(8,10)
assert c*F(8,10)*pi_hi/4<F(8,100)
# Effective moment defect and determinant sample
assert delta0/(3*(F(99,100)-delta0))<delta
sd=F(89,10000); K=F(632,10**6)
assert sd**2>delta and delta/c==K
lm=F(3423,10000); Z=F(222,1000)
assert F(1,3)+sd<lm and sd<F(9,1000)
assert 6*(F(1,27)-delta/6-F(9,1000)**3)>Z
assert 3*lm/Z<F(465,100)
assert 6*lm**2/Z<F(317,100)
assert F(175,100)*F(317,100)+F(57,100)*F(465,100)<F(82,10)
J=F(82,10)*K
assert J/F(57,100)<F(91,10000)
assert 2*J/F(57,100)<F(136,1000)**2
assert 1/(1-F(136,1000))<F(116,100)
assert F(929,1000)**2<1-F(136,1000)
assert 2/(1+F(929,1000))**2<F(54,100)
assert lm+F(116,100)*J/F(175,100)<F(35,100)
assert F(35,100)*F(54,100)<F(19,100)
assert F(3,2)*F(116,100)<=F(175,100)
assert 3*F(19,100)==F(57,100)
D0=F(5183,10**6)
assert J<D0
# Polar means
assert F(1733,1000)**2>3 and F(1415,1000)**2>2
assert 2*F(1733,1000)/(1+F(1733,1000))<F(127,100)
V=F(6583,10**6); E=F(15483,10**6); dmass=F(14083,10**6)
l2=F(1624,100000)
assert F(127,100)*D0<V
assert sd+V<=E and sd+D0<=dmass
assert sd+F(1415,1000)*D0<l2
mmin=F(319,1000)
assert F(1,3)-dmass>mmin
assert (F(1,3)-dmass)/(F(1,3)+dmass)>F(918,1000)
assert F(563,1000)**2<F(1,3)-E
assert F(577,1000)**2<F(1,3)
assert F(563,1000)+F(577,1000)>1/F(88,100)
assert F(565,1000)**2<F(1,3)-dmass
assert F(565,1000)+F(577,1000)>1/F(88,100)
assert F(88,100)*(E+l2)<F(28,1000)
assert F(88,100)*(E+dmass)/F(565,1000)<F(47,1000)
assert 1-D0/mmin>F(98,100)
assert D0/mmin<F(128,1000)**2
assert 2*(F(128,1000)+F(47,1000))/F(98,100)<F(358,1000)
assert F(358,1000)+F(35,100)<pi_lo/4
assert 1+F(358,1000)<pi_lo/2
# Whole-support localization
A=F(455,1000); r=F(35,100)
assert two_pi**7<A**4
assert 1-F(6,10)**2/2>a-1
assert F(6,10)*F(114,100)**4>1
assert A*a*(a-1)*F(114,100)<F(75,100)
assert r*F(131,100)**4>1
assert A*a*F(131,100)/(1-r*r/6)<F(112,100)
assert a*two_pi<F(112,100)
err=F(112,100)*F(28,1000)+F(1733,2000)*l2+F(3,8)*V
assert err<F(48,1000)
assert r**7<F(16,100)**4
assert (2/pi_hi)*(r-r**3/6)-A*F(16,100)>3*F(484,10000)
assert F(1414,1000)/pi_hi>F(449,1000)
assert F(1,2)**7<F(298,1000)**4
assert F(449,1000)-F(298,1000)>3*F(484,10000)
assert (2/pi_hi)*F(14,10)>A*a
# Mean collapse and variance-refined intra gain
cross=F(918,1000)/pi_hi*(a-(a-1)*4*r/pi_lo)*(1-r*r/2-2*F(47,1000))
assert cross>F(34,100)
assert 2*V/mmin<F(204,1000)**2
assert r+F(47,1000)+F(204,1000)==F(601,1000)
assert (1-(2*r)**2/24)**7*F(104,100)**4>1
assert F(601,1000)**3<F(684,1000)**4
assert A*F(104,100)*F(684,1000)<F(325,1000)
print("PASS all exact scalar checks for the alpha=7/4 continuum threshold")

