"""Exact symplectic subspace containment checks over GF(2) and GF(3)."""
from itertools import product
from fractions import Fraction as F
from math import prod

def subspaces(q,N,d):
    zero=(0,)*N
    S={frozenset([zero])}
    vs=list(product(range(q),repeat=N))
    for _ in range(d):
        R=set()
        for U in S:
            for v in vs:
                if v in U: continue
                R.add(frozenset(tuple((x[i]+c*v[i])%q for i in range(N)) for x in U for c in range(q)))
        S=R
    return S

def pair(x,y,q):
    n=len(x)//2
    return sum(x[i]*y[n+i]-x[n+i]*y[i] for i in range(n))%q

def gbin(n,k,q):
    if not 0<=k<=n: return 0
    return prod(q**(n-i)-1 for i in range(k))//prod(q**(k-i)-1 for i in range(k))

def isot_count(n,s,q):
    if not 0<=s<=n: return 0
    return prod(q**(2*n-i)-q**i for i in range(s))//prod(q**s-q**i for i in range(s))

checks=0
for q,n,s in [(2,2,1),(2,3,2),(3,2,1)]:
    N=2*n;codes=[U for U in subspaces(q,N,s) if all(pair(x,y,q)==0 for x in U for y in U)]
    assert len(codes)==isot_count(n,s,q)
    zero=(0,)*N
    for r in (0,1,2):
        for U in subspaces(q,N,r):
            rad={x for x in U if all(pair(x,y,q)==0 for y in U)}
            h=0;z=len(rad)
            while z>1:z//=q;h+=1
            # Number of isotropic s-spaces disjoint from U and within U-perp.
            numerator=prod(q**(2*n-i-r)-q**(i+h) for i in range(s))
            denom=prod(q**s-q**i for i in range(s))
            expected=F(numerator,denom)
            actual=sum(len(S.intersection(U))==1 and all(pair(x,y,q)==0 for x in S for y in U) for S in codes)
            # If an intermediate step has zero choices, product correctly zero.
            assert expected==actual,(q,n,s,r,h,expected,actual)
            checks+=1
print('Exact disjoint isotropic containment counts:',checks)
