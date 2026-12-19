"""Rational enclosure from the published two-probe bracket."""
from fractions import Fraction as F
lo,hi=map(F,('8.9168636931798','8.9168636931799'))
a,b=map(F,('38.5565393752601','38.5565393752604'))
def nin(C):
    # A0*A1 squared equals 864 C²
    return 9**9*F(27,4)*(864*C*C)**2/4**8
assert all(nin(x)==27**9*(x/4)**4 for x in (lo,hi))
assert a**9<nin(lo)<nin(hi)<b**9
print("38.5565393752601 < correction < 38.5565393752604")
