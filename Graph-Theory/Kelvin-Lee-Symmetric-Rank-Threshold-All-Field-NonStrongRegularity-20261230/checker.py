#!/usr/bin/env python3
from itertools import product
from collections import Counter
from math import prod

def field(q):
    if q in (4,8):
        mod={4:7,8:11}[q]
        def add(a,b): return a^b
        def neg(a): return a
        def mul(a,b):
            c=0
            while b:
                if b&1: c^=a
                a<<=1
                if a&q: a^=mod
                b>>=1
            return c
    else:
        def add(a,b): return (a+b)%q
        def neg(a): return (-a)%q
        def mul(a,b): return (a*b)%q
    inv=[0]+[next(b for b in range(1,q) if mul(a,b)==1) for a in range(1,q)]
    A=[[add(a,b) for b in range(q)] for a in range(q)]
    M=[[mul(a,b) for b in range(q)] for a in range(q)]
    return A,M,[neg(a) for a in range(q)],inv

def rank(x,A,M,neg,inv):
    d=len(x); r=0
    for j in range(d):
        p=next((i for i in range(r,d) if x[i][j]),None)
        if p is None: continue
        x[r],x[p]=x[p],x[r]
        f=inv[x[r][j]]
        x[r]=[M[f][v] for v in x[r]]
        for i in range(r+1,d):
            f=neg[x[i][j]]
            if f:
                x[i]=[A[a][M[f][b]] for a,b in zip(x[i],x[r])]
        r+=1
    return r

def gaussian(n,k,q):
    if not 0<=k<=n: return 0
    a=prod(q**(n-i)-1 for i in range(k)); b=prod(q**(k-i)-1 for i in range(k))
    assert a%b==0
    return a//b

def ns(r,q):
    a=1
    for i in range(1,r+1):
        a*=q**i-(i%2)
    return a

total=0; cases=0; rank_bins=0
for q,mmax in [(2,5),(3,4),(4,3),(5,3),(8,2)]:
    fielddata=field(q)
    for m in range(1,mmax+1):
        upper=[(i,j) for i in range(m) for j in range(i,m)]
        tbl=Counter()
        for vals in product(range(q), repeat=len(upper)):
            x=[[0]*m for _ in range(m)]
            for (i,j),v in zip(upper,vals):
                x[i][j]=x[j][i]=v
            r=rank(x,*fielddata)
            tbl[r,vals[0]]+=1
        fsum=0
        for r in range(m+1):
            assert sum(tbl[r,a] for a in range(q))==gaussian(m,r,q)*ns(r,q)
            assert all(tbl[r,a]==tbl[r,1] for a in range(1,q))
            actual=tbl[r,0]-tbl[r,1]
            expected=(1 if r%2==0 else -1)*gaussian(m-1,r-r%2,q)*ns(r-r%2,q)
            assert actual==expected,(q,m,r,actual,expected)
            fsum+=actual
            assert fsum==(expected if r%2==0 else 0)
            rank_bins+=1
        assert fsum==0
        count=q**len(upper); total+=count; cases+=1
        print(q,m,count)
bounds=0
for q in (2,3,4,5,7,8,9,11,13,16,25,27,32,49,64,81,125):
    for k in range(2,26):
        for m in (4*k-1,4*k):
            n=q**(m*(m+1)//4)
            F=gaussian(m-1,2*k,q)*ns(2*k,q)
            E=k*(2*m-2*k-1)
            assert E-m*(m+1)//4==2*k*(k-1)
            assert 3*F>=q**E and F>n+1
            bounds+=1
print("PASS",cases,"field/dimension cases",total,"literal matrices",rank_bins,"rank bins",bounds,"exact large-parameter bounds")
