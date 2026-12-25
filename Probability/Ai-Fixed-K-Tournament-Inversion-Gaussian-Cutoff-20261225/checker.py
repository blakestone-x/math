from itertools import combinations
from math import comb
from fractions import Fraction
checks=0
for n in range(4,7):
    edges=list(combinations(range(n),2));m=len(edges)
    full=(1<<m)-1
    cuts=set()
    for S in range(1<<n):
        cuts.add(sum(1<<i for i,(a,b) in enumerate(edges) if ((S>>a)^(S>>b))&1))
    for k in range(2,n-1):
        K=[]
        for X in combinations(range(n),k):
            Q=set(X);K.append(sum(1<<i for i,(a,b) in enumerate(edges) if a in Q and b in Q))
        den=len(K)
        annih=set(cuts) if k%2 else {0}
        extended=annih | {a^full for a in annih}
        if comb(k,2)%2==0:annih=extended
        for F in range(1<<m):
            q=sum((F&X).bit_count()%2 for X in K)
            assert (q==0)==(F in annih),(n,k,F)
            assert (q==0 or q==den)==(F in extended),(n,k,F)
            checks+=1
        for e,f in combinations(range(m),2):
            L=len(set(edges[e]+edges[f]))
            pk=Fraction(comb(n-L,k-L),den) if k>=L else 0
            p=Fraction(comb(n-2,k-2),den)
            q=Fraction(sum((((1<<e)|(1<<f))&X).bit_count()%2 for X in K),den)
            assert q==2*p-2*pk
            checks+=1
print("Exact fixed-k annihilator/constant-parity and pair Fourier identities:",checks,"PASS")
