#!/usr/bin/env python3
"""Exact rational margins for the visibility gate argument."""
from fractions import Fraction as F
root3_lower = F(1732,1000)
root3_upper = F(1734,1000)
D = F(29,28)
p = D**2-1
assert root3_lower**2 < 3 < root3_upper**2
assert (2+root3_lower)/4 > 1/D**2
assert p == F(57,784) < F(1,10)
assert D**2 < 2*(1-p)
assert p-root3_lower/20+F(1,400)<0
assert p-root3_lower+1<0
c0 = root3_lower/2
assert c0-F(1,20)>F(4,5)
assert 2*(c0-F(1,20))*F(4,3)>2
assert F(1,10)/(F(1,10)+root3_lower)<F(1,3)
assert F(1,10)<2-root3_upper
assert 1-p-F(3,4)>F(1,25) and c0+F(1,5)>1
assert p/F(17,10)<F(48,1000)
assert F(867,1000)+F(48,1000)==F(183,200)
assert 1-F(183,200)**2>F(4,25)
assert F(25,4)*p<1-p
assert F(1,4)>F(2,9)
assert F(1,6)-F(13,48)*F(1,10)-F(1,12)*F(1,10)**2>0
print("PASS exact rational guards: strict visibility, singleton, and all terminal types")
