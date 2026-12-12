"""Exact rational checks for the near-thirds repair and the translated Y."""
from fractions import Fraction as F
pL,pU=F('3.14159'),F('3.14160')
sL,sU=F('1.73205'),F('1.73206')
assert sL*sL<3<sU*sU
assert F('1.41421')**2<2
assert F(2,3)+pU/6+sU/4<F('1.624')
assert 2/pU-pU/6+sL/4>0
assert F(2,3)-pL/6+sU/4-sL/2<0  # h+1-sqrt(3)/2<1
assert F('.03')<1/(2*pU)
assert 1-F('.03')*pU>F('.9517')**2
assert F('.03')*pL>F('.30699')**2
assert F('.9517')+F('.30699')-1>F('.2586')
assert (2+F('1.41421'))*F('.9517')>F('3.249')
assert 4*F('.9517')>F('3.248') and 2*F('.9517')>F('1.624')
assert pL>F('.03')*F(9,2)**2
print('All rational guards passed for m >= 1/pi.')
