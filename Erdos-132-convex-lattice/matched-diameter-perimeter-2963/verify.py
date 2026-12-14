#!/usr/bin/env python3
"""Rational guards for matched-diameter width and support-perimeter estimates."""
from fractions import Fraction as Q
from math import isqrt
import sys

if not __debug__ or len(sys.argv) != 1:
    raise SystemExit("run python3 -IB verify.py without optimization or arguments")

def atan(x, n):
    return sum((-1)**k*x**(2*k+1)/(2*k+1) for k in range(n))

# Machin's formula and strictly alternating brackets.
lo, hi = Q(314159, 100000), Q(314160, 100000)
assert lo < 16*atan(Q(1,5), 8) - 4*atan(Q(1,239), 3)
assert hi > 16*atan(Q(1,5), 9) - 4*atan(Q(1,239), 2)

# w upper tests use p = w^2 + sqrt(3)*w.
assert Q(1732,1000)**2 < 3 < Q(1734,1000)**2
assert Q(2,1)/Q(1732,1000) < Q(7,6)
assert Q(4,3)**2-1 < Q(371,1000)**2+Q(1732,1000)*Q(371,1000)
r0 = Q(947,1000)
assert 1-Q(371,7000) == r0
def mixed(m):
    return 1+r0*r0+r0+Q(866,1000)*m-Q(867,1000)*Q(2,7)-(m-Q(2,7))**2/(4*r0)-(Q(4,3)+m)**2
assert min(mixed(0), mixed(Q(371,1000))) > Q(1,100)
print("mixed pin middle-normal contradiction, squared margin > 1/100")

# All angular estimates use radians.
scale = 10**7
def down(x):
    assert x >= 0
    return Q(isqrt(x.numerator*scale**2//x.denominator), scale)
def up(x):
    return down(x)+Q(1,scale)

def angles(D):
    # c=sqrt(1-1/D), psi=2 asin(c/sqrt(2)).
    c = down(1-1/D)
    return c, down(Q(2))*(c+c**3/12+3*c**5/160+5*c**7/896)

D0, D1 = Q(10673,10000), Q(1117,1000)
a, b = angles(D0)
assert a > Q(1,4) and b > Q(357,1000)
assert hi - 4*b - 2*a < Q(122,100)
assert 1-hi*Q(122,100)/6 > Q(36,100)
assert Q(36,100)*D0 > Q(30,100)
assert (hi - 4*b)*Q(9,8) < Q(193,100)
assert Q(9,8)**2 < Q(114,100)**2*(1-Q(15,100)**2/4)
assert Q(9,8)**2-1 < Q(15,100)**2+Q(1732,1000)*Q(15,100)
for u in range(2,6):
    assert Q(193,100)/(u+1) + Q(14,100)*(u-1) < 1
print("two mixed minima at one isolate excluded; sibling-run span and step guards passed")

# Shape, coefficient of c in the lower turn sum, D upper cutoff,
# claimed necessary lower bound on n-A.
rows = [('4,4', Q(4), D1, 17),
        ('4,5', 2+2*down(Q(2)), Q(1098,1000), 20),
        ('5,5', 4*down(Q(2)), Q(1083,1000), 23),
        ('4,6', Q(6), Q(1078,1000), 25)]
for name, k, Dtop, L in rows:
    c, psi = angles(Dtop)
    assert 4*psi+k*c > hi, name

def test(D, E, name):
    # D <= actual diameter <= E; upper lengths and lower widths.
    c, psi = angles(D)
    T = hi-4*psi-2*c
    if T < 2*c:
        return None
    alpha = (T+up(T*T-4*c*c))/2
    def bound(k,p):
        B=hi-4*psi-k*c
        if B<0 or B*B<4*p*c*c:return Q(0)
        return (B+up(B*B-4*p*c*c))/2
    rt = down(Q(2))
    if name=='4,5':alpha=min(alpha,max(bound(2*rt,1),bound(4,0),bound(2,2)))
    if name=='5,5':alpha=min(alpha,max(bound(2+2*rt,0),bound(2*rt,2)))
    if name=='4,6':alpha=min(alpha,bound(4,1))
    if not alpha:return None
    x = min(2-D, E*alpha)
    assert 0 < x < 1
    m = (E-1)/down(1-x*x/4)
    g = hi-2*psi-4*c
    G = D*(lo-(g**3+8*psi**3+4*c**3)/24)
    H = 2*D*(1-c*c/2+c-c**3/6)
    return m,G,H

for name, _, cap, L in rows:
    nbox = skipped = 0
    best = [Q(100),Q(100)]
    assert (10000*cap).denominator == 1
    for k in range(10673,int(10000*cap)):
        nbox += 1
        Qs = test(Q(k,10000), Q(k+1,10000), name)
        if Qs is None:
            skipped += 1
            continue
        m,G,H = Qs
        # If n-A <= L-1 and exactly one pin:
        # one free side => B perimeter <= 1+(L-3)m; none => <=(L-2)m.
        e = [G-1-(L-3+2*hi)*m, H-(L-2+2*hi)*m]
        assert min(e) > 0, (name,k,e)
        best = list(map(min, zip(best,e)))
    assert 0 <= skipped < nbox
    print(name, "closed cells", nbox, "angularly empty", skipped,
          "n-A >=", L, "minimum margins floored in 1e-6", [int(v*10**6) for v in best])
