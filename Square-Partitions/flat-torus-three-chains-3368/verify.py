"""Rational enclosures for the standard-chain multiplicity proof (no floats)."""
from fractions import Fraction as F


def atan_bounds(z):
    # Here 0 <= z <= 1/5. Odd/even partial sums bracket atan z.
    assert 0 <= z <= F(1, 5)
    a = sum(((-1)**j * z**(2*j+1)/(2*j+1) for j in range(14)), F())
    return a, a + z**29/29


al, ah = atan_bounds(F(1, 5))
bl, bh = atan_bounds(F(1, 239))
p, P = 16*al-4*bh, 16*ah-4*bl  # Machin identity
s, R = F("1.7320508075688772"), F("1.7320508075688773")
assert s*s < 3 < R*R
assert P/3 < F("1.05") and P/6 > F("0.5")
assert 0 < p/3-R/2 < P/3-s/2 < F("0.182")
assert 0 < (P/3-s/4)*F(2,3) < F("0.41")


def M(angle_lo, angle_hi, q, Q):
    # M(v) = ((1+tan(v)^2) v - tan(v))/(2 tan(v)^2).
    assert 0 < q <= Q
    lo = (1+q*q)*angle_lo-Q
    hi = (1+Q*Q)*angle_hi-q
    assert lo > 0
    return lo/(2*Q*Q), hi/(2*q*q)


def segments(x, y):
    z = 1-y
    u, U = (2*y-1)/(R+2*y*z/x), (2*y-1)/(s+2*y*z/x)
    d, D = atan_bounds(u)[0], atan_bounds(U)[1]
    plus = M(p/6+d, P/6+D, (1+s*u)/(R-u), (1+R*U)/(s-U))
    minus = M(p/6-D, P/6-d, (1-R*U)/(R+U), (1-s*u)/(s+u))
    return plus, minus, M(d, D, u, U)


def certify(y, x0, x1, sign):
    z = 1-y
    (a0, A0), (b0, B0), (d0, D0) = segments(x0, y)
    (a1, A1), (b1, B1), (d1, D1) = segments(x1, y)
    assert x0+y*y*A0+z*z*B0 < F("3.19999")
    assert x1+y*y*a1+z*z*b1 > F("3.20001")
    # M(beta + delta) and M(delta) increase, M(beta - delta) decreases.
    lo = (2*y-1)*x0+y*y*a0-z*z*B0-2*x1*x1*D1
    hi = (2*y-1)*x1+y*y*A1-z*z*b1-2*x0*x0*d0
    if sign < 0:
        assert hi < -F("0.001")
    else:
        assert lo > F("0.001")
    print("y =", y, "sum brackets and uniform signed gap: PASS")


certify(F("0.55"), F("3.10640"), F("3.10645"), -1)
certify(F("0.65"), F("3.08239"), F("3.08243"), 1)
