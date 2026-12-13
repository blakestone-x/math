"""Uniform scalar comparisons for the bisector obstruction. No point search."""
from fractions import Fraction as F
def t(x):return F(str(x))
def cosmin(x):return 1-x*x/2
def sincmin(x):return 1-x*x/6
# z bounds 1/(r b^2). Angles / b in all upper guards.
z=F(1,100000)
assert F(2,80)+F(1,16)==t(.0875)
def check_asin(x,u):
    assert x>0 and x*x<u*u*(1-x*x)
check_asin(t(.0875),t(.09))
assert 2*z+t(.45)/8<t(.057)<1-t(.64)**2
assert t(1.005)**2*(1-t(.09)**2)>1
assert t(.091)**2*(1-t(.09)**2)>t(.09)**2
assert t(1.005)*t(.45)+2*t(.091)<t(.64)
print("broad interval and label spacing PASS")
assert 1-F(4,100**2)>(t(.999)*(1+2*z))**2
assert t(1.01)**2*(1-F(1,200**2))>1
check_asin(F(2,100)+F(1,200),t(.026))
assert cosmin(t(.052))>t(.9)
assert t(.026)+t(.0101)<t(.037)
assert 2*(1+z)<t(2.01)*cosmin(t(.026))
assert t(2.01)*t(.127)+t(2.01)**2/160<t(.45)
assert 100-t(2.01)>80 and t(.01)+t(2.01)*z<F(1,8)
assert t(.026)+2*t(.037)<1
print("fork comparison and reverse candidate PASS")
assert 90*sincmin(45*z)>89
assert 2*z+(1+2*z)*t(.08)<t(.081)
assert 89-t(2.01)>80 and t(.081)+t(2.01)*z<F(1,8)
assert cosmin(t(.116))>t(.9)
assert t(.999)*100>90 and t(.988)*100>90
assert 90*z<t(.010) and t(.027)-t(.0101)>t(.016)
assert t(.064)+t(.0101)<t(.08)
assert t(.016)*sincmin(t(.008))>t(.015)
assert t(.015)**2>z*t(4.01)**2
assert 16*(1+z)<t(4.01)**2
print("sector, first/last steps and two segment guards PASS")
assert 2_599_999*t(.74)/(6*F(22,7))>100_002
assert 2_599_999*t(.009)/(6*F(22,7))>501
assert 2*z+t(.009)*(1+2*z)<t(.01)
assert 249*t(.74)*sincmin(249*t(.74)*z/2)>100*(1+2*z)
print("optional center population and three-site lift PASS")
