#!/usr/bin/env python3
"""Exact arithmetic for the ascent-refined A202062 kernel specialization."""
from fractions import Fraction as F

z, q = F(1, 3), F(2)
t = 1-z
C = 4*q*z*z/t
alpha = (t*t-q*z)/t
beta = C*q*z/t
# V² = U(U-C)²+(alpha U+beta)², then X=9U and Y=27V.
A = 9*(-2*C+alpha*alpha)
B = 81*(C*C+2*alpha*beta)
D = 729*beta*beta
Q = (9*C, -27*C*t)
assert (A,B,D,Q) == (-23,72,1296,(12,-24))
disc = A*A*B*B-4*B**3-4*A**3*D-27*D**2+18*A*B*D
assert disc == -19657728 != 0

def on_curve(P):
    x,y = P
    return y*y == x**3+A*x*x+B*x+D

def double(P):
    x,y = P
    assert on_curve(P) and y
    slope = (3*x*x+2*A*x+B)/(2*y)
    u = slope*slope-A-2*x
    v = slope*(x-u)-y
    assert on_curve((u,v))
    return u,v

P2 = double(Q)
P4 = double(P2)
P8 = double(P4)
assert (P2,P4,P8) == ((0,36),(24,-60),(F(216,25),F(-3636,125)))
# u=9X+3A, v=27Y; new short coefficients are integral.
Ashort = 81*B-27*A*A
Bshort = 54*A**3-243*A*B+729*D
assert (Ashort,Bshort) == (-8451,690174)
u8,v8 = 9*P8[0]+3*A,27*P8[1]
assert u8 == F(219,25) and u8.denominator > 1
assert v8*v8 == u8**3+Ashort*u8+Bshort
print("smooth discriminant", disc, "; 2Q,4Q,8Q =", P2,P4,P8,
      "; short integral model has u(8Q) =", u8)
