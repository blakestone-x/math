#!/usr/bin/env python3
"""Exact coefficient certificate for the two Sturm tests; stdlib only."""
from math import gcd, isqrt
from fractions import Fraction
from functools import lru_cache
P = 7
N0 = 576
N1 = 4032
def index(N):
    ans = Fraction(N)
    x = N
    p = 2
    while p*p <= x:
        if x%p == 0:
            ans *= Fraction(p+1,p)
            while x%p == 0: x//=p
        p+=1
    if x>1: ans *= Fraction(x+1,x)
    assert ans.denominator==1
    return int(ans)
B0=9*index(N0)//12
B1=33*index(N1)//12
assert (B0,B1)==(864,25344)
# Cusp-order numerator checks and Newman congruences.
def eta_check(N,weights,w):
    assert all(N%d==0 for d in weights)
    assert sum(weights.values())==2*w
    assert sum(d*r for d,r in weights.items())%24==0
    assert sum(N//d*r for d,r in weights.items())%24==0
    denoms=[x for x in range(1,N+1) if N%x==0]
    assert all(sum(Fraction(gcd(c,d)**2*r,d) for d,r in weights.items())>0
               for c in denoms)
for weights in ({24:3,48:5,96:-2},{24:5,48:-1,96:2}):
    eta_check(N0,weights,3)
eta_check(N0,{24:6},3)
eta_check(N1,{24:5,168:1},3)
# f_beta exponents n=24 j + 4 - 6 beta^2; U343 f <=B0,
# U49 f <=B1+1 suffices for the respective finite tests.
limit=(max(343*B0,49*(B1+1))+2)//24+1
pent=[]
k=1
while k*(3*k-1)//2<=limit:
    sg=1 if k%2 else -1
    pent.append((k*(3*k-1)//2,sg))
    if k*(3*k+1)//2<=limit:pent.append((k*(3*k+1)//2,sg))
    k+=1
assert pent==sorted(pent)
# Euler pentagonal recursion for E(q)^{-1}, then E(q)^{-2}.
def divide_E(a):
    b=[0]*(limit+1)
    for j in range(limit+1):
        v=a[j]
        for d,sg in pent:
            if d>j: break
            v += sg*b[j-d]
        b[j]=v%7
    return b
p=divide_E([1]+[0]*limit)
p2=divide_E(p)
@lru_cache(None)
def f(beta,e):
    off=4-6*beta*beta
    j,r=divmod(e-off,24)
    if r or j<0:return 0
    assert j<=limit
    if beta==1:
        return (p2[j]+2*sum(p2[j-i*i] for i in range(1,isqrt(j)+1)))%7
    return (2*sum(p2[j-i*(i+1)] for i in range(isqrt(j)+1) if i*(i+1)<=j))%7
for beta in (0,1):
    assert all(f(beta,343*e)==f(beta,7*e) for e in range(B0+1))
    assert any(f(beta,7*e) for e in range(100))
    assert any(f(beta,49*e) for e in range(100))
    # U49 f / eta(24)= convolution with q^{-1} p(q^{24}).
    support=set()
    for e in range(B1+1):
        # j>=0, f argument 49*(e+1-24j) must be >= -2.
        # Allowed e+1-24j >=0 because integer and >= -2/49.
        v=sum(p[j]*f(beta,49*(e+1-24*j))
              for j in range((e+1)//24+1))%7
        if v:support.add(e%7); assert e%7 in (3,5,6)
    assert support=={3,5,6}
    print('beta',beta,'passed','Sturm',B0,B1,'support',sorted(support),
          'nonzero U7/U49 seeds',
          next(e for e in range(100) if f(beta,7*e)),
          next(e for e in range(100) if f(beta,49*e)))
print('Exact certificate passed, partition cutoff',limit)
