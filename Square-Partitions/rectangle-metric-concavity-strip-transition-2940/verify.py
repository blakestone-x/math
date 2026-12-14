#!/usr/bin/env python3
from fractions import Fraction as F
from math import isqrt

S = 10**18

def sqrt_band(q):
    assert q >= 0
    k = isqrt(q.numerator*S*S//q.denominator)
    return F(k,S),F(k+1,S)

def atan_band(q,n):
    p = sum((-1)**i*q**(2*i+1)/(2*i+1) for i in range(n))
    t = p + (-1)**n*q**(2*n+1)/(2*n+1)
    return min(p,t),max(p,t)

a,b = atan_band(F(1,5),24)
c,d = atan_band(F(1,239),12)
pl,pu = 16*a-4*d,16*b-4*c
sl,su = sqrt_band(F(3))
gl,gu = pl/6+sl/4,pu/6+su/4
assert F(1,2)<gl<=gu<1
assert F(52169,10000)<5*(2-gu)<=5*(2-gl)<F(52170,10000)
print("ten equal labels: curved-pair lower expression in (5.2169, 5.2170)")

al,au = sqrt_band(F(697))
xl,xu = (29-au)/8,(29-al)/8
assert 0<xl<=xu<F(1,2)
yl,yu = sqrt_band(xl*(9-xl))[0],sqrt_band(xu*(9-xu))[1]
assert F(226678,10000)<20*(1-xu)*yl<=20*(1-xl)*yu<F(226679,10000)
print("ten equal labels: directional upper expression in (22.6678, 22.6679)")
