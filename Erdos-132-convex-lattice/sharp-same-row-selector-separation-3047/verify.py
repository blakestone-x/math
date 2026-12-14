"""Rational checks for sharp same-row separation (3047)."""
from fractions import Fraction as F

if not __debug__:
    raise RuntimeError("Assertions must be enabled.")


def sin_upper(x):
    assert 0 <= x <= F("1.15")
    return x - x**3/6 + x**5/120


def sin_lower(x):
    return sin_upper(x) - x**7/5040


def cos_lower(x):
    assert 0 <= x <= F("1.15")
    return 1 - x**2/2 + x**4/24 - x**6/720


lo, mid, hi = map(F, ("1", "1.11", "1.194"))
r = F("1.732")
assert 0 < r*r < 3

# All longer windows. Use the classical bounds 3.14 < pi < 22/7.
pi_lo, pi_hi = F("3.14"), F(22,7)
c_lo, c_hi = 4/pi_hi**2, 4/pi_lo**2
b_lo, b_hi = 10/F(2)-6*c_hi, 10/r-6*c_lo
assert b_lo > 1
# W/p and (W-1)/p are maximal at p=12; combine c terms before rounding.
assert c_hi/2 + 5/(6*r) < F(".684")
assert F(".684") - F(1,12) < F(".601")
x0, x1 = F(".8"), F("1.15")
for x in (x0,x1):
    assert 2*sin_lower(x) > 1+F(".601")*x**2
assert (1+b_hi)*sin_lower(x1) > b_hi+c_hi*x1**2
# At pi/2 the second concave excess equals 0 exactly.
print("p >= 12: the two concave exclusions force x < 4/5")

C, Y = F(".72"), F(".95")
assert C**2 + ((1+F(".601")*x0**2)/2)**2 < 1
assert F(".684") == C*Y and x0*Y < 1
assert pi_hi/3 < 1/Y and F(".601")/C < Y
assert 6*r > pi_hi**2
print("p >= 12: .72 projection; y < .95; turn lower bound exceeds upper")

# Jensen (p=6): T >= 10 asin(sqrt(6*(D-1)/D)/5), whereas T <= 2 asin(1/D).
v = F(".19747")
assert (5*v)**2 < 6*(hi-1)/hi
assert 10*(v + v**3/6) > F("1.986")
assert hi*sin_lower(F(".993")) > 1
print("Jensen and closing chord: D < 1.194")

A, B = F("5.69"), F("5.11")
rows = (
    ("1", "1.11", "1.155", "5.775", "1.048", "1.657", "1.048", ".865"),
    ("1.11", "1.194", "1.137", "5.46", "1.62", "2.015", ".904", ".899"),
)
rows = [tuple(map(F, row)) for row in rows]
assert [(a,b) for a,b,*_ in rows] == [(lo,mid), (mid,hi)]

for a,b,W,Q,F_a,M,R,c in rows:
    # w <= W*sigma by the quadratic for w and sigma >= a-1.
    assert W > 1 and (W**2-1)*(a-1) + r*W > 2
    assert (3+2/a)*W <= Q
    d = min(b, 1+1/Q)
    assert a < d <= b
    # On [a,d] the increasing cap for T is convex in u=(D-1)/D.
    # The cap minus sqrt(8u) is also convex, hence checked at both ends.
    for x,U in ((a,F_a), (d,M)):
        assert 2*x*sin_lower(U/2) > 1+Q*(x-1)
        assert U <= M
        assert U <= R or (U-R)**2 < 8*(x-1)/x
    assert 0 < c < cos_lower(R/2)
    # S <= Q*sigma/c implies the endpoint-bearing sweep is < M-2c/Q.
    half = (M - 2*c/Q)/2
    C = W*(3 + max(1, 2*sin_upper(half)))
    assert C < B and C/c < A
    print(f"D in [{a},{b}]: H < {B} sigma, S < {A} sigma")

# For S in (0,A*sigma] the bound S + 6*D*sigma/S decreases with S.
assert A*A*(hi-1) < 6*hi
for D in (lo,hi):
    x = 3/A + A*(D-1)/(2*D)
    margin = 2*D*sin_lower(x) - 1 - B*(D-1)
    assert margin > F(".004")
    print(f"concave endpoint D={D}: strict closing excess > 1/250")
