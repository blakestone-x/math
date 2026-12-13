"""Independent book-keeping checks; proof of geometric monotonicity is analytic."""
# Check the affine endpoint expressions for both size/parity cases and
# nonnegative slack increments n-(180k+36), k−6, (h−1)−i, 4−d.
from itertools import product
checks=0
for h in range(3,26):
    k=2*h
    for i,d,extra in product(range(h),range(1,5),range(4)):
        n=180*k+36+extra
        L=(n-1)//2
        b=n-k-i
        u=b+2-d-L
        assert 2*u>177*k+34 and L-u-1<=3*h-1
        assert u-h-1>88*k+16 and L-(u-h-1)-1<=2*k
        assert u>=44*(3*h-1)+16
        checks+=1
    for g in range(h+1):
        if 2*g>h: assert g>=2
        if 2*g>h+1: assert g>=3
for m,f in product(range(1,101),range(5)):
    assert 2*(m+f-1)-f<=4*m
print("two-side integer slack checks",checks,"PASS")
print("productive-pair minima and interior pin arithmetic PASS")
