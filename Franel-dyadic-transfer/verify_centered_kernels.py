"""Independent exact arithmetic checks of the completed centered-kernel identities."""
from fractions import Fraction as Q
from functools import lru_cache
from math import comb

@lru_cache(None)
def ud(q, t):
    n, j = 2**q, t+2**(q-2)
    u = Q(1)
    if j >= 0:
        for i in range(j):
            u *= 1-Q(n, 2*i+1)
    else:
        for i in range(j, 0):
            u /= 1-Q(n, 2*i+1)
    return u, 1-Q(n, 2*j+1)

def test_poly(t):
    y = 1+2*t
    return y+2*y**3

def raw_l(q, r, g, t):
    u, d = ud(q, t)
    return u**r*(g(2*t)+d**r*g(2*t+1))

def raw_g(q, r, t):
    u, d = ud(q, t)
    return u**r*(1-d**r)

def l(q, r, g, t):
    return (raw_l(q,r,g,t)-raw_l(q,r,g,-1-t))/8

def g(q, r, t):
    return (raw_g(q,r,t)-raw_g(q,r,-1-t))/(2**(q+1))

def trace(q,r,f):
    return sum((-1)**j*comb(2**q-1,j)**r*f(j-2**(q-1)) for j in range(2**q))

def divisible(x, e):
    return x == 0 or (x.denominator % 2 == 1 and x.numerator % 2**e == 0)

checks=0
for q in range(2, 7):
    for r in (1, 3, 9):
        assert sum(comb(2**q-1,j)**r for j in range(2**q)) == 2**q*trace(q-1,r,lambda t:g(q,r,t))
        assert trace(q,r,test_poly) == 4*trace(q-1,r,lambda t:l(q,r,test_poly,t))
        checks+=2
    for s,e,n in ((1,1,1),(3,3,1),(5,2,3)):
        delta=2**e*n
        r=s+delta
        for t in (-7,-2,-1,0,1,4,6):
            h=Q(1,2*(t+2**(q-2))+1)
            odd_h=Q(1,2*t+1)
            assert divisible((raw_g(q,r,t)-raw_g(q,s,t))/2**q-delta*h,q+e-1)
            assert divisible(g(q,r,t)-g(q,s,t)-delta*odd_h,q+e-2)
            assert divisible(g(q,r,t)-r*odd_h,q-2)
            checks+=3
            if q>=4:
                assert divisible(l(q,r,test_poly,t)-l(q,s,test_poly,t),q-4+e)
                checks+=1
print(f"{checks} exact rational equalities and evaluation-level divisibility checks passed.")
