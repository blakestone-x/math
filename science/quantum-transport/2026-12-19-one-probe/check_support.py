"""Test every sign combination of the affine support reduction and thermal derivative order."""
from fractions import Fraction as Q
from itertools import product
from check_one import price

if not __debug__:
    raise RuntimeError("Enable assertions")

grid = [Q(j,2) for j in range(-6,7)]
checks = 0
thermal = 0
for a,s in product(grid, repeat=2):
    p0 = price(a,s,Q(0))[1]
    p1 = price(a,s,Q(1))[1]
    if p0 is not None:
        normalized_derivative = [0,p1-p0,-1]
        beta = [0,s,1]
        for i,j in product(range(3),repeat=2):
            assert (beta[i]-beta[j])*(normalized_derivative[i]-normalized_derivative[j]) <= 0
        thermal += 1

    for h,L in product([-3,2],[-2,3]):
        # x_H=0, x_A=a+s y, x_C=y after subtracting the hot logit.
        # Cold-mode price h(1-y/L).
        swap_inputs = h*L < 0
        scale = -L if swap_inputs else L
        intercept = a/scale
        slope = 1-s if swap_inputs else s
        for t in grid:
            y = t*L
            w = price(intercept,slope,t)[1]
            if w is None:
                assert a == 0 and (s<0 or s>1)
                continue
            assigned = [0,a+s*y,y]
            if y*h*(1-t)>0:
                assigned[0],assigned[2] = assigned[2],assigned[0]
            prices = [0,h*w,h*(1-t)]
            for i,j in product(range(3),repeat=2):
                assert (assigned[i]-assigned[j])*(prices[i]-prices[j]) <= 0
            checks += 1
print("PASS",checks,"signed affine support cases and",thermal,"thermal price derivatives")
