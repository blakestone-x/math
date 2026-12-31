"""Reproduce finite count coefficients and source small-map controls."""
from fractions import Fraction
from collections import Counter
from itertools import product

N=30
tot,strict=Counter(),Counter()
for a in range(N//2+1):
    for b in range(N):
        for c in range(a+1):
            for v in range(min(a,b)+1):
                for j in range(c+1):
                    n=1+b+2*a+3*(c+v)-j
                    if n<=N:
                        weight=1 if j==0 else 2*3**(j-1)
                        tot[n]+=weight
                        if c+v: strict[n]+=weight

def poly_mul(x,y):
    z=[0]*(N+1)
    for i,xi in enumerate(x):
        for j,yj in enumerate(y[:N-i+1]):
            z[i+j]+=xi*yj
    return z

def geometric(k,coefficient=1):
    return [coefficient**(i//k) if i%k==0 else 0 for i in range(N+1)]

def prod(*polys):
    y=[1]+[0]*N
    for x in polys:y=poly_mul(y,x)
    return y
first=prod(geometric(5),geometric(4,3))
numer=[0]*(N+1)
numer[4],numer[6],numer[8],numer[10]=1,-1,1,-1
second=prod(numer,geometric(6),geometric(9),geometric(8,3))
gf=prod([0]+[u-v for u,v in zip(first,second)],geometric(1),geometric(2))
assert all(gf[n]==tot[n] for n in range(1,N+1))
assert [tot[n] for n in range(1,6)]==[1,1,2,2,5]
assert [tot[n]-strict[n] for n in range(1,N+1)]==[(n+1)//2 for n in range(1,N+1)]
print("Independent truncated formal-product and parameter enumeration agree for n=1..30; source small totals and abelian counts replay.")
print("n : total : class2")
for n in range(1,N+1): print(n,tot[n],strict[n])
