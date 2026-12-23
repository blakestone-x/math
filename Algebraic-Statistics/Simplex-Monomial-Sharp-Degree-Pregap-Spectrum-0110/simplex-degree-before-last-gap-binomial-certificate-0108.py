"""Exact finite binomial-shift certificates for degree formula through last gap."""
from math import comb

def C(n,k):
    return comb(n,k) if 0 <= k <= n else 0

def convolution(p,q):
    r=[0]*(len(p)+len(q)-1)
    for i,a in enumerate(p):
        for j,b in enumerate(q):
            r[i+j]+=a*b
    return r

def product(ds):
    p=[1]
    for d in ds:
        p=convolution(p,[1]*(d+1))
    return p

def shifted_coefficients(delta,r0):
    """sum delta_j C(r0+h,j) = sum B_i C(h,i)."""
    L=len(delta)-1
    return [sum(delta[j]*C(r0,j-i) for j in range(i,L+1))
            for i in range(L+1)]

rank=leaf=0
for L in range(2,29):
    r0=(L+2)*(L+1)//2+1
    delta=[1-C(L-2,j)-2*C(L-2,j-1) for j in range(L+1)]
    B=shifted_coefficients(delta,r0)
    assert B[0]>0 and all(b>=0 for b in B), (L,B)
    rank+=1
for L in range(2,33):
    r0=(L+2)*(L+1)//2+1
    for t in range(1,L):
        first=product([t]+[1]*(L-t))
        a=L-t
        c,b=divmod(L,a)
        latter=product([c+1]*b+[c]*(a-b))
        delta=[u-v for u,v in zip(first,latter)]
        B=shifted_coefficients(delta,r0)
        assert B[0]>0 and all(v>=0 for v in B), (L,t,B)
        leaf+=1
assert (rank,leaf)==(27,496)
print(f"PASS: {rank} rank and {leaf} leaf binomial-shift certificates")