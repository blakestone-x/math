#!/usr/bin/env python3
"""Rational constants for the conservative effective Eulerian annulus cutoff."""
from fractions import Fraction as Q
from math import factorial

def ex(x,m=40):
    assert 0<=x<m+2
    a=s=Q(1)
    for k in range(1,m+1):
        a*=x/k
        s+=a
    return s,s+a*x/(m+1)/(1-x/(m+2))

def sm(x):
    z=(x-1)/(x+1); m=40
    assert abs(z)<=Q(1,3)
    s=sum((2*z**(2*j+1)/(2*j+1) for j in range(m)),Q(0))
    e=2*abs(z)**(2*m+1)/(2*m+1)/(1-z*z)
    return s-e,s+e

def ln(x):
    k=0
    while x>2: x/=2;k+=1
    while x<1: x*=2;k-=1
    a,b=sm(x); c,d=sm(Q(2))
    return a+min(k*c,k*d),b+max(k*c,k*d)

N=10**40
assert ln(Q(10))[1]*40 < 100
assert 2*4*10**7*4000*100*10 / Q(10**20) < Q(39,10**7)
assert 24*10 / Q(10**20) < Q(3,10**18)
assert Q(2,1000)*10**20 > 100
assert 24*10 / Q(10**20) * 10**6 + Q(1,10**25) < Q(1,10**11)
assert 8*factorial(1)*11**2 < 10**3
assert 8*factorial(2)*11**3 < 3*10**4
assert 8*factorial(4)*11**5 < 4*10**7
assert 1/ex(Q(1,10))[0] < Q(10,11)
for x in [Q(13,16),Q(19,16)]:
    assert ln(x)[1]-x+1 < -Q(15,1000)
assert 2*Q(5,100)**2/(2*Q(95,100)**2)+Q(1,1000) < Q(4,1000)
assert (1/ex(Q(2))[0])*(1+2*ex(Q(2,100))[1])/(1-1/ex(Q(2))[0]) < Q(1,2)
assert 1-1/ex(Q(1))[0] > Q(3,5)
assert (1-ex(Q(3,1000))[1]/ex(Q(2))[0])/2 > Q(43,100)
assert Q(43,100)/ex(Q(3,1000))[1]-(ex(Q(3,1000))[1]-1) > Q(2,5)
assert Q(10,11)-2/ex(Q(9,10))[0] > Q(9,100)
assert 1-2/ex(Q(9,10))[0] > Q(18,100)
assert ex(Q(21,5))[1] < 100
assert (1-1/ex(Q(9,10))[0])/(1+1/ex(Q(9,10))[0]) > Q(2,5)
assert 2*Q(10,9)/ex(Q(29,10))[0] < Q(13,100)
assert 2*ex(Q(124,10))[1] < 10**7
assert 1+2*ex(Q(61,10))[1] < 10**3
print("PASS: rational constants for the explicit annular cutoff n >= 10^40")
