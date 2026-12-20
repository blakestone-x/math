"""Rational checks for the temperature threshold and one-line voltage."""
from fractions import Fraction as Q
from math import isqrt

if not __debug__:
    raise RuntimeError("enable assertions")

def log_bounds(x):
    assert x>0
    z=(x-1)/(x+1)
    n=180
    u=2*sum(z**(2*k+1)/(2*k+1) for k in range(n))
    err=2*abs(z)**(2*n+1)/((2*n+1)*(1-z*z))
    return u-err,u+err

def R(p):
    return (1+2*p)*(1+p)**2/(1+3*p)**2

def Z(p):
    a,b=log_bounds(p)
    c,d=log_bounds(1+2*p)
    rho=R(p)/(1-R(p))
    K=(1+p)*(1+3*p)/(1+2*p-p*p)
    return -b-rho*d-K,-a-rho*c-K

l=Q('.09914390477')
h=Q('.09914390479')
assert Z(l)[0]>0>Z(h)[1]
assert Q('.8600055100')<R(h)<R(l)<Q('.8600055102')
print('0.8600055100 < critical temperature ratio < 0.8600055102')

def line(a):
    n=10**18
    b2=(1+a*a)/2
    k=isqrt(int(n*n*b2))
    b,c=Q(k,n),Q(k+1,n)
    assert b*b<=b2<c*c
    x,X=log_bounds((1+a)/(1-a))
    y=log_bounds((1+b)/(1-b))[0]
    Y=log_bounds((1+c)/(1-c))[1]
    return 2*x-Y-2/(a+b), 2*X-y-2/(a+c), 2/(a+c),2/(a+b)

lo=line(Q('.76838384028'))
hi=line(Q('.76838384030'))
assert lo[1]<0<hi[0]
assert Q('1.2047266')<hi[2]<lo[3]<Q('1.2047268')
print('1.2047266 < single-line normalized voltage at ratio 1/2 < 1.2047268')
