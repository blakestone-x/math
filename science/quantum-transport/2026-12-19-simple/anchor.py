"""Rational lower comparisons for the anchor pressure in anchor.md."""
from fractions import Fraction as F
from math import isqrt

if not __debug__:
    raise RuntimeError("Run with assertions enabled")

S=10**30


def sqrt_hi(x):
    return F(isqrt(x.numerator*S*S//x.denominator)+1,S)


def exp_hi(x):
    assert 0<=x<=4
    term=F(1)
    out=term
    for k in range(1,40):
        term*=x/k
        out+=term
    return out+2*term*x/40


def phi_lo(x,r):
    # exp(atanh(2/(1+sqrt(3.98004)))) = sqrt((1+u)/(1-u))
    u=F(2)/(1+F(isqrt(99501*S*S//25000),S))
    z=sqrt_hi((1+u)/(1-u))*(r+sqrt_hi(1+r*r))
    # phi=4z(exp(x)-1)/((z-1)(z exp(x)-1)).
    # It decreases in z=exp(h), increases in exp(x).
    e=exp_hi(x)
    term=F(1)
    e0=term
    for k in range(1,40):
        term*=x/k
        e0+=term
    return 4*z*(e0-1)/((z-1)*(z*e-1))


def check(v,c,r):
    lo=(phi_lo(c/2,r)+phi_lo(v-c,r))/v
    assert lo>F("1.41")
    print("bias",v,"c/v",c/v,"r",r,"Delta/v >",int(lo*10**8)/10**8)


for v,x0,x1 in [("1.5","0","1"),("2","0","0.96"),("2.5","0.08","0.91"),
                 ("3","0.19","0.85"),("3.5","0.34","0.76")]:
    for x in [x0,x1]:
        check(F(v),F(v)*F(x),F(0))
for v,r in [("1","0.36"),("1.5","0.28"),("2","0.20"),("2.5","0.14"),("3","0.08"),("3.5","0.02")]:
    check(F(v),F(v)/2,F(r))

assert F("1.520926")/(2*F("2.41")) < F("0.31555")
print("power below 0.31555 in all rows")
