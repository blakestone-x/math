from fractions import Fraction as F
from math import factorial

def cos_lo(x):
    return sum((-1)**k*x**(2*k)/factorial(2*k) for k in range(4))
assert cos_lo(F('.719'))>F(3,4)
assert F('.255')**2<F(7,107)
x=F('.487')
assert x-x**3/6>F(50,107)
assert 2*x-F('.255')==F('.719')
D,q=F(107,100),F(1,13)
assert (D**2-1+q*q)/(2*D*q)<F('.917')<1-F('.4')**2/2
assert F(22,21)-F('.8')<F('.719')
assert F('1.7321')**2>3 and F('1.932')**2>2+F('1.7321')
assert all(r-2<=4+(r-2)//2 for r in range(6,11))
print('short cones, both endpoint gates, and allowed-rank constants: exact')
print('high-D entire original retained range 6..10: exact')
