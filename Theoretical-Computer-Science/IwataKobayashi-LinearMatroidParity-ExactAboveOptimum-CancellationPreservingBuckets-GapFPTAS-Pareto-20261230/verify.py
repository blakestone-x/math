#!/usr/bin/env python3
"""Exact checks for cancellation-preserving buckets and the gap-oracle lifting."""
from fractions import Fraction as F
from collections import defaultdict
from itertools import combinations,product
from random import Random
from math import floor,ceil
rng=Random(20261230)

def pf_terms(vertices,edges):
    if not vertices:
        yield (1,(),0,0);return
    u=vertices[0]
    for j,v in enumerate(vertices[1:],1):
        if (u,v) not in edges: continue
        a,line,w,c=edges[u,v]
        for b,T,ww,cc in pf_terms(vertices[1:j]+vertices[j+1:],edges):
            yield ((-1 if j%2==0 else 1)*a*b, T+(() if line<0 else (line,)),w+ww,c+cc)

def bucket_case(cols,weights,pot_u,pot_v,K):
    m=len(weights);n=2+2*m;L=n//2+1
    e={}
    for i in range(2):
        for j,col in enumerate(cols):
            if col[i]:
                ee=pot_u[i]+pot_v[j]
                assert ee>=0
                e[i,2+j]=(col[i],-1,0,floor(L*min(ee,K+1)))
    for l,w in enumerate(weights):
        ee=pot_v[2*l]+pot_v[2*l+1]-w
        assert ee>=0
        e[2+2*l,3+2*l]=(-1,l,w,floor(L*min(ee,K+1)))
    W=sum(pot_u)+sum(pot_v)
    old=defaultdict(int);raw=defaultdict(int);bucket=defaultdict(int)
    checks=0
    for s,T,w,c in pf_terms(tuple(range(n)),e):
        T=tuple(sorted(T));d=W-w
        assert d>=0 and d.denominator==1
        d=int(d)
        assert (d<=K)==(c<=L*K)
        if d<=K:
            assert ceil(F(c,L))==d
            bucket[d,T]+=s
        old[d,T]+=s;raw[c,T]+=s;checks+=1
    assert all(bucket[k]==v for k,v in old.items() if k[0]<=K)
    assert all(old[k]==v for k,v in bucket.items())
    # Original coefficients agree with valid line bases.
    for i in range(m):
        T=tuple(j for j in range(m) if j!=i)
        a,b=cols[2*i];c,d=cols[2*i+1]
        coeff=old[weights[i]-weights[0],T]
        assert abs(coeff)==abs(a*d-b*c)
    return checks,old,raw,bucket

cols=[(1,0),(0,1),(1,1),(1,1),(1,0),(0,1)]
w=[0,1,2];pot_u=[F(1,25),F(-1,25)]
pot_v=[F(-1,25),F(1,25),F(1,2)+F(3,50),F(1,2)-F(3,50),F(1),F(1)]
cnt,old,raw,bucket=bucket_case(cols,w,pot_u,pot_v,1)
assert old[1,(0,2)]==bucket[1,(0,2)]==0
assert raw[4,(0,2)]!=0 and raw[5,(0,2)]!=0
assert raw[4,(0,2)]+raw[5,(0,2)]==0
print("Dependent line raw coefficients at D=4,5:",raw[4,(0,2)],raw[5,(0,2)])
print("Decoded gap-1 coefficient:",bucket[1,(0,2)])
# Many exact small support cases; cheapest identity line ensures support tight.
check=cnt
for _ in range(300):
    m=rng.randrange(3,8)
    cols=[(1,0),(0,1)]+[(rng.randrange(-2,3),rng.randrange(-2,3)) for _ in range(2*m-2)]
    weights=[0]+[rng.choice([1,2,3,17,10**10]) for _ in range(m-1)]
    a=F(rng.randrange(-3,4),50);pu=[a,-a];pv=[-a,a]
    for w in weights[1:]:
        b=F(rng.randrange(-10,11),50);pv.extend([F(w,2)+b,F(w,2)-b])
    K=rng.choice([0,1,3,17,10**10])
    c,*_=bucket_case(cols,weights,pu,pv,K)
    check+=c
