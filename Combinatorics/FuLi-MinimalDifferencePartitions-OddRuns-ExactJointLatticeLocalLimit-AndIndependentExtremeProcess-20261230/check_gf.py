#!/usr/bin/env python3
"""Independent exact coefficient check of the multi-residue generating function."""
from collections import Counter
from math import isqrt

N=35

def brute(d,m):
    out=Counter()
    # Increasing actual parts, independently count maximal d-runs.
    def visit(parts, total):
        k=[0]*m
        o=[0]*m
        for p in parts:
            k[p%m]+=1
        begin=0
        for end in range(1,len(parts)+1):
            if end==len(parts) or parts[end]-parts[end-1]!=d:
                if (end-begin)%2:
                    o[parts[end-1]%m]+=1
                begin=end
        out[(total,tuple(k),tuple(o))]+=1
        start=parts[-1]+d if parts else 1
        for p in range(start,N-total+1):
            visit(parts+[p],total+p)
    visit([],0)
    return out

def gf(d,m):
    out=Counter()
    cap=max(k for k in range(N+1) if k+d*k*(k-1)//2<=N)
    # r=1,...,m (m represents residue 0).
    def visit(r,k_tot,base,ks,os,coins):
        if r>m:
            shift=base+d*k_tot*(k_tot-1)//2
            if shift>N:return
            coeff=[0]*(N-shift+1)
            coeff[0]=1
            for c in coins:
                for h in range(c,len(coeff)):
                    coeff[h]+=coeff[h-c]
            keyk=tuple([ks[-1]]+ks[:-1])
            keyo=tuple([os[-1]]+os[:-1])
            for h,v in enumerate(coeff):
                if v:out[(shift+h,keyk,keyo)]+=v
            return
        for i in range(cap-k_tot+1):
            for j in range((cap-k_tot-i)//2+1):
                k_next=k_tot+i+2*j
                b_next=base+r*i+m*i*(i-1)//2+2*r*j
                if b_next+d*k_next*(k_next-1)//2>N:
                    continue
                visit(r+1,k_next,b_next,ks+[i+2*j],os+[i],
                      coins+[m*t for t in range(1,i+1)]+[2*m*t for t in range(1,j+1)])
    visit(1,0,0,[],[],[])
    return out

for d in [1,2,3,4,6]:
    for m in range(1,d+1):
        if d%m:continue
        a,b=brute(d,m),gf(d,m)
        assert a==b,(d,m,a-b,b-a)
        print(f"d={d} m={m}: all n<= {N}, {len(a)} coefficient cells, {sum(a.values())} partitions, PASS")
print("ALL PASS")
