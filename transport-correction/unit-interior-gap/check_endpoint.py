#!/usr/bin/env python3
"""Primary exact outward certificate for the conditional unit-gap endpoint."""
from fractions import Fraction as F
from math import isqrt

N,SCALE=512,10**6
lam=F(1)
b0=F(77984921,50000000)
A0,D0=(2-b0)/8,1+F(5,2)*b0
def ceil_sqrt_grid(q):
    n=isqrt(q.numerator*SCALE*SCALE//q.denominator)+1
    assert F((n-1)**2,SCALE*SCALE)<=q<F(n*n,SCALE*SCALE)
    return F(n,SCALE)
def U2(delta):
    z=delta*delta
    return (A0+D0*z)/(F(1,4)-z)**2
total,previous=F(0),F(0)
for j in range(1,N+1):
    value=U2(F(j,6*N)); assert value>previous; previous=value
    q=ceil_sqrt_grid(value); s=ceil_sqrt_grid(q*q+lam)
    total+=lam/(q+s)
gain=total/(12*N)
assert gain>F(29170513,10**9)
endpoint=-F(2581853,10**6)+gain
assert endpoint>-F(2552682487,10**9)
print("PASS primary: 512 outward bands, lambda=1")
print("gain:",float(gain)); print("endpoint:",float(endpoint))
print("PASS conditional c_* > -2.552682487")
