"""Exact checks of the positive split and the conditional exceedance count."""
from math import comb,factorial
from fractions import Fraction as F
from itertools import product
from collections import Counter
LIM=10
p=[F(1)]+[F(0)]*LIM
for k in range(2,LIM+1):
    for n in range(k,LIM+1):
        p[n]+=p[n-k]/factorial(k)
u=p[:]; u[0]-=1; u[1]+=1
a=[sum(u[:i+1]) for i in range(LIM+1)]
assert a[0]==0
def compositions(n,k):
    if k==1:
        yield (n,)
        return
    for x in range(n+1):
        for q in compositions(n-x,k-1):yield (x,)+q
def prod(a):
    out=F(1)
    for x in a:out*=x
    return out
nchecks=0
for n in range(1,LIM+1):
    for k in range(1,min(n,4)+1):
        whole=Counter(); split=Counter()
        for sizes in compositions(n,k):
            if min(sizes)>0:whole[max(sizes)]+=prod(a[j] for j in sizes)
        for S in range(k,n+1):
            for shifts in compositions(S,k):
                if min(shifts)==0:continue
                w=prod(u[i] for i in shifts)
                for xs in compositions(n-S,k):split[max(i+x for i,x in zip(shifts,xs))]+=w
        for m in range(n+1):
            assert whole[m]==split[m]
            nchecks+=1
checks=0
for n in range(12):
    for k in range(1,5):
        parts=list(compositions(n,k))
        for L in range(n+1):
            for j in range(k+1):
                def fac(v):
                    return prod(range(v-j+1,v+1)) if v>=j else 0
                actual=sum(fac(sum(x>L for x in q)) for q in parts)
                R=n-j*(L+1)
                expected=fac(k)*(comb(R+k-1,k-1) if R>=0 else 0)
                assert actual==expected
                checks+=1
print(f'PASS {nchecks} exact marked maximum coefficients and {checks} weak-composition factorial moment identities.')
