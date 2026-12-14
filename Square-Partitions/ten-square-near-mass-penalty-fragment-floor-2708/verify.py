#!/usr/bin/env python3
"""Exact constants for the ten-square near-mass penalty and fragment floors."""
from fractions import Fraction as F
from math import comb, isqrt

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

t=F(3,5)
def asin_term(j):
    return F(comb(2*j,j),4**j*(2*j+1))*t**(2*j+1)
al=sum((asin_term(j) for j in range(10)),F(0))
au=al+asin_term(10)/(1-t*t)
assert F(".64350")<al<au<F(".64351")
bl=sqrt_bounds(PI_LO/4+al+t*F(4,5)+t*t)[0]*2
cl=sqrt_bounds(PI_LO/2+al+t*F(4,5))[0]*2
cu=sqrt_bounds(PI_HI/2+au+t*F(4,5))[1]*2
assert cl>F("3.282") and cu-bl<F(".271")
assert bl/(1+sqrt_bounds(F(2))[1])>cu-bl
assert 2*PI_LO>F("2.506")**2
assert sqrt_bounds(2*PI_HI)[1]-sqrt_bounds(PI_LO)[0]<F(".735")

a,tau=F(".1"),F(".0007")
A,M=a+tau,a-tau
AX=F(".318")
assert AX*AX>A
assert cu*AX<F("1.2") and sqrt_bounds(2*PI_HI)[1]*AX<1-A
single=F(".558")
assert PI_LO*M>single**2
l=list(map(F,"0 .558 1.116 1.674 2.232 2.999 3.787 4.575 5.504 6.536".split()))
for s in range(1,10):
    b0=F("2.506")*(s*a-tau)/AX-F(4)*F(".735")*AX
    b6=F("3.282")*(s*a-tau)/AX-F(4)*F(".271")*AX-F("2.4")
    assert l[s]<=max(s*single,b0,b6)
z=[l[s]-l[s-1] for s in range(1,10)]+[F("8.48")-l[-1]]
assert z==sorted(z) and z[-1]==F("1.944")
S=sum(v*v for v in z)
assert S==F("8.782834")
head=(z[-1]/M-single/A)/4
D=F("14.07")
assert D>head and (D-head)**2>F(2,M)*S/(16*M)
assert D*tau<F(".01")
P=F("14.1")
assert P>D
small=PI_LO/(81*P*P)
assert small>F(".000195") and 2*small>F(".000390") and 4*small>tau

print("near-equal prefix envelope: total 8.48, largest 1.944, square sum 8.782834")
print("mass tube radius 0.0007; pressure and profile constant below 14.07; strict penalty 14.1")
print("absolute chamber floors: any >0.000195, one-wall >0.000390, interior >0.0007")
