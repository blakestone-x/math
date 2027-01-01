"""Exact arbitrary-prefix weighted product and normalized subset diagnostics.
Finite checks supplement the analytic uniform asymptotic, not its proof."""
from fractions import Fraction as Q
from collections import Counter
K=16
def next_layer(L,n):
    N=Counter()
    for (C,j),w in L.items():
        N[(C+(n,),j)]+=w
        N[((),j)]+=w
        for k in C:
            if j+k<=K: N[(tuple(x for x in C if x<=k),j+k)]+=w
    return N
def mul(a,b):
    c=[Q(0)]*(K+1)
    for i,x in enumerate(a):
        for j,y in enumerate(b[:K+1-i]): c[i+j]+=x*y
    return c
def part(C):
    a=[Q(1)]+[Q(0)]*K
    for k in C:
        for j in range(k,K+1):a[j]+=a[j-k]
    return a
layers={1:Counter({((),0):1})}
for n in range(1,10):layers[n+1]=next_layer(layers[n],n)
product=[Q(1,2)]+[Q(0)]*K
checks=0
for m in range(1,9):
    prefix=[Q(0)]*(K+1)
    for (C,j),w in layers[m].items():
        p=part(C)
        for k in range(K-j+1):prefix[j+k]+=w*p[k]/2**m
    assert prefix==product
    checks+=len(prefix)
    k=m
    factor=[Q(1)]+[Q(0)]*K
    for j in range(k,K+1,k):factor[j]=Q(1,2)
    product=mul(product,factor)
print("PASS",checks,"arbitrary-prefix exact weighted Euler coefficients")
# Check explicit normalized viable tail subset by integer counts.
# For tags, multiply generating factor of arbitrary preceding min runs:
# one occurrence has length h>=1 and j-cost ell. Free suffix then 2^remaining.
bound_checks=0
for n in range(2,11):
    m=n//2; room=n-m
    full=Counter()
    for (C,j),w in layers[n].items():full[j]+=w
    low=Counter()
    for (cuts,j),w in layers[m].items():
        T=Counter({(0,0):1})
        for tag in sorted(cuts,reverse=True):
            # fill count of repeated tag multiplicity, all positive lengths
            U=Counter()
            for (l0,j0),v in T.items():
                U[l0,j0]+=v
                for mult in range(1,room-l0+1):
                    if j0+mult*tag>K-j:break
                    from math import comb
                    for length in range(mult,room-l0+1):
                        U[l0+length,j0+mult*tag]+=v*comb(length-1,mult-1)
            T=U
        for (length,tagcost),v in T.items():low[j+tagcost]+=w*v*2**(room-length)
    for j in range(K+1):
        assert low[j]<=full[j],(n,m,j,low[j],full[j])
        bound_checks+=1
print("PASS",bound_checks,"exact viable-prefix subset vs complete cut-state count cases")
