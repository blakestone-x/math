#!/usr/bin/env python3
from fractions import Fraction as F
from math import isqrt

S = 10**20

def sqrt_band(q):
    assert q >= 0
    j = isqrt(q.numerator*S*S//q.denominator)
    return F(j,S), F(j+1,S)

def atan_band(x,n):
    p = sum((-1)**j*x**(2*j+1)/(2*j+1) for j in range(n))
    r = p + (-1)**n*x**(2*n+1)/(2*n+1)
    return min(p,r),max(p,r)

a,b = atan_band(F(1,5),26)
c,d = atan_band(F(1,239),12)
p0,p1 = 16*a-4*d,16*b-4*c
r0,r1 = sqrt_band(F(3))
s0,s1 = sqrt_band(F(2))
assert p0>3
g0,g1=p0/6+r0/4,p1/6+r1/4
assert F(2,3)<g0<=g1<F(957,1000)
assert g1-r0/2<F(2,3) and 1-g0<F(1,3)
cl,cu=F(86,1000),F(87,1000)
assert cl<2*(1-g1)<=2*(1-g0)<cu
v0,v1=F(3,2)*(2-g1),F(3,2)*(2-g0)
assert F(156508278,10**8)<v0<=v1<F(156508279,10**8)
assert 1<v0<=v1<min(F(30,19),r0)
print("onset and curved competitor domain: pass")

for z in (F(19,10),F(3)):
    N=(2+cu*cu)*z+16/z-8*cl
    assert N<12<8*r0
    U=1-(1+cl)*z/4
    V=2-(cl+r0/2)*z+(2+cu*cu)*z*z/8
    assert 0<V and U<F(77,50) and V<(F(77,50)-U)**2
assert F(5,4)>cu*r1
assert F(77,50)<p0/2
print("all-aspect-prefix N <= 1 and strict one-triple pressure cap: pass")

C2=p0*(9+4*s0)/12
assert C2>F(19,10)**2 and C2*F(11,10)>4
assert F(11,15)+g1<F(17,10)

d0,d1=4*p0/9-1/r0,4*p1/9-1/r1
assert 0<d0<=d1<F(83,100)
assert 4*p0/(3*r1)-1>F(7,5)
assert F(1,3)/F(83,100)>F(63,100)**2
assert F(9,20)/F(83,100)>F(73,100)**2
assert F(9,10)+g1<F(1857,1000)
assert 1+F(7,5)*F(63,100)>F(1857,1000)
assert 1+F(7,5)*F(73,100)>2
print("both two-wall Y patterns lose: pass")

l0,l1=F(2,3)+g0,F(2,3)+g1
assert F(162327814,10**8)<l0<=l1<F(162327815,10**8)
assert F(973980345,10**8)<r0*(4+l0)<=r1*(4+l1)<F(973980346,10**8)
print("unit square L in (1.62327814, 1.62327815); Cox units in (9.73980345, 9.73980346)")
