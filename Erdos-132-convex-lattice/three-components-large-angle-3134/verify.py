"""Exact two-bin scalar inequalities for the angular bound in 3134."""
from fractions import Fraction as Q

assert __debug__, "Run with assertions enabled."


def cos_lo(u):
    assert 0 <= u <= 1
    return 1-u**2/2+u**4/24-u**6/720


def check_scale(d, b, r):
    assert d > 1 and b > 0 and r > 0
    assert cos_lo(b) > 1/d
    assert r*r < 1-1/d


def check_bin(lo, hi, b, r, a):
    assert lo < hi
    check_scale(lo, b, r)
    c = 5*(hi*hi-Q('1.01'))
    assert 0 < c < 1
    assert a > r
    assert (a*hi)**2 < 4*(1-c*c)
    cost = 6*b+a+r*r/a
    assert cost > PI
    print("bin", lo, hi, "pair cost with jumps >", cost)


PI = Q(22, 7)
D0, D1, D2 = Q("1.0877"), Q("1.095"), Q("1.0975")
assert 0 < D0**2-Q("1.01")
assert 100*(D0**2-Q("1.01"))**2 < 3
check_bin(D0, D1, Q(".404"), Q(".283"), Q(".596"))
check_bin(D1, D2, Q(".4195"), Q(".294"), Q(".424"))
assert 8*Q(".404") > PI
print("four directions >", 8*Q(".404"))
b, r = Q(".4246"), Q(".298")
check_scale(D2, b, r)
assert 6*b+2*r > PI
print("upper scale >", 6*b+2*r)
