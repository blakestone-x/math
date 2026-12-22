"""Exact checks for the complete length-two D-finiteness dichotomy."""
from mesh_counters import *
from itertools import combinations
cells=list((i,j) for i in range(3) for j in range(3))
local={(0,0),(0,1),(1,0),(1,1)}
def restricted(T):return any(a[0]==b[0] or a[1]==b[1] for a,b in combinations(T,2))
def mono(T,n):
    if not(T & {(0,0),(1,1)}):return tuple(range(1,n+1))
    assert not(T & {(0,1),(1,0)})
    return tuple(range(n,0,-1))
counts=Counter()
H=perms(7)
# Compute all increasing-pair occupied-cell masks once; reuse for each shade mask.
pre={}
for n in range(1,8):
    rows=[]
    for p in set.union(*H[n].values()):
        occ=[]
        for i,j in combinations(range(n),2):
            if p[i]>=p[j]:continue
            b=0
            for h in range(n):
                if h in (i,j):continue
                a=int(i<h)+int(j<h)
                c=int(p[i]<p[h])+int(p[j]<p[h])
                b|=1<<(3*a+c)
            occ.append(b)
        rows.append(occ)
    pre[n]=rows
for b in range(512):
    R=frozenset(c for i,c in enumerate(cells) if b>>i&1)
    A=R&local
    B={(i-1,j-1) for i,j in R if i>=1 and j>=1}
    ra,rb=restricted(A),restricted(B)
    counts[(ra,rb)]+=1
    if not(ra or rb):
        p=mono(A,6)+tuple(t+6 for t in mono(B,6))
        assert literal(p,(1,2),R)>=36
    else:
        for n in range(1,8):
            for occ in pre[n]:
                assert sum(not (v&b) for v in occ)<=2*n,(R,n)
        if ra:assert (0,0) in R or (1,1) in R
        if rb:assert (2,2) in R or (1,1) in R
assert counts[False,False]==116 and sum(counts.values())==512
print('PASS 512 increasing masks, restricted flags:',dict(counts))
print('116 quadratic witnesses with 36+ occurrences on length12; remaining396 all separable hosts to7 satisfy ≤2n.')
