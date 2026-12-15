"""Rational angular and prefix bounds for selected seams (3108)."""
from fractions import Fraction as F
from math import isqrt
if not __debug__:
    raise RuntimeError("Assertions must be enabled.")

def lower_root(x):
    assert x >= 0
    return F(isqrt(x.numerator*10**16//x.denominator),10**8)

def tau(r):
    return r*(1+r*r/24)

def two_psi(r):
    return F("2.828")*r*(1+r*r/12)

def arcsin_lower(u):
    assert 0 <= u < 1
    return u*(1+u*u/6+3*u**4/40+5*u**6/112+35*u**8/1152)

def base(x):
    # Lower D at displacement .1 and span x.
    return lower_root(F("1.01")+F(".2")*lower_root(1-x*x/4))

pi_hi=F(22,7)
assert F("2.828")**2<8
assert 4*two_psi(lower_root(1-1/base(F(1))))>pi_hi
Dcap=F("1.098")
r=lower_root(1-1/Dcap)
assert 3*two_psi(r)+2*tau(r)>pi_hi
assert base(F(".4"))>Dcap

best=[F(4)]*4
for k in range(80,200): # [.400,.405], ..., [.995,1]
    a,b=F(k,200),F(k+1,200)
    d=base(b)
    assert 1<d<Dcap+1
    r=lower_root(1-1/d)
    g,t=two_psi(r),tau(r)
    y=a/Dcap
    assert y>t
    p=d*d-1
    if a*a>=p:
        v=a+p/a
    elif b*b<=p:
        v=b+p/b
    else:
        v=2*lower_root(p)
    w=v/(2*d)
    costs=(3*g+2*t+y, 3*g+y+t*t/y, 2*g+4*t+y,
           2*g+2*t+2*arcsin_lower(w))
    for i,c in enumerate(costs):
        assert c>pi_hi
        best[i]=min(best[i],c)
print("120 closed bins: certified lower bounds in millionths of a radian")
print("outside / pair / triple-end / triple-middle:",*(v*10**6//1 for v in best))

q=F(".1")
Dmin=F("10.86")
assert F(".866")**2 < F(3,4)
assert F(".888")**2 < 1-2*q-q*q
assert (2+q)/(1+F(".888")) < F("1.12")
assert Dmin-1 > F(".8")*Dmin
assert F(".4")-1/(F("3.2")*Dmin**2) > F(".39")
assert (F(".71")+1/(F("1.6")*Dmin))**2 < F(39,64)
print("Envelope seed and high gaps: OK")
