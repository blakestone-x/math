"""Independent elementary rational checks for batch 2069."""
from fractions import Fraction as Q

def sq_between(x, lo, hi):
    assert lo**2 < x < hi**2
A=Q('2.23606'); B=Q('2.23607')
sq_between(5,A,B)
L=Q('1.73205'); H=Q('1.73206')
sq_between(3,L,H)
assert Q('.951')**2<(5+A)/8
assert Q('.965')**2<(2+L)/4
assert (3+B)/2<Q('2.619')
assert 2+H<Q('3.733')
for w,n,r in [(Q('.90'),464,30),(Q('.94'),1871,120)]:
    assert n-1>4*(1+w)*(2*r+w)
    assert n-1>4*(1+w)**2
    assert w < min(Q('.951')-Q('2.619')/(2*r),
                   Q('.965')-Q('3.733')/(2*r))
    print('radial lower threshold',w,n,r)
