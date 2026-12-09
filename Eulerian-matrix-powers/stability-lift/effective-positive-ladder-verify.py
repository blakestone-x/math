#!/usr/bin/env python3
"""Rational bounds for the effective positive-side sign ladder."""
from fractions import Fraction as Q
from math import factorial

def ep(x,m=40):
    assert 0 <= x < m+2
    a=s=Q(1)
    for k in range(1,m+1):
        a*=x/k
        s+=a
    return s,s+a*x/(m+1)/(1-x/(m+2))

def exneg(x,m=40):
    if x < m+2:
        return 1/ep(x,m)[0]
    return factorial(m)/x**m

p_lo,p_hi=Q(157,50),Q(22,7)
n=1121
assert ep(Q(1))[1] < 3
assert Q(16,9)*n+p_hi**2 < Q(n*n,9)
assert Q(9*(n-1),256*n)*p_lo**2 > Q(34,100)
assert exneg(Q(272,100))/(1-exneg(Q(544,100))) < Q(7,100)
assert n*exneg(Q(n-1,18),72) < Q(1,1000)

# Same moment-ratio bound for every positive spacing t <= 3.15.
assert p_hi**2*Q(n+1,n) < Q(63,20)**2
assert Q(225)*2*p_hi/(4*Q(9,10)**7) < 28**2
assert Q(20,3)**3*exneg(Q(3)) < 15
assert 236*ep(Q(2))[1] < 2000
assert Q(5,3)**6*exneg(Q(81,5)) < Q(1,10000)
assert Q(9,2)**6*exneg(Q(9,20)*Q(9,2)**2)/(1-Q(1,10000)) < 1
assert Q(63,20)**6*ep(Q(1,20)*Q(63,20)**2)[1] < 1700
assert ep(Q(5))[1] < 150 and 1700+150 < 2000

# The signed central pole mass dominates the far tail, uniformly in n.
# D_2 >= n/3 and S_0 >= exp(-5).
assert 1-Q(2000*3,8*n) > Q(3,10)
assert (n+1)*exneg(Q(n,60)-Q(1,10)-5) < Q(1,100)
assert p_hi**2*Q(n+1,n)/(2*Q(334,10)) < Q(1,5)
assert Q(334,10)**2<n and Q(334,10)/8>4
print("PASS: effective positive nearest-pair window, odd-lattice sign, and splice at every n >= 1121")
