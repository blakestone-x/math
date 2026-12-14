"""Rational isolating intervals for the odd-path diameter cap (3055).
Each row gives h, floor(10^12 cos t), floor(10^8 D_*).
The proof for all h is analytic and does not use this finite table.
"""
from fractions import Fraction as F

if not __debug__:
    raise RuntimeError("Assertions must be enabled.")


def cheb(j, z, second=False):
    """T_j(z) or U_j(z)."""
    a, b = F(1), 2*z if second else z
    for _ in range(j):
        a, b = b, 2*z*b-a
    return a


def f(h, z):
    return cheb(2*h-2, z, True)**2-4*z*(z-cheb(2*h-1, z))


def denom(h, z):
    return cheb(h-1, z, True)*cheb(h-2, z, True)


rows = (
    (2, 840070779091, 141421356),
    (3, 917769770570, 119251098),
    (4, 948575519694, 111381472),
    (5, 964650997543, 107584137),
    (6, 974179180534, 105436891),
    (7, 980305576460, 104096813),
    (8, 984480918486, 103201545),
    (9, 987455181237, 102572659),
    (10, 989649047732, 102113471),
    (11, 991313682639, 101767696),
    (12, 992606674713, 101500686),
    (13, 993631000199, 101290126),
    (14, 994456272236, 101121105),
)
assert [h for h,_,_ in rows] == list(range(2,15))
print("vertices  D_* strictly between")
for h, root, cap in rows:
    a, b = F(root,10**12), F(root+1,10**12)
    x, y = F("3.14")/(2*h+1), F(22,7)/(2*h+2)
    assert 0 < x < 1 and 0 < y < 1
    assert 1-x**2/2+x**4/24 < a
    assert b < 1-y**2/2+y**4/24-y**6/720
    assert f(h, a) < 0 < f(h, b)
    assert 0 < denom(h, a) < denom(h, b)
    assert F(cap,10**8)**2 < 1+2*a/denom(h,b)
    assert 1+2*b/denom(h,a) < F(cap+1,10**8)**2
    print(f"{2*h+1:8}  1.{cap-10**8:08d}  1.{cap+1-10**8:08d}")
