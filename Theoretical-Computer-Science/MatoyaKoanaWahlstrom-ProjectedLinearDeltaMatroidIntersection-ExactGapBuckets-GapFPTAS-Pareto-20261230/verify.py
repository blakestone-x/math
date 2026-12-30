#!/usr/bin/env python3
"""Exact checks of principal-test Pfaffian buckets, blossom taxes, public labels."""
from fractions import Fraction as F
from collections import defaultdict
from itertools import combinations,product
from random import Random
from math import floor,ceil
rng=Random(20261230)

def terms(vertices,entries):
    if not vertices:
        yield 1,(),0;return
    u=vertices[0]
    for j,v in enumerate(vertices[1:],1):
        for coeff,var,cost in entries.get((u,v),()):
            for b,Q,c in terms(vertices[1:j]+vertices[j+1:],entries):
                yield coeff*b*(-1 if j%2==0 else 1), Q+(() if var<0 else (var,)),cost+c

def check(m,C,a,costs,T,H,prices,K,L=None):
    n=2*m+len(T); q=len(H)
    if L is None:L=n*(q+1)+1
    slack={}
    for e,val in C.items():
        u,v=e
        s=a[u]+a[v]-sum(p for h,p in zip(H,prices) if (u in h)!=(v in h))
        assert s>=0
        slack[e]=s
    QH=[floor(L*min(p,K+1)) for p in prices]
    C0=sum(QH)
    const={e:[(val,-1,0)] for e,val in C.items()}
    E={}
    for (u,v),val in C.items():
        ce=floor(L*min(slack[u,v],K+1))+sum(z for h,z in zip(H,QH) if (u in h)!=(v in h))
        E[u,v]=[(val,-1,ce)]
    for i in range(m):
        E.setdefault((2*i,2*i+1),[]).append((1,i,0))
    old=defaultdict(int);raw=defaultdict(int);bucket=defaultdict(int)
    count=0
    for sign,Q,cc in terms(tuple(range(n)),E):
        Q=tuple(sorted(Q)); Z=set(range(m))-set(Q)
        d=sum(2*costs[i] for i in Z)
        D=cc-C0; assert D>=0
        assert (d<=K)==(D<=L*K)
        if d<=K:
            assert ceil(F(D,L))==d
            bucket[d,Q]+=sign
        old[d,Q]+=sign;raw[D,Q]+=sign
        count+=1
    # All coefficients agree (including zeros) in the bucket window.
    assert all(bucket[k]==v for k,v in old.items() if k[0]<=K)
    assert all(old[k]==v for k,v in bucket.items())
    # C[T+Z] direct principal Pfaffian confirms nonzero iff.
    for mask in range(1<<m):
        Z=[i for i in range(m) if mask>>i&1]
        Q=tuple(i for i in range(m) if i not in Z)
        vs=tuple(sorted(list(T)+[j for i in Z for j in (2*i,2*i+1)]))
        direct=sum(s for s,Q0,c in terms(vs,const))
        d=sum(2*costs[i] for i in Z)
        assert abs(old[d,Q])==abs(direct)
    return count,raw,bucket

C={(0,1):1,(2,3):1,(0,2):1,(1,3):1}
a=[1+F(1,7),1-F(1,7),1+F(1,11),1-F(1,11)]
cnt,raw,bucket=check(2,C,a,[1,1],(),[],[],4,L=3)
assert raw[11,()]!=0 and raw[12,()]!=0
assert raw[11,()]+raw[12,()]==bucket[4,()]==0
print("Parallel mate-entry invalid-set raw coefficients D=11,12:",raw[11,()],raw[12,()])
print("Decoded pair gap 4 coefficient:",bucket[4,()])

# Ordinary-state-style exact tests with one positive-price blossom, genuine
# nonsingular bud/tip block, and real-pair-complete blossom membership.
total=cnt;cases=0
for _ in range(110):
    m=rng.randrange(2,6);bud,tip=2*m,2*m+1
    T=(bud,tip); H=[frozenset((0,1,tip))]; price=F(1,3)
    costs=[rng.randrange(1,7) for i in range(m)]
    a=[]
    for c in costs:
        off=F(rng.randrange(-9,10),37)
        a.extend([c+off,c-off])
    a.extend([F(1,7),price-F(1,7)])
    C={(bud,tip):1}
    for u,v in combinations(range(2*m+2),2):
        if (u,v)==(bud,tip):continue
        if (u==tip or v==tip) and (u not in H[0] or v not in H[0]):continue
        if (u==bud or v==bud) and (u in H[0] or v in H[0]):continue
        if rng.randrange(3)==0:
            val=rng.choice([-2,-1,1,2]);C[u,v]=val
    # force a mate entry to exercise parallel constant + variable.
    C[0,1]=1
    K=rng.randrange(0,2*sum(costs)+1)
    count,_,_=check(m,C,a,costs,T,H,[price],K)
    cases+=1;total+=count
print("Positive-price blossom synthetic states:",cases)
print("Exact Pfaffian term / bucket checks:",total)

# Source public choice and label XOR, signed costs and factor two.
xor=0
for n in range(1,6):
    for f,p,Q in product(range(1<<n),repeat=3):
        G=f^(((1<<n)-1)^Q)
        X=G^p
        # p corresponds to positive original weights.
        w=[(i+1)*(1 if p>>i&1 else -1) for i in range(n)]
        c=sum(2*abs(w[i]) for i in range(n) if G>>i&1)
        assert c==2*(sum(w[i] for i in range(n) if p>>i&1)-sum(w[i] for i in range(n) if X>>i&1))
        for label in ([i+2 for i in range(n)],[-(i+2) for i in range(n)]):
            toggle=((1<<n)-1)^f^p
            want=sum(label[i] for i in range(n) if X>>i&1)
            got=sum(label[i] for i in range(n) if toggle>>i&1)+sum((-label[i] if toggle>>i&1 else label[i]) for i in range(n) if Q>>i&1)
            assert got==want
            assert (got-want)%7==0
        xor+=1
print("Exact public factor-two / label XOR tests:",xor)
print("ALL CHECKS PASS")
