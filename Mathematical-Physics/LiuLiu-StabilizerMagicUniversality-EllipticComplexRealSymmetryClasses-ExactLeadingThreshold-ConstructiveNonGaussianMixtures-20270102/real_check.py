"""Exact small-n real-stabilizer geometry diagnostic (standard library)."""
from collections import Counter
from fractions import Fraction as F
from math import prod

def symp(a,b,n):
    mask=sum(1<<(2*i) for i in range(n))
    return (((a&mask)&(b>>1)).bit_count()+((b&mask)&(a>>1)).bit_count())%2

def quadratic(a,n):
    return sum(((a>>(2*i))&3)==3 for i in range(n))%2

def lagrangians(n):
    S={frozenset({0})}
    for _ in range(n):
        nxt=set()
        for L in S:
            for v in range(1,1<<(2*n)):
                if v not in L and all(symp(u,v,n)==0 for u in L):
                    nxt.add(L|frozenset(u^v for u in L))
        S=nxt
    return S

def gaussian_binomial(n,k):
    return prod((1<<(n-i))-1 for i in range(k))//prod((1<<(k-i))-1 for i in range(k))

def check(n):
    d=1<<n
    L0=frozenset(sum(((u>>i)&1)<<(2*i) for i in range(n)) for u in range(d))
    allL=lagrangians(n)
    realL={L for L in allL if not any(quadratic(u,n) for u in L)}
    assert len(realL)==prod((1<<i)+1 for i in range(n))
    # Every nonsingular Lagrangian's even-Y kernel has exactly two singular extensions.
    for L in allL-realL:
        W=frozenset(u for u in L if not quadratic(u,n))
        assert len(W)==d//2
        assert sum(W<=R for R in realL)==2
    # Exact real overlap counts and frame second moments.
    counts=Counter(n-(len(L&L0).bit_length()-1) for L in realL)
    for k in range(n+1):
        assert counts[k]==gaussian_binomial(n,k)*(1<<(k*(k-1)//2))
    N=d*len(realL)
    overlap={k:counts[k]*(1<<k) for k in range(n+1)}
    zero=N-sum(overlap.values())
    moments=[(F(1,1<<k)-F(1,d),overlap[k]) for k in range(n+1)]+[(F(-1,d),zero)]
    assert sum(x*c for x,c in moments)==0
    assert sum(x*x*c for x,c in moments)/N==F(2,d*(d+2))*F(d-1,d)
    # Every fixed nonzero singular Pauli is in the same proportion of real Lagrangians.
    for u in range(1,d*d):
        assert F(sum(u in L for L in realL),len(realL))==(F(0) if quadratic(u,n) else F(2,d+2))
    print(f"PASS n={n}: {len(realL)} real Lagrangians, {N} real stabilizers, overlap counts {overlap}, all nonsingular extensions checked")
if __name__=="__main__":
    for n in range(1,5):check(n)
