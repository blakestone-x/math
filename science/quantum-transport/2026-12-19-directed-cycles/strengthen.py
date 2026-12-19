"""Exact verification of optional revised cycle lower bounds."""
from fractions import Fraction as Q
from math import isqrt

if not __debug__:
    raise RuntimeError("Enable assertions.")
s = Q(isqrt(2*10**40),2*10**20)
rho = 2*s-1
for M,r,target in [(1,Q(2,125),'2.08789'),(2,Q(397,20000),'2.108485'),
                   (10,Q(1157,50000),'2.125748'),(None,Q(11721,500000),'2.12729953')]:
    assert 0<=r<=Q(1,40)
    factor = 1-1/(1+2*rho*M)**2 if M else Q(1)
    lower = 2-12*r*r+8*r**3+2*rho**2*(s+r)**3*factor
    assert lower>Q(target)
    print(M,r,target,float(lower))
