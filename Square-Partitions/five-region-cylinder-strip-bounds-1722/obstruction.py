#!/usr/bin/env python3
"""A rational five-cell strict competitor with controlled straight segments."""
from fractions import Fraction as Q
from math import isqrt
if not __debug__: raise RuntimeError("Run with assertions")
a=Q(109,200); n=40; grid=10**10
z=Q(6576,10000); l=Q(38075,100000); bend=Q(8656,100000)
def floor_root(x):
    return Q(isqrt(grid**2*x.numerator//x.denominator),grid)
def arm(width,k):
    # Ordered from each wall to the junction. A leg is traversed in reverse.
    rises=[]; area=Q(0); cost=Q(0)
    for j in range(n):
        s=Q(2*j+1,2*n)
        p=k*s
        r=width/n*floor_root(p*p/(1-p*p))
        rises.append(r); area+=width*s*r
        cost+=floor_root((width/n)**2+r*r)+1/Q(grid)
    assert min(rises)>0
    return area,cost,sum(rises)
E,cl,ul=arm(z,Q(6913,10000))
F,cr,ur=arm(1-z,Q(2802,10000))
J,cj,uj=arm(l,Q(887,10000))
X=[z+(l-z)*Q(j,n)+bend*Q(j*(n-j),n*n) for j in range(n+1)]
mean=(2*sum(X)-X[0]-X[-1])/(2*n)
t=(a-E-J)/mean
h=4*a-2*(E+F+t)
H=5*a; T=2*t+h
assert all(left>right for left,right in zip(X,X[1:]))
assert 0<l<Q(1,2)<z<1
assert t>0 and h>2*uj>0 and T+2*max(ul,ur)<H
assert E+J+mean*t==a and T+2*(E+F)==4*a
diag=sum(floor_root((v-u)**2+(t/n)**2)+1/Q(grid) for u,v in zip(X,X[1:]))
length=2*(cl+cr+cj+diag)+floor_root((1-2*l)**2+h*h)+1/Q(grid)
def up(x): return Q(-(-x*grid//1),grid)
print("Area per cell:",a,"segments per arm:",n)
print("Upper bounds for t, h, leg rise, max cap rise:",up(t),up(h),up(uj),up(max(ul,ur)))
print("Total length upper bound:",length)
assert length<Q(499995,100000)
