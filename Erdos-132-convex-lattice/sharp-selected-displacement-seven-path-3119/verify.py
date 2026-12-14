"""Rational comparisons for the selected seven-path theorem. No numerical package."""
from fractions import Fraction as F
from math import isqrt

if not __debug__:
    raise RuntimeError("Assertions must be enabled.")

def sqrt_lo(x):
    assert x >= 0
    return F(isqrt((x.numerator*10**32)//x.denominator),10**16)

def sqrt_hi(x):
    return sqrt_lo(x)+F(1,10**16)

def sin_lo(x):
    assert 0 <= x <= 1
    return x-x**3/6

def sin_hi(x):
    return sin_lo(x)+x**5/120

def cos_lo(x):
    assert 0 <= x <= 1
    return 1-x*x/2

def cos_hi(x):
    return cos_lo(x)+x**4/24

def poly(z):
    return (16*z**4-12*z**2+1)**2-4*z*(z-(16*z**5-20*z**3+5*z))

def d2(z):
    return 1+1/(4*z*z-1)

l=F("0.917769770570")
u=F("0.917769770571")
assert cos_hi(F("3.14")/7)<l<u<cos_hi(F(22,7)/8)-(F(22,7)/8)**6/720
assert poly(l)<0<poly(u)
dl,du=sqrt_lo(d2(u)),sqrt_hi(d2(l))
assert F("1.19251098") < dl < du < F("1.19251099")
xlo,xhi=1/(2*u),1/(2*l)
qlo=sqrt_lo(dl*dl-xhi*xhi/4)-sqrt_hi(1-xlo*xlo/4)
qhi=sqrt_hi(du*du-xlo*xlo/4)-sqrt_lo(1-xhi*xhi/4)
assert F(".19879851123") < qlo < qhi < F(".19879851125")
print("D*: (1.19251098, 1.19251099); q*: (.19879851123, .19879851125)")
assert 1/(4*l*l-1)<F(".43")
assert cos_hi(F(".41"))<l
assert 1/(4*l*l-1)/(2*dl)<sin_lo(F(".18"))
assert sin_hi(F(".225"))<xlo/(2*du)<xhi/(2*dl)<sin_lo(F(".235"))
assert cos_lo(F(".4"))>(dl+1)/(2*dl)
klo,khi=2*l-1/(2*l),2*u-1/(2*u)
clo,chi=2*l-1/l,2*u-1/u
Rlo=(klo+clo)/(1/klo+chi)
Rhi=(khi+chi)/(1/khi+clo)
assert F(4,3) < Rlo < Rhi < F("1.35")
fylo=(sqrt_lo((4*dl*l)**2-1)-sqrt_hi(1-l*l)/l)/2
assert F("1.9") < fylo
print("Reference turns and supporting slope: OK")
low=F("1.17")
high=F("1.2")
K=F("2.85")
L=F("2.5")
assert low**2 < 1+qlo**2 + F("1.73")*qlo and F("1.73")**2<3
assert 2*low*sin_lo(F(".45"))>1
assert 2/(low*sqrt_lo(low*low-1)) < K
assert 2/(low*(low*low-1)*F("1.9")) < L
assert 2*low**2*sqrt_lo(1-((low+1)/(2*low))**2)>1
assert 3*F(".36")+2*F(".47")-4*F(".4")<F(".45")
assert K+4<17
assert K+2*L/F(4,3)<=F("6.6")
assert F(".82")+F(".25")*F(".9")+F("6.6")*F(".03")<F("1.25")
assert sin_hi(F(".625"))<F(".73")*cos_lo(F(".625"))
assert 2*sin_hi(F(".45"))<cos_lo(F(".45"))
assert F(".5")-F(".25")*F(".73")/2>F(".4")
assert 1/low+F("6.6")*F(".73")/2<F("3.3")
assert F("1.35")*K+3*L+F(2,3)*F("8.25")<17
assert 1/(2*low)<F(".43")
assert (1+(1-F(".2")**2)/high**2)/(F(".2")*F(".43"))>19
print("Turn growth < 17 versus required growth > 19: OK")
