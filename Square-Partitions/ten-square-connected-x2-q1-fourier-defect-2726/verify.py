#!/usr/bin/env python3
"""Exact reflected Fourier-defect debit for the connected-label (x,q)=(2,1) row."""
from fractions import Fraction as F
from math import isqrt

def atan(x,n):
    return sum(((-1)**j*x**(2*j+1)/F(2*j+1) for j in range(n)),F(0))
PI_LO,PI_HI=F("3.141592653589"),F("3.141592653590")
assert (PI_LO < 16*atan(F(1,5),12)-4*atan(F(1,239),11)
        < 16*atan(F(1,5),11)-4*atan(F(1,239),12) < PI_HI)
R=10**12
def sqrt_bounds(x):
    k=isqrt(x.numerator*R**2//x.denominator)
    L,U=F(k,R),F(k+1,R)
    assert L*L<=x<U*U
    return L,U


a=F(1,10); K=F("10.07")
p0,p1=sqrt_bounds(PI_LO*a)[0],sqrt_bounds(PI_HI*a)[1]
o0,o1=sqrt_bounds(2*PI_LO*a)[0],sqrt_bounds(2*PI_HI*a)[1]
i0,i1=sqrt_bounds(4*PI_LO*a)[0],sqrt_bounds(4*PI_HI*a)[1]
base=4*p0+3*o0+i0+2*(p0+o0)
gap=F("8.46")-base
assert base>F("8.4473202707") and 0<gap<F(".01268")
new={}
for name,n,f,P_hi in [("owner",1,4,p1),("wall",1,2,o1),("interior",3,1,i1)]:
    t=n*f*(2*PI_LO/3-2)/(K*f*(P_hi+gap)+2*PI_HI)
    assert 0<t<2
    d0=t/2-t*t/8
    assert 0<d0<1
    new[name]=sqrt_bounds(4*PI_LO*a/(f*(1-d0)))[0]
    print(name, f"{new[name].numerator}/{new[name].denominator}")
total=2*new["owner"]+3*new["wall"]+new["interior"]+2*p0+2*(p0+o0)
assert total>F("8.46041452")>F("8.46")
# The separate connected-label exclusions x>=3, and x=2 twice at one corner.
assert 4*p0+6*o0+3*p0>F("8.46")
p_sqrt3_lo=sqrt_bounds(3*PI_LO*a)[0]
assert 4*p0+6*o0+p0+p_sqrt3_lo>F("8.46")
assert 6*p0+4*o0+2*i0>F("8.46")
print("2L > 8.46041452: x=2,q=1 impossible with connected labels")
