"""Rational enclosures for scalar inequalities; no proof depends on sampled curves."""
from fractions import Fraction as F
from math import isqrt

if not __debug__:
    raise RuntimeError("run with assertions enabled")

Q = 10**30

def root(x):
    x = F(x)
    m = isqrt(x.numerator * Q**2 // x.denominator)
    lo, hi = F(m, Q), F(m + 1, Q)
    assert lo**2 <= x < hi**2
    return lo, hi

def atan_inv(q):
    # alternating bounds for atan(1/q)
    terms = [F((-1)**j, (2*j+1)*q**(2*j+1)) for j in range(24)]
    return sum(terms), sum(terms[:-1])

# Machin: pi/4 = 4 atan(1/5) - atan(1/239).
a, b = atan_inv(5)
c, d = atan_inv(239)
pi, Pi = 16*a - 4*d, 16*b - 4*c
assert F("3.14159") < pi < Pi < F("3.14160")
r2, R2 = root(2)
r3, R3 = root(3)
r6, R6 = root(6)
t, T = (r6-R2)/4, (R6-r2)/4
# theta=pi/12, t=sin(theta), cos(theta)-t=sqrt(2)/2.
# C^2=4 t K = 4 theta - 2 sqrt(2)t = 1+pi/3-sqrt(3).
c0, C = root(1+pi/3-R3)[0], root(1+Pi/3-r3)[1]
lo, hi = r2+c0, R2+C
assert F("1.97559288478150") < lo < hi < F("1.97559288478151")
assert F("7.95118576956300") < 4+2*lo < 4+2*hi < F("7.95118576956301")
assert T / c0 < F(1,2)
assert 2*T < 1/R2
p, P = root(pi)[0]/2, root(Pi)[1]/2
assert (2*p-C)*root(F(".11"))[0] > R2*T
assert 2*F("1.976")/(2*p) - 2 < F(".23")
assert 2*root(F(".124"))[0]+root(F(".002"))[0]-F(1,2) > F(".23")
def hlower(x):
    return root(F(1,4)-x)[0]+root(x)[0]-F(1,2)
assert hlower(F(".125"))+hlower(F(".001")) > F(".23")
assert F(".37")*pi > 1
assert C/(F(1,2)+root(F(".12"))[0]) < F(".68")
assert root(pi*F(".13"))[0]/4 > F(".68")*F(".13")
for delta in (F(0), F(".13")):
    # q <= p_true - B(delta); S is rounded down.
    q = root(pi*(F(1,4)-delta))[0]
    S = root(pi*delta)[0]/4
    rows = [F(3,2)*p+q, 3*q, F(1,2)*(p+1+3*q),
            p+r2*(p+q)/2, (1+2*p+r2*q)/2]
    targets = (["2"]*5 if not delta else ["2.103","2.001","2.023","2.106","1.980"])
    assert all(z+S > F(w) for z,w in zip(rows,targets))
    print("endpoint", delta, "all five lower bounds exceed", *targets)
print("L* in (1.97559288478150, 1.97559288478151)")
print("4+2L* in (7.95118576956300, 7.95118576956301)")
print("all scalar checks passed")
