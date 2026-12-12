"""Rational verification of the transfer in Return.pdf. Run both spectral checks first."""
from fractions import Fraction as F

if not __debug__:
    raise RuntimeError("Run with assertions enabled")

I = F(6988475013569032198380242081,575000000000000000000000000)
J = F(4367633130241677691833193979007147191813,25000000000000000000000000000000000000)
L = F(1670126548989,10**12)
U = (J+72)/I**2
eps = F(17,10**6)
osc = F(43,100)
drift = F(29,10**6)
assert 0 < U-L < eps**2 and 0 < I < F('12.2')
assert J/I**2-1 < (osc-eps)**2
assert eps+osc/(500*72)<drift
assert all(abs(((12+d)**2)/2-72)<F(1,500) for d in (F(-1,10000),F(1,10000)))
assert F('0.999875')**2>F('0.99975')
other = U + 2*osc*drift+drift**2 + 72*((F('0.999875')/I+drift/4)**2-1/I**2)
assert other < F('1.670120') < L
print('All omitted t >= 21 have base objective below 1.670120 for |b-72| <= 1/500.')
