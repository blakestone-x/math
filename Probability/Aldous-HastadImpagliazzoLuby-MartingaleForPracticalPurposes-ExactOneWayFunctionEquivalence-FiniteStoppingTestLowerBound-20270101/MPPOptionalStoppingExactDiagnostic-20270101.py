#!/usr/bin/env python3
"""Finite exact diagnostics; no cryptographic security inference."""
from fractions import Fraction as F
from collections import defaultdict
from itertools import product
from random import Random
import json

def null_vector(rows, inds):
    a = [[F(row[j]) for j in inds] for row in rows]
    p = []
    i = 0
    for j in range(len(inds)):
        q = next((q for q in range(i,len(a)) if a[q][j]),None)
        if q is None: continue
        a[i],a[q]=a[q],a[i]
        d=a[i][j]
        a[i]=[v/d for v in a[i]]
        for k in range(len(a)):
            if k!=i and a[k][j]:
                d=a[k][j]
                a[k]=[u-d*v for u,v in zip(a[k],a[i])]
        p.append(j); i+=1
        if i==len(a): break
    free=next((j for j in range(len(inds)) if j not in p),None)
    if free is None:return None,len(p)
    z=[F(0)]*len(inds);z[free]=F(1)
    for i,j in enumerate(p):z[j]=-a[i][free]
    return z,len(p)

def vertex(rows,n):
    x=[F(0)]*n
    while True:
        ids=[i for i,v in enumerate(x) if abs(v)<1]
        if not ids: break
        z,r=null_vector(rows,ids)
        if z is None:break
        t=min((1-x[j])/v if v>0 else (-1-x[j])/v
              for j,v in zip(ids,z) if v)
        assert t>0
        for j,v in zip(ids,z):x[j]+=t*v
        assert all(abs(v)<=1 for v in x)
        assert all(sum(u*v for u,v in zip(row,x))==0 for row in rows)
    return x

rng=Random(20270101)
cases=0
for h in range(2,7):
    n=2**h
    for m in range(min(7,n)):
        for rep in range(3):
            rows=[[F(1)]*n]+[[F(rng.randrange(5),4) for _ in range(n)] for _ in range(m)]
            x=vertex(rows,n)
            assert sum(x)==0
            assert all(sum(u*v for u,v in zip(row,x))==0 for row in rows)
            assert sum(abs(v)<1 for v in x)<=m+1
            assert sum(max(v,0) for v in x)/n/4>=max(F(0),F(n-m-1,8*n))
            cases+=1

fixtures=0
records=0
for n in range(1,6):
    m=1
    while m<4*n:m*=2
    counts=defaultdict(list)
    for seed in product([0,1],repeat=n):
        y=tuple((seed[i%n]+(i//n)%2)%2 for i in range(m))
        for j in range(m):
            counts[j,y[:j]].append(2*y[j]-1)
    total=(2**n)*m
    mean1=F(0);mean2=F(0);gain=F(0);mean_abs=F(0);replica=F(0);d2=F(0)
    price_records={}
    for (j,pre),bits in counts.items():
        d=F(sum(bits),len(bits));w=F(len(bits),total)
        mean_abs+=w*abs(d);d2+=w*d*d
        replica+=w*sum(F(u*v,len(bits)**2) for u in bits for v in bits)
        for b in bits:
            for R,S in product([-1,1],repeat=2):
                padded=pre+(0,)*(m-len(pre))
                number=j
                for bit in padded+(int(R>0),):number=2*number+bit
                denom=2**((m.bit_length()-1)+m+1)
                c=F(number,denom)
                assert 0<=c<1
                x1=F(1,2)+F(S,16)*(F(1,2)+c/2)
                x2=x1+F(R*b,4)
                assert 0<=x1<=1 and 0<=x2<=1
                prev=price_records.setdefault(x1,(j,pre,R,S))
                assert prev==(j,pre,R,S)
                wt=F(1,4*total)
                mean1+=wt*x1;mean2+=wt*x2
                if R*d>0:gain+=wt*F(R*b,4)
                records+=1
    assert mean1==mean2==F(1,2)
    assert mean_abs>=F(3,4)
    assert gain==mean_abs/8>=F(3,32)
    assert d2==replica
    fixtures+=1
print(json.dumps({"exact_cube_fixtures":cases,"masked_price_fixtures":fixtures,"masked_price_records":records,"conditional_replica_identity":"PASS","result":"PASS"},sort_keys=True))
