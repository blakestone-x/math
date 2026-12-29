"""Exact radial polynomial cutoff moment and elementary rational bound checks."""
from fractions import Fraction as F
from math import comb
checks=0
for k in range(1,301):
    # g(r)=(1-r^2)^2, Delta g=-4k +4(k+2)r².
    mass=sum(F((-1)**j*comb(4,j),k+2*j) for j in range(5))
    lap=F(16*k*k,k)-F(32*k*(k+2),k+2)+F(16*(k+2)**2,k+4)
    assert lap/mass==F(k*(k+2)*(k+6)*(k+8),6)
    checks+=1
for j in range(1001):
    t=F(j,2000)
    assert 1/(1-t)**2<=1+6*t
print('Exact radial ball cutoff identities:',checks)
print('Exact elementary chord comparisons:',1001)
