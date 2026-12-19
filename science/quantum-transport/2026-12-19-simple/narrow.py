"""Rational checks of the two-probe narrow-line exclusions."""
from fractions import Fraction as F

if not __debug__:
    raise RuntimeError("Run with assertions enabled")


def log_bound(x,n=128):
    y=(x-1)/(x+1)
    assert 0<=y<1
    lo=2*sum(y**(2*k+1)/(2*k+1) for k in range(n))
    return lo,lo+2*y**(2*n+1)/((2*n+1)*(1-y*y))


pi=F(22,7)
assert log_bound(F(16))[0]-F(1,2)>F("2.2")
assert F("0.49")*F("2.2")>F(65,64)**2
for v,b in [("1","0.022"),("1.5","0.019"),("2","0.016"),("4","0.010"),("10","0.0048")]:
    v,b=F(v),F(b)
    L=log_bound(v+2)[1]+2*log_bound(F(64))[1]+log_bound(F(4))[1]+F(1,2)
    upper=2*(pi*b*v+b*b*(pi+2*L)**2/4)
    print("v <=",v,"b <=",b,"power <",(int(upper*10**8)+1)/10**8)
    assert upper<F("0.31634")