print("Exact support term / bucket window checks:",check)

# Abstract exact oracle mock on arbitrary small families: purely tests lifting,
# including signed binary costs and fixed label restrictions.
singles=joint=pareto=0
for _ in range(420):
    n=rng.randrange(3,9);q=n
    family=[tuple(i for i in range(n) if (mask>>i)&1) for mask in range(1<<n) if rng.randrange(4)==0]
    if not family:continue
    labels=[rng.randrange(2) for _ in range(n)];p=rng.randrange(2)
    feas=[S for S in family if sum(labels[i] for i in S)%2==p]
    if not feas:continue
    ws=[[rng.choice([-10**12,-21,-3,0,1,7,10**12])+rng.randrange(3) for _ in range(n)] for _ in range(3)]
    def costs(w,S):return sum(w[i] for i in S)
    def obj(w):
        mu=min(costs(w,S) for S in family)
        return mu,lambda S:costs(w,S)-mu
    eps=rng.choice([F(1),F(1,3),F(1,11)])
    for w in ws:
        mu,d=obj(w);dstar=min(map(d,feas))
        if dstar==0:singles+=1;continue
        H=1
        while True:
            a=eps*H/(4*(q+1));rw=[floor(F(v)/a) for v in w]
            rmu,rd=obj(rw);K=ceil(F(H)/a)+q
            for S in family: assert abs(d(S)-a*rd(S))<=q*a
            S=min(feas,key=rd)
            if rd(S)<=K:
                assert d(S)<=(1+eps)*dstar
                break
            H*=2;assert H<=2*dstar
        singles+=1
    # Exact combined-gap/residue oracle test for arbitrary thresholds.
    Ks=[rng.choice([0,1,10,10**12,10**13]) for _ in ws]
    objs=[obj(w) for w in ws];msum,dsum=obj([sum(v) for v in zip(*ws)])
    Delta=msum-sum(mu for mu,d in objs);T=sum(Ks)
    direct=[S for S in feas if all(d(S)<=K for (_,d),K in zip(objs,Ks))]
    if Delta>T:assert not direct
    else:
        via=[]
        for S in feas:
            if dsum(S)>T-Delta:continue
            assert all(0<=d(S)<=T for _,d in objs)
            dec=[(sum(w[i]%(T+1) for i in S)-mu)%(T+1) for w,(mu,d) in zip(ws,objs)]
            assert dec==[d(S) for _,d in objs]
            if all(v<=K for v,K in zip(dec,Ks)):via.append(S)
        assert direct==via
    joint+=1
    # For a sample of feasible members, create its geometric tuple, verify
    # every accepted candidate is within all original gap bounds.
    for S in rng.sample(feas,min(5,len(feas))):
        rounded=[];targets=[]
        for w,(mu,d) in zip(ws,objs):
            g=d(S)
            if g==0: rounded.append(w);targets.append(0);continue
            H=F(1)
            while H<g:H*=1+eps/4
            a=eps*H/(8*(q+1));rounded.append([floor(F(v)/a) for v in w]);targets.append(ceil(H/a)+q)
        ds=[obj(w)[1] for w in rounded]
        passed=[R for R in feas if all(d(R)<=K for d,K in zip(ds,targets))]
        assert S in passed
        for R in passed:
            assert all(d(R)<=(1+eps)*d(S) for _,d in objs)
            pareto+=1
print("Original-weight gap FPTAS checks:",singles)
print("Simultaneous sum/residue gap checks:",joint)
print("Approximate Pareto witness checks:",pareto)
print("ALL CHECKS PASS")
