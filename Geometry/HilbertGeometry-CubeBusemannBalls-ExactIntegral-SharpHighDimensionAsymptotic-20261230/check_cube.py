"""Exact rational sanity checks for the tangent-box integral and unit threshold."""
from fractions import Fraction as F

def tangent_volume(y):
    c = sorted(1-abs(a) for a in y)
    n=len(c)
    cuts=[F(0)]+c+[F(1)]
    factor=F(1)
    for a in c:
        factor*=2*a
    I=F(0)
    # On [c[k-1],c[k]], k factors are saturated.
    for k in range(n+1):
        l,r=cuts[k:k+2]
        denom=F(1)
        for a in c[k:]:
            denom*=a
        I+=k*(r**(n-k+1)-l**(n-k+1))/((n-k+1)*denom)
    return factor*(1+I)

for N in range(2,25):
    for a in range(N):
        x=F(a,N)
        assert tangent_volume([x])==2*(1-x*x)
        for b in range(a+1):
            y=F(b,N)
            assert tangent_volume([x,y])==2*(1-x)*(2+2*x-x*x-3*y*y)
assert F(7,6)**26 > 27
print("All one- and two-dimensional tangent comparisons pass; unit threshold verified.")
