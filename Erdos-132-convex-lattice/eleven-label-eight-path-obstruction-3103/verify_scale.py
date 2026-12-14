"""Necessary scale and high-record checks for a selected P8. All rationals."""
from fractions import Fraction as F
if not __debug__: raise RuntimeError("Do not disable assertions")
q=F(2,13)
def D_exceeds(x,d):
    return 4*q*q*(1-x*x/4)>max(F(0),d*d-1-q*q)**2
def tau(r):
    return r*(1+r*r/24)
def gamma(r):
    return F("2.828")*r*(1+r*r/12)
assert F("2.828")**2<8 and F("2.828")>2
# Universal six-turn diameter cap.
d=F("1.143")
r=F(".3537")
assert r*r<1-1/d and gamma(r)+6*tau(r)>F(22,7)
assert D_exceeds(F(".69"), d)
# The branch turn is > .69/1.143 > .603. At x=1 first lower rho to .345.
r=F(".345")
assert D_exceeds(F(1),1/(1-r*r))
t=F(".603")
assert F(".69")>t*d and t>tau(r)
assert gamma(r)+4*tau(r)+t+tau(r)**2/t>F(22,7)
print("D0 < 1.143; q < 2/13")
Dmin=1/q+F(".86")
assert F(".866")**2<F(3,4)
assert F(".817")**2<1-2*q-q*q
assert (2+q)/(1+F(".817"))<F("1.19")
assert 1-F(".14")*q>F(".8")*(1+q)
assert F(".4")-1/(F("3.2")*Dmin**2)>F(".39")
assert (F(".69")+1/(F("1.6")*Dmin))**2<F(39,64)
assert 2*F(".859")*(1-F(1)/F("6.5"))>1
print("Envelope seed, high gaps and start quadratic: OK")
