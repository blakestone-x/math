"""Exact rational diagnostics for the Airy marginal bounds and product signs."""
from fractions import Fraction as F
from math import factorial
def gamma_sum(r):
    return sum((F((-2)**j, factorial(j))/(j+r) for j in range(8)), F(0))
s1=gamma_sum(F(1,3)); s2=gamma_sum(F(2,3))
assert s1==F(2363941,1141140)>2
assert s2==F(7155073,9032100)>F(79,100)
assert F(5,4)**3<2 and F(19,12)**3<4
assert F(4,3)**3<3 and 2**3<3**2
assert F(19,12)*F(79,100)>F(5,4)
m,p,z,z3=F(5,8),F(24,25),F(2,125),F(1,75)
assert 1-(F(49,200)+F(9,100)+F(1,25))==m
assert 6*z/p<=F(1,10)
assert 24*z/p**2<=F(5,12)
triple=m*m*(m-F(1,10))-z3
quad=m*m*(m-F(5,12))-4*z3
assert triple>0 and quad>0
print("gamma sums:",s1,s2)
print("strict triple / quadruple inner margins:",triple,quad)
print("PASS (rational diagnostics, not a numerical proof of distribution bounds)")
