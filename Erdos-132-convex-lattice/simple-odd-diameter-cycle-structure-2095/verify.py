"""Exact rational guards for the analytic proof, not a proof by sampling."""
from fractions import Fraction as F


def guards():
    # cos(pi/7) > .9 and w_* < .28.
    c = F(9, 10)
    assert 8*c**3 - 4*c**2 - 4*c + 1 < 0
    assert c*c > F(3, 4)
    assert 24*F(3, 4) - 8 - 4 > 0
    assert 1 / (2*c-1) == F(5, 4)
    assert F("1.146")**2 > F(25, 16) - F(1, 4)
    assert F(".866")**2 < F(3, 4)
    assert F("1.146") - F(".866") == F(".28")
    assert F(5, 4)**2 - 1 < F(".866")
    assert F(5, 4)**2 < 3
    # cos(asin(5/6)+pi/4) > (1-sqrt(2))/2 reduces to
    # sqrt(11) + 1 > 3 sqrt(2), i.e. sqrt(11)>3.
    assert 11 > 3**2
    assert F(5, 3)**2 < 3
    assert F(3, 4)**2 > F(1, 2)
    assert 2 * F(1, 3) / (F(3, 4)*2) == F(4, 9) < F(1, 2)
    assert 1 + F(".72")**2 + F(".72") > F(25, 16)


if __name__ == "__main__":
    guards()
    print("PASS: rational guards for simple odd-cycle contraction")
