"""Rational constants in the central-square peak lemma."""
from fractions import Fraction as F
from math import factorial

assert 1+F(1,30)+F(4,90)*F(1,12)==F(28,27)
assert F(3,7)*F(27,28)==F(81,196)
a=F(81,196)
s=F(384,1000)
assert a*F(5,96)<F(21,400)
bound=a*(s+F(5,96))-F(21,400)
assert bound==F(100131,784000)>F(1277,10000)
assert a*(s+F(5,96))-F(1,16)>F(117,1000)
r=F(1263,1000)
assert sum(r**j/factorial(j) for j in range(9))**2>F(25,2)
gap=r/6-F(1,8)+F(1,100)+F(1,32)+F(1,5000)
assert gap==F(12695,100000)
assert gap+F(5,10000)<bound
assert max(gap,F(1,16))+F(5,10000)<s
print("Central-square average constant 0.384 passed all rational inequalities.")
