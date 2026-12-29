from fractions import Fraction as F
from math import factorial
for n in range(2,31):
 d=n-1
 def beta(k): return F(factorial(k)*factorial(d),factorial(k+d+1))
 assert 3*beta(2)/beta(0)==F(6,(n+1)*(n+2))
assert F(9,4)*(1-F(2,3)+F(1,5))==F(6,5)
print("29 exact conical roof moment ratios; normalized interval second moment 6/5")
