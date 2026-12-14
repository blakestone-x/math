#!/usr/bin/env python3
"""Exact algebra checks only; the arclength arguments are analytic."""
from fractions import Fraction as R
from itertools import product


def check(condition):
    if not condition:
        raise ArithmeticError("algebra check failed")


# Each identity checked below has degree at most two in each formal
# variable. Three nodes per variable suffice by successive interpolation.
nodes = (-1, 0, 1)
for u, v, g, f in product(nodes, repeat=4):
    check((u-g)**2 + (v-f)**2 ==
          u*u + v*v + g*g + f*f - 2*(u*g+v*f))
    check(2*v*f + (v-f)**2 - f*f == v*v)
    check((v-f)**2 == (v+f)**2 - 4*v*f)

# t=angle, p=sin(t)*cos(t), r=radius, h=peak, b=plateau length.
# The last residual vanishes when b=0 or r=h.
for t, p, r, h, b in product(nodes, repeat=5):
    area = r*r*(t-p) + h*b
    length = 2*r*t + b
    check(r*length - area - r*r*(t+p) == b*(r-h))
    check(2*r*t-2*r*p == 2*r*(t-p))
print("Tangent identities and two-regime algebra: exact.")

# pi < 22/7: integrate x^4(1-x)^4/(1+x^2) > 0 from 0 to 1.
# Its division gives a polynomial and the remainder -4.
poly = [0, 0, 0, 0, 1, -4, 6, -4, 1]
quot = [0]*7
for i in range(8, 1, -1):
    quot[i-2] = poly[i]
    poly[i-2] -= poly[i]
    poly[i] = 0
check(poly == [-4] + [0]*8)
pi_upper = sum(R(v, i+1) for i, v in enumerate(quot))
check(pi_upper == R(22, 7))
check((4+2*pi_upper)**2 + 4 < 12**2)
check((8+pi_upper)**2 + 1 < 12**2)
check((22+2*pi_upper)**2 + 4 < 30**2)
check(2+4*pi_upper < 30**2 and 4 < 30**2)
print("Euclidean stability margins: 12, 12, 30, and general bound.")

# The example identities for c and length are affine in n.
for n in (1, 2):
    vertices = [(0, 0), (0, -1), (-n, -1), (-n, 1), (1, 1), (1, 0)]
    area = length = 0
    for (x, y), (a, b) in zip(vertices, vertices[1:]):
        check(x == a or y == b)
        area += y*(a-x)
        length += abs(a-x) + abs(b-y)
    check(area == 2*n+1 and length == 2*n+5)
print("Opposite horizontal runs: c = 2n+1 and length = 2n+5.")
