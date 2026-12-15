#!/usr/bin/env python3
"""Evaluate the conservative original vacancy/mark/arm budget exactly."""
from fractions import Fraction as Q
assert Q(433,500)-Q(51,1250)>Q(4,5) and Q(5,8)<Q(2,3)
# With f+b+w<=h-2, use f+3b+2w<=3(h-2).
assert 26-2*8-2*5<=0    # all h>=5, c>=0
assert 26-2*8-2*4-2<=0  # h=4 and an actual cut gives c>=2
residual=set()
for n in (25,26):
    for R in range(8,n+1):
        for B in range(1,4):
            for b in range(B):
                for f in range(B-b):
                    v=n-2*R-20+6+f+3*b
                    if v>0: residual.add((n,R,4,B,0,b,0,f,v))
assert residual=={(25,8,4,3,0,2,0,0,1),(26,8,4,3,0,2,0,0,2)}
print("PASS local circle scale and exact conservative defect budget")
