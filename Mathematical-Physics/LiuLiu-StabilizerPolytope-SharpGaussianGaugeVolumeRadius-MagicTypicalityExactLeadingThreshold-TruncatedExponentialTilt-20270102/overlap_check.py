"""Integer-only independently replayable stabilizer overlap counting diagnostic."""
from collections import Counter
from fractions import Fraction as F
from math import prod

def symp(a,b,n):
    mask=sum(1<<(2*i) for i in range(n))
    return (((a&mask)&(b>>1)).bit_count()+((b&mask)&(a>>1)).bit_count())%2

def lagrangians(n):
    spaces={frozenset({0})}
    for _ in range(n):
        nxt=set()
        for L in spaces:
            for v in range(1,1<<(2*n)):
                if v not in L and all(symp(v,u,n)==0 for u in L):
                    nxt.add(L|frozenset(u^v for u in L))
        spaces=nxt
    return spaces

def gaussian_binomial(n,k):
    return prod((1<<(n-i))-1 for i in range(k))//prod((1<<(k-i))-1 for i in range(k))

def check(n):
    d=1<<n
    L0=frozenset(sum(((u>>i)&1)<<(2*i) for i in range(n)) for u in range(d))
    Ls=lagrangians(n)
    assert len(Ls)==prod((1<<i)+1 for i in range(1,n+1))
    lp=Counter(n-(len(L&L0).bit_length()-1) for L in Ls)
    for k in range(n+1):
        assert lp[k]==gaussian_binomial(n,k)*(1<<(k*(k+1)//2))
    N=d*len(Ls)
    # For an intersection of dimension n-k, 2^k compatible sign assignments.
    cnt={k:lp[k]*(1<<k) for k in range(n+1)}
    zero=N-sum(cnt.values())
    a=F(1,d*(d+1));r2=F(d-1,d)
    p=[(F(1,1<<k)-F(1,d),cnt[k]) for k in range(n+1)]
    p.append((F(-1,d),zero))
    assert sum(v*c for v,c in p)==0
    assert sum(v*v*c for v,c in p)/N==a*r2
    print(f"PASS n={n}: {len(Ls)} Lagrangians, {N} states, overlap counts {cnt}, zero={zero}")
if __name__=="__main__":
    for n in range(1,5):check(n)
