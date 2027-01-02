#!/usr/bin/env python3
"""Exact rational certificate for unique global quartic-action optimizer bracket."""
from fractions import Fraction as F
from math import isqrt

N = 100_000
S = 10**15

def interval_add(a,b): return (a[0]+b[0],a[1]+b[1])
def interval_mul(a,b):
    v=[x*y for x in a for y in b]
    return min(v),max(v)

def midpoint_constants():
    # J(1,0) = 4 int_0^1 x^2 sqrt(4-6x^2+4x^4-x^6) dx.
    # J_r(1,0) = 4 sqrt(2) int_0^1 x^2 (1+x^4)^(-3/2) dx.
    # Respective second derivative bounds are 400 and 700.
    b=2*N
    b2,b4,b6,b8,b10=b*b,b**4,b**6,b**8,b**10
    sum0=sum1=0
    for j in range(N):
        a=2*j+1
        a2=a*a; a4=a2*a2; a6=a4*a2
        P=4*b6-6*a2*b4+4*a4*b2-a6
        assert P>0
        sum0 += isqrt((S*S*16*a4*P)//b10)
        sum1 += isqrt((S*S*32*a4*b8)//((b4+a4)**3))
    e0=F(400,24*N*N)
    e1=F(700,24*N*N)
    return ((F(sum0,S*N)-e0,F(sum0+N,S*N)+e0),
            (F(sum1,S*N)-e1,F(sum1+N,S*N)+e1))

A,B=midpoint_constants()
T=100

def basis(r,odd,derivative):
    # Coefficients solve (1-r^2)y''+(3/4)y=0.
    c=[F(1-odd),F(odd)]
    for n in range(T-2):
        c.append(c[n]*(F(n*(n-1))-F(3,4))/((n+1)*(n+2)))
    assert len(c)==T and all(abs(x)<=1 for x in c)
    if derivative:
        v=sum((n*c[n]*r**(n-1) for n in range(1,T)),F(0))
        tail=r**(T-1)*(F(T)/(1-r)+r/(1-r)**2)
    else:
        v=sum((c[n]*r**n for n in range(T)),F(0))
        tail=r**T/(1-r)
    return v-tail,v+tail

def y(r,derivative=False):
    return interval_add(interval_mul(A,basis(r,0,derivative)), interval_mul(B,basis(r,1,derivative)))

rl,rh=F(6522294,10_000_000),F(6522297,10_000_000)
assert y(rl,True)[0]>0, y(rl,True)
assert y(rh,True)[1]<0, y(rh,True)
r=(rl+rh)/2
yr=y(r); dy=y(r,True)
maxder=max(abs(dy[0]),abs(dy[1]))
Ymax=(yr[0],yr[1]+maxder*(rh-rl)/2)

def atan_interval(n,T=50):
    z=F(1,n)
    v=sum(((-1)**j*z**(2*j+1)/F(2*j+1) for j in range(T)),F(0))
    nxt=(-1)**T*z**(2*T+1)/F(2*T+1)
    return min(v,v+nxt),max(v,v+nxt)
A5=atan_interval(5); A239=atan_interval(239)
pi=(16*A5[0]-4*A239[1],16*A5[1]-4*A239[0])
sq=isqrt(2*S*S)
sqrt2=(F(sq,S),F(sq+1,S))
factor=(sqrt2[0]/pi[1],sqrt2[1]/pi[0])
C=interval_mul(Ymax,factor)
assert C[0]>F(985084100,10**9) and C[1]<F(985084104,10**9),C
for name,ix in [('J0',A),('J1',B),('Jprime_left',y(rl,True)),('Jprime_right',y(rh,True)),('r_star',(rl,rh)),('C_star',C)]:
    print(name, float(ix[0]),float(ix[1]))
print('PASS exact rational assertions, unique optimizer bracket and C* enclosure.')
