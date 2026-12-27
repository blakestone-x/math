"""Rational checks of identities used in the curvature and proximal proofs."""
from fractions import Fraction as F
from itertools import product

# Rational points on the unit circle and rational tangent of a half-angle.
pairs = list(product(range(-3, 4), repeat=2))
rotations = 0
for t in (F(i, 10) for i in range(-8, 9)):
    s, c = 2*t/(1+t*t), (1-t*t)/(1+t*t)
    for a in (F(i, 8) for i in range(1, 18)):
        if abs(s)*a >= c:
            continue
        m = (s-a*c)/(c+a*s)
        L = (s+a*c)/(c-a*s)
        assert m < L
        for u, v in pairs:
            assert (a*a*(c*u+s*v)**2-(-s*u+c*v)**2
                    == (c*c-a*a*s*s)*(v-m*u)*(L*u-v))
            rotations += 1
    if s > 0:
        a = c/s
        m = (1-a*a)/(2*a)
        assert 1/(2*a*s*s)-a == m
        for u, v in pairs:
            assert a*a*(c*u+s*v)**2-(-s*u+c*v)**2 == 2*a*(u*v-m*u*u)
print("finite slope rotation identities:", rotations)
print("vertical slope cases: passed")

n = 0
for w, b, d in product(pairs, repeat=3):
    if sum((x-y)*(x+z) for x,y,z in zip(d,w,b)) <= 0:
        assert sum(x*x for x in d) <= sum(x*x for x in w+b)
        n += 1
print("admissible proximal triples:", n)

for k in range(1, 21):
    # Integral identity for the triangular sum-norm profile is checked in Area.
    t = F(k, 21)
    a, z = 2*t/(1+t*t), (1-t*t)/(1+t*t)
    assert a*a+z*z == 1
    # Sharp endpoint formula when b=a/sqrt(1+a²) is rational.
    slope = a/z
    T = z if slope >= 1 else 1/(2*z*slope)
    if slope >= 1:
        assert T <= a and (slope*T)**2+T*T == 1
    else:
        assert T > a and 1/z-slope*T == slope*T
        # Cancel arc term to compare the two closed forms exactly.
        assert a*z+2*(T-a)/z-slope*(T*T-a*a)-slope*T*T == (1-slope*slope)/(2*slope)
print("crossings and tangent corrections:", k)
