"""Reproduce the scalar bounds in 2184 with rational arithmetic.

Not a standalone proof: the geometry and the interval proof referenced
through 2176 remain necessary. Run with Python 3, no packages.
"""
from fractions import Fraction as F

def c(x):
    return 1 - x**2/2 + x**4/24 - x**6/720
def s(x):
    return x - x**3/6 + x**5/120

pi = F(355, 113)  # upper bound
D = F("1.0732")
sig = D-1
d = 2-D            # lower bound
m = F(".074")      # upper bound
assert 1/(2*c(pi/12)-1) < D and D*D-1 < F(".152")
assert 4 > 3*D**2
assert 11 - 3 - 1 == 7
assert 3*(F("3.5") - F("2.9"))**2 > 1
assert pi/6 + F("2.9")*sig < F(".74")
assert c(F(".74")) > F(".73") and F("2.9")*F(".73") > 2
assert pi/6 + F(".312") < F(".836")
assert 4*s(F(".312")) < F("1.23")
assert c(F(".836")) > F(".669") and s(F(".836")) < F(".743")
assert D**-2 > F(".868")
assert F(".868") - F(".743")**2 > (F("1.23") - F(".669"))**2
print("split, angular and far-target constants: OK")

assert c(pi/24)>F(".991") and 1-D*sig/4 > F(".990")**2
assert sig/F(".990")<m
assert 2-13*m/4==F("1.7595")
assert F(".990")+F("1.7595")/2 > F("1.86")
assert D+D*D-1 < F("1.226") and sig*F("1.226")< F(".990")**2
assert c(5*pi/24)>F(".79")
assert 1+1/(2*F(".79")**2) < F("1.81")
assert 2*F(".991")/D>F("1.84")
assert F(".99")**2 - 1 + d*d > F(".9")**2
assert 4*d*d>2*D**2
print("symmetric level, midpoint and alignment: OK")

assert 9*m/8<F(".084")
assert (1-m)**2-D**2/4>F(".75")**2
assert 1-D**2/4>F(".84")**2
assert F(".084")**2+(2/F("1.59"))**2<F("1.27")**2
assert F("1.7595")**2>3
assert F("10.52")>2*F("7.5325")*m
assert (2-17*m/4)**2 - F("1.8")**2*(1-2*m+13*m*m/4) == \
       F(".76")-F("10.52")*m+F("7.5325")*m*m > 0
assert 5*m/(8*(1-m))<F(".05")
assert 1-F(".9")**2 < (F(".486")-F(".05"))**2
assert F(".028")*(1-m)**2>9*m*m/4
print("approximate cap, inheritance and .486 separation: OK")

assert 3*d*d>(D+m)**2
assert d-m>F(".852")
assert pi/18 < F(".175")
assert 2*F(".852")**2*(1-F(".175"))>D*D
assert m/(2*F(".852"))<F(".044")
assert 2*F(1,45)>F(".044")    # sin(4 deg) via chord bound
print("witness and hull angles: OK")
