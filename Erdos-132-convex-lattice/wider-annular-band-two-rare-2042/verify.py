"""Rational margins of the annular two-rank proof, no numerical trig."""
from fractions import Fraction as F
x=F(4,13)
c=F('.867')
h=F('1.126')
K=F('1.124')
assert c*c>F(3,4)
assert h*h>1+c*x
assert K*K>1+c*x-x*x/16
assert F(3,2)/h-x*x/8 > F('1.32')
for d,L,R in (('1.32','.995','.996'),('2','1.773','1.776')):
    d,L,R=map(F,(d,L,R))
    w=2*(K*d-L)
    assert 0<w and w*w<1-4*d*d/169
    assert 0<L<R<d/h and R*R<d*d-F(3,4)
    print('strict affine-root comparisons at',d,': PASS')
assert 16*(1/x)*(1/x+c)*F(22,7)**2 < 46**2
print('three-gap and 46-ray guards: PASS')
