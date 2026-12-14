#!/usr/bin/env python3
"""Exact numerical comparisons for 2707; the analytic reductions are in theorem.md."""
from fractions import Fraction as F
from math import isqrt

grid=10**12
P=F("3.141592653589")
def atan(x,n):
    return sum(((-1)**j*x**(2*j+1)/F(2*j+1) for j in range(n)),F(0))
assert P < 16*atan(F(1,5),12)-4*atan(F(1,239),11)

def sb(x):
    k=isqrt(x.numerator*grid**2//x.denominator)
    lo,hi=F(k,grid),F(k+1,grid)
    assert lo*lo<=x<hi*hi
    return lo,hi

s3=sb(F(3))[0]
a=F(".1")
def lower_H(b):
    return sb(P*(a+b))[0]+sb(P*b)[0]
def J_upper(S,N):
    return sb(20*(F(10)*S/16-F(N)*s3/4))[1]
def B_lower(K):
    return P/(4*K*K)

base=list(map(F, ".56 .56 .56 .56 .79 .79 .79 .95 1.04 1.86".split()))
need=F(24,5)*s3
sq=lambda z:sum(x*x for x in z)
def guard(z,total,square):
    assert z==sorted(z) and sum(z)==F(total) and sq(z)==F(square)

assert lower_H(F(".0622"))>F("1.15")
assert J_upper(sq(base),12)<F("1.8")
assert B_lower(F("1.8"))>F(".24") and lower_H(F(".24"))>F("1.86")

z1=base[:8]+[F("1.15"),F("1.75")]
guard(z1,"8.46","8.4142")
assert sum(z1[:8])==F("5.56") and sum(z1[:9])==F("6.71")
assert J_upper(sq(z1),12)<F("1.121")
assert F(5,2)*(F("1.75")-F("1.15"))+F("1.121")==F("2.621")
assert B_lower(F("2.621"))>F(".114") and lower_H(F(".114"))>F("1.4")
z2=base[:8]+[F("1.40"),F("1.50")]
guard(z2,"8.46","8.2392")
assert sum(z2[:9])==F("6.96") and sq(z2)<need

z3=list(map(F,".56 .56 .79 .79 .79 .79 .79 .79 .79 1.81".split()))
guard(z3,"8.46","8.272")
assert sq(z3)<need and sb(2*P*a)[0]>F(".79")
z4=list(map(F,".56 .56 .56 .56 .79 .79 .79 1.12 1.12 1.61".split()))
guard(z4,"8.46","8.2276")
assert sq(z4)<need and sb(4*P*a)[0]>F("1.12")

assert max(2*N+x+1 for N,x in [(6,5),(7,5),(8,4),(9,4),(10,4),(11,3),(12,0)])==26
print("N=12 corners: exterior maximal case, two successive majorants, strict contradiction")
print("N=12 residual fragmentation: at least 3 corner labels; q<=3; q=3 interior fragment")
print("unconditional interface ceiling: 26")
