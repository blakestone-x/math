from fractions import Fraction as Q
from math import factorial
from itertools import product
from functools import lru_cache
import mpmath as mp
mp.mp.dps=45
u=mp.findroot(lambda x:x-mp.cos(x),0.74)
tau=1-mp.sin(u)
z=mp.findroot(lambda x:(x-1)*mp.exp(x)-1,1.28)
print("u, tau, r, z0, b",u,tau,tau/u,z,2/z)
# rational margins
r=Q(443,1000);gam=Q(32,100)
assert Q(327,739)<r
b=lambda k: (k-Q(325,1000))*Q(74,100)**(k-1)/factorial(k)
assert b(3)<Q(1,4) and b(4)<Q(1,15) and b(5)<Q(12,1000) and b(6)<Q(2,1000)
assert Q(74,100)/(5-Q(327,1000))<gam/2
assert Q(1,4)+Q(1,15)+Q(15,1000)<Q(1,3)
assert Q(12,1000)*(gam**-1+gam**-2)/(1-Q(1,16))==Q(165,1000)
assert Q(673,1000)-Q(15,1000)>r/(1-gam)
assert Q(673,1000)-(1-gam)/3>r
assert Q(65,1000)*gam**2>Q(48,10000)
assert Q(230,1000)>r*gam/(1-gam)
assert Q(18,100)**3>Q(1,1000)
assert Q(18,100)*Q(18,1000)/2>Q(1,1000)
# Direct coefficients j! [s^j]G_s from operator versus signed prefixes.
@lru_cache(None)
def poly(w):
    if not w:return (1,)
    children={w[:i]+w[i+1:] for i in range(len(w))}
    return (1,)+tuple(-sum(a) for a in zip(*(poly(y) for y in children)))
def prefix(w):
    import math
    n=len(w)
    p=[0]*(n+1)
    for k in range(1,n+1):
        if w[0]!=w[k-1]: continue
        sign=(-1)**sum(c!=w[0] for c in w[:k])
        for i,coef in enumerate(poly(w[k:])):
            for l in [k-1,k]:
                p[i+l]+=sign*(1 if l==k-1 else -1)*math.comb(i+l,i)*coef
    return tuple(p)
for m in range(1,13):
    for w in product('01',repeat=m):
        assert prefix(w)==poly(w)
print("checked prefix coefficients for 8190 binary words")
