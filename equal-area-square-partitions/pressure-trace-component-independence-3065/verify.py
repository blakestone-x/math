#!/usr/bin/env python3
"""Local equalities and elementary guards for the trace-column proof (3065).

Numbers (a,b) denote a+b*sqrt(3). No sampling of geometries.
"""
from fractions import Fraction as Q


def check(test):
    if not test:
        raise ArithmeticError("local guard failed")


def mul(x, y):
    a, b = x
    c, d = y
    return a*c+3*b*d, a*d+b*c


def add(x, y):
    return x[0]+y[0], x[1]+y[1]


def neg(x):
    return -x[0], -x[1]


def dot(x, y):
    return add(mul(x[0], y[0]), mul(x[1], y[1]))


one, zero = (Q(1), Q(0)), (Q(0), Q(0))
h, s = (Q(-1, 2), Q(0)), (Q(0), Q(1, 2))
r = Q(0), Q(1, 3)  # 1/sqrt(3)
T = [(one, zero), (h, s), (h, neg(s))]
V = neg(r), neg(one)
nu = [(neg(y), x) for x, y in T]
check(all(dot(t, t) == one for t in T))
f = [dot(V, n) for n in nu]
g = [dot(V, t) for t in T]
check(f == [neg(one), one, zero])
check(g == [neg(r), neg(r), add(r, r)])
end = [neg(mul(a, b)) for a, b in zip(f, g)]
check(end == [neg(r), r, zero])  # coefficients of the outgoing curvatures
for a, b, c in zip(f, g, end):
    # Reversing both endpoint signs and signed curvature, now at the final end.
    check(neg(mul(neg(a), neg(b))) == c)
print("One common triple velocity and both endpoint orientation signs: pass.")

# Using pi>3, 1/sqrt(3)<3/4<pi/4 and sin(pi/12)^2=(2-sqrt(3))/4.
check(Q(1, 3) < Q(3, 4)**2)
check(Q(7, 4)**2 > 3 and (2-Q(7, 4))/4 == Q(1, 4)**2)
check(Q(2, 4) > Q(1, 12))
print("Strict one-wall terminal trace load guards: pass.")
