from fractions import Fraction
a=Fraction(7,8)
b=2*((1+a)/2)**2-1
c=2*a*a-1
assert 0<c<1 and Fraction(1,2)<b<1
assert b==Fraction(97,128) and c==Fraction(17,32)
v=4*b**3-3*b+c
assert v==Fraction(-735,524288)
print("At d/D=7/8: cos(3 beta)+cos(alpha) =",v)
