"""Exact scale and original record-population guards in the selected h>=3 transfer."""
from fractions import Fraction as F
from math import comb

root2=F('1.414')
root3=F('1.732')
assert root2**2<2 and root3**2<3
assert 3-2*root2==F('.172')
assert F('.96')**2<1-F(1,16) and F('.86')**2<F(3,4)
assert 2*F('.96')/11+F(1,121)>F('.172')
assert 2*F('.86')/11+F(1,121)>F('.16')
assert 8*(F('.4')-F('.4')**3/3)+F('.5')/F('1.1')>F(22,7)
assert F('1.1')**2>1+F('.172')
assert 1+F(1,169)+root3/13>F('1.0673')**2
assert 1-F('.32')**2/2>1/F('1.0673')
assert 10*F('.32')>F(22,7)
assert 21-2==19 and (19+1)//2==10 and 2*9<19
assert 3+10*23>comb(22,2)
print("four- and five-component exact scale, radial lower demand and order-22 original pair count: pass")
