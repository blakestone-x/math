"""Rational verification of estimates in binary_threshold.md."""
from fractions import Fraction as F
from math import factorial

def trig(x,offset,n):
    return sum((-1)**k*x**(2*k+offset)/factorial(2*k+offset) for k in range(n+1))

lo,hi=F('0.73908'),F('0.73909')
assert trig(lo,0,7)>lo and trig(hi,0,8)<hi
tlo,thi=F('.32638'),F('.32640')
assert tlo<1-trig(hi,1,8) and thi>1-trig(lo,1,7)
assert F('.441')<tlo/hi and thi/lo<F('.442')
assert F('.673')<1-thi and 1-tlo<F('.674') and (2-thi)*lo/2>F('.618')
def b(k):
    return (k-tlo)*hi**(k-1)/factorial(k)
def tail(j):
    # b(k+1)/b(k) <= hi/(k-thi) < .1 once k>=16.
    return sum(b(k) for k in range(j,16))+b(16)*10/9
for j,t in ((1,'1.612'),(3,'.319'),(4,'.076'),(5,'.014'),(6,'.002')):
    assert tail(j)<F(t)
gamma=F('.30')
assert hi/(6-thi)<gamma
c=b(5)*(1/gamma+1/gamma**2)
# Ratio for l->l+1 bounded at l=1 since both factors decrease.
ratio=b(9)/b(5)/gamma**4
assert c<F('.168') and ratio<F('.024') and c/(1-ratio)<F('.173')
print('All numerical inequalities verified with exact fractions.')
