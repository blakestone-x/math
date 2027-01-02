"""Exact finite-field overlap and frame count diagnostic for p=3,5."""
from itertools import product
from collections import Counter
from math import prod
from fractions import Fraction as F

def symp(a,b,p,n):
    return sum(a[n+i]*b[i]-a[i]*b[n+i] for i in range(n))%p

def lagrangians(p,n):
    V=list(product(range(p),repeat=2*n)); zero=(0,)*(2*n)
    S={frozenset({zero})}
    for _ in range(n):
        nxt=set()
        for L in S:
            for v in V:
                if v not in L and all(symp(u,v,p,n)==0 for u in L):
                    nxt.add(frozenset(tuple((a+t*b)%p for a,b in zip(u,v))for u in L for t in range(p)))
        S=nxt
    return S
def gb(p,n,k):
    return prod(p**(n-i)-1 for i in range(k))//prod(p**(k-i)-1 for i in range(k))
def rank_size(s,p):
    r=0
    while s>1:
        assert s%p==0;s//=p;r+=1
    return r
def check(p,n):
    L0=frozenset(tuple(a)+(0,)*n for a in product(range(p),repeat=n))
    Ls=lagrangians(p,n);d=p**n
    assert len(Ls)==prod(p**i+1 for i in range(1,n+1))
    hist=Counter(n-rank_size(len(L&L0),p) for L in Ls)
    for k in range(n+1):
        assert hist[k]==gb(p,n,k)*p**(k*(k+1)//2)
    N=d*len(Ls);cnt={k:hist[k]*p**k for k in range(n+1)};zero=N-sum(cnt.values())
    cs=[(F(1,p**k)-F(1,d),v)for k,v in cnt.items()]+[(F(-1,d),zero)]
    assert sum(x*c for x,c in cs)==0
    assert sum(x*x*c for x,c in cs)/N==F(1,d*(d+1))*F(d-1,d)
    print(f"PASS p={p},n={n}: {len(Ls)} Lagrangians, {N} stabilizers, overlap counts {cnt}, zero={zero}")
if __name__=='__main__':
    for p in (3,5):
        for n in (1,2):check(p,n)
