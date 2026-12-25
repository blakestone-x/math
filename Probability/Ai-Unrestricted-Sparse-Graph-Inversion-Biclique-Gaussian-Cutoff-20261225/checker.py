#!/usr/bin/env python3
from itertools import combinations
def rank(rows,n):
    rows=rows[:]; r=0
    for c in range(n):
        q=next((i for i in range(r,n) if rows[i]>>c&1),None)
        if q is None: continue
        rows[r],rows[q]=rows[q],rows[r]
        for i in range(r+1,n):
            if rows[i]>>c&1: rows[i]^=rows[r]
        r+=1
    return r
def biclique(rows,n):
    active=[i for i in range(n) if rows[i]]
    if not active:return False
    v=active[0]; B=rows[v]
    A=sum(1<<i for i in active if not (B>>i&1))
    return all(rows[i]==(B if A>>i&1 else A) for i in active)
checks=0
for n in range(2,7):
    es=list(combinations(range(n),2)); m=len(es)
    qm=[sum((1<<j) for j,(a,b) in enumerate(es) if (x>>a&1) and (x>>b&1)) for x in range(1<<n)]
    for f in range(1<<m):
        rows=[0]*n
        for j,(a,b) in enumerate(es):
            if f>>j&1:rows[a]|=1<<b;rows[b]|=1<<a
        r=rank(rows,n)
        u=sum(1-2*((f & x).bit_count()%2) for x in qm)
        assert r%2==0
        assert u==0 or u*u==(1<<(2*n-r))
        if r==2:assert u==((1<<(n-1)) if biclique(rows,n) else 0)
        if f: assert sum(bool(x) for x in rows)<=max(x.bit_count() for x in rows)*r
        checks+=1
print("PASS",checks,"exact finite graph Fourier/rank/motif checks")
