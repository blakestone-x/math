"""Exact rational inequalities for the two-pass same-row projection (3042)."""
from fractions import Fraction as F

if not __debug__:
    raise RuntimeError("Assertions must be enabled.")


def cos_lower(x):
    assert 0 < x < 1
    return 1-x**2/2+x**4/24-x**6/720


lo, hi = F(16, 15), F("1.143")
w, r = F(".162"), F("1.732")
tau, psi = F(".3555"), F(".5055")
assert cos_lower(tau) > (hi+1)/(2*hi)
assert cos_lower(psi) > 1/hi
assert 6*tau+2*psi > F(22, 7)
assert cos_lower(F(".355")) > 1/lo
assert r*r < 3 and w*w+r*w > hi**2-1
c = F(".98")
assert (w/(2*lo))**2+c*c < 1
print("1.143 diameter cap; .355 wrap half-angle floor; .162 shift cap; .98 cosine floor")

# If both row gaps are <= w, L bounds the adjacent odd-span sums.
# All bounds in this file are exact rational numbers.
def bounds(L):
    return r*lo/(2*(lo+L/(2*c))), r/(2*(hi+L/(2*c)))


z, t = bounds(F(2))
assert z > F(".44") and t > F(".40")
angle = (F(22, 7)-2*F(".355")-F(".40")-F(1, 15))/2
assert angle < F(".984")
assert cos_lower(F(".984")) > F(".55")
assert cos_lower(F(".584")) > F(".83")
L = (1-F(".83")*F(".44"))/F(".55")
assert L < F("1.16")
print("first pass z>.44, t>.40; endpoint weights >.55, middle >.83; sums <1.16")
z, _ = bounds(F("1.16"))
assert z > F(".55")
lower = F(".55")*(2*F(".55")+F(".83"))
assert lower > 1
print("second pass z>.55; closing chord >", lower)
