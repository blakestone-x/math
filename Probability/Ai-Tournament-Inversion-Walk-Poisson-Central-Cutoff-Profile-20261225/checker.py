from collections import Counter
from fractions import Fraction
from itertools import product
from math import prod
def gb(n,k):
    if not 0<=k<=n:return 0
    ans=Fraction(1)
    for j in range(k):ans*=Fraction((1<<(n-j))-1,(1<<(k-j))-1)
    assert ans.denominator==1
    return int(ans)
def rk(B,n):
    B=list(B);r=0;nr=len(B)
    for i in range(n):
        for j in range(r,nr):
            if B[j]>>i&1:
                B[r],B[j]=B[j],B[r];break
        else:continue
        for j in range(r+1,nr):
            if B[j]>>i&1:B[j]^=B[r]
        r+=1
    return r
checks=0
for h in range(1,16):
    for M in range(h+3):
        lhs=sum((-1)**g*(1<<(g*(g-1)//2))*gb(h,g) for g in range(M+1))
        rhs=(-1)**M*(1<<(M*(M+1)//2))*gb(h-1,M) if M<h else 0
        assert lhs==rhs
        checks+=1
print("q-binomial sieve identity",checks,"PASS")
checks=0
for n in range(1,6):
    pairs=[(i,j) for i in range(n) for j in range(i,n)]
    hist=Counter();off_hist={}
    for m in range(1<<len(pairs)):
        B=[0]*n; diag=0; off=0;p=0
        for l,(i,j) in enumerate(pairs):
            if i==j:
                if m>>l&1:B[i]^=1<<i;diag^=1<<i
            else:
                if m>>l&1:B[i]^=1<<j;B[j]^=1<<i;off^=1<<p
                p+=1
        d=n-rk(B,n);hist[d]+=1
        if diag:off_hist[(n-d,off)]=off_hist.get((n-d,off),0)+1
    for s in range(n+1):
        expected=Fraction(0)
        for g in range(n-s+1):
            k=s+g
            expected+=(-1)**g*(1<<(g*(g-1)//2))*gb(k,s)*gb(n,k)*Fraction(1,1<<(n*k-k*(k-1)//2))
        assert expected==Fraction(hist[s],1<<len(pairs))
        checks+=1
    # Full-column-rank Gram law projected offdiag, exact constant likelihood ratio.
    for t in range(1,min(n,3)+1):
        gh=Counter()
        for X in product(range(1<<t),repeat=n):
            if rk(X,t)!=t:continue
            off=0;p=0
            for i in range(n):
                for j in range(i+1,n):
                    if (X[i]&X[j]).bit_count()%2:off^=1<<p
                    p+=1
            gh[off]+=1
        target={off:v for (rank,off),v in off_hist.items() if rank==t}
        assert set(gh)==set(target),(n,t)
        ratios={Fraction(gh[o],target[o]) for o in gh}
        assert len(ratios)==1,(n,t,ratios)
        checks+=1
print("exact symmetric corank sieve and full-rank Gram likelihood ratio",checks,"PASS")
