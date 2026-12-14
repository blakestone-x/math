"""Exact scalar checks for the P9 displacement and radial precheck."""
from fractions import Fraction as F

q, Dcap = F(2, 17), F("1.11381473")
def exceeds(x, dsq):
    # At displacement q and normalized span x, D_0^2 > dsq.
    return 4*q*q*(1-x*x/4) > max(F(0), dsq-1-q*q)**2

assert exceeds(F(".53"), Dcap**2)
assert F("2.828")**2 < 8
assert F("4.898")**2 < 24
assert F("5.656")**2 < 32
assert F("6.928")**2 < 48
print("x_hi  rho_lower  t_lower  two costs strictly above")
for lo, hi, low, tl, gate1, gate2 in (
        (530, 600, 318, 475, 3188, 3160),
        (600, 750, 314, 538, 3216, 3162),
        (750, 1000, 306, 673, 3282, 3189)):
    r, t = F(low,1000), F(tl,1000)
    assert exceeds(F(hi,1000), (1-r*r)**(-2))
    assert F(lo,1000) > t*Dcap
    tau, gamma = r*(1+r*r/24), F("2.828")*r*(1+r*r/12)
    assert t > tau
    assert gamma + F("5.656")*tau + t > F(gate1,1000) > F(22,7)
    assert gamma + F("4.898")*tau + t + tau*tau/t > F(gate2,1000) > F(22,7)
    print(*(str(F(n,1000)) for n in (hi,low,tl,gate1,gate2)))

Dmin = F("8.5") + F(".86")
assert F(".86")**2 < F(3,4)
assert F(".866")**2 < 1-2*q-q*q
assert (2+q)/(1+F(".866")) < F("1.14")
assert 1-F(".14")*q > F(".8")*(1+q)
assert F(".4")-1/(F("3.2")*Dmin**2) > F(".39")
assert (F(".71")+1/(F("1.6")*Dmin))**2 < F(39,64)
assert 2*F(".859")*(1-1/F("8.5"))>1
print("scale, high gaps and branch-start monotonicity: OK")
