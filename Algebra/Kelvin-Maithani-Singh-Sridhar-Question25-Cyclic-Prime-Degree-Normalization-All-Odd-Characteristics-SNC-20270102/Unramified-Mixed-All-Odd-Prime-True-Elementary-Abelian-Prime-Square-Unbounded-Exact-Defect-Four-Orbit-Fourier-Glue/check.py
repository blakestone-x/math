#!/usr/bin/env python3
"""Finite arithmetic diagnostic, not a substitute for the proof."""
from math import comb, factorial
from itertools import product, combinations_with_replacement

PRIMES=(3,5,7,11,13,17,19,23)
moments=0; vectors=0; floors=0; socles=0
def rank(rows,p):
    a=[list(map(lambda x:x%p,r)) for r in rows]; r=0
    for j in range(len(a[0])):
        k=next((i for i in range(r,len(a)) if a[i][j]),None)
        if k is None: continue
        a[r],a[k]=a[k],a[r]; inv=pow(a[r][j],-1,p)
        a[r]=[(x*inv)%p for x in a[r]]
        for i in range(len(a)):
            if i!=r:
                c=a[i][j]; a[i]=[(x-c*y)%p for x,y in zip(a[i],a[r])]
        r+=1
        if r==len(a): break
    return r

for p in PRIMES:
    m=(p-1)//2
    for l in range(1,p):
        assert sum(l*i//p for i in range(1,p))==(l-1)*m
        floors+=1
    for d in range(1,p):
        for e in range(d+1):
            a=sum(pow(l,-d,p)*comb(l,e) for l in range(1,p))%p
            expect=(p-1)*pow(factorial(d),-1,p)%p if e==d else 0
            if e==0 and d==p-1: expect=p-1
            assert a==expect
            moments+=1
    lines=[(1,0),(0,1),(1,1),(1,p-1)]+[(1,t) for t in range(2,p-1)]
    assert len(lines)==p+1
    for d in range(1,p):
        cols=[tuple(comb(d,k)*pow(a,d-k,p)*pow(b,k,p)%p for k in range(d+1)) for a,b in lines]
        assert rank(cols,p)==d+1
        assert rank(cols[:4],p)==min(4,d+1)
        if d>=3:
            assert rank(cols[:d+1],p)==d+1
        vectors+=1
    for n in range(4):
        exps=[0]+[(m+1)**i for i in range(1,n+1)]
        N=max(2,max(exps)+1)
        target={e:0 for e in exps}
        for c in combinations_with_replacement(range(n+1),m):
            ex=sum(exps[i] for i in c)
            if ex in target:
                expected=(0,)*(m-1)+(exps.index(ex),)
                assert c==expected
                target[ex]+=1
            for e in exps:
                xx=N*m-1-e+ex
                yy=m-1+e+m*(N-1)-ex
                assert (xx==yy==N*m-1) if ex==e else (xx>=N*m or yy>=N*m)
        assert all(count==1 for count in target.values())
        socles+=n+1
print('PASS',len(PRIMES),'primes;',floors,'floor sums;',moments,'Fourier moments;',vectors,'Veronese ranks;',socles,'powered socle isolations.')

