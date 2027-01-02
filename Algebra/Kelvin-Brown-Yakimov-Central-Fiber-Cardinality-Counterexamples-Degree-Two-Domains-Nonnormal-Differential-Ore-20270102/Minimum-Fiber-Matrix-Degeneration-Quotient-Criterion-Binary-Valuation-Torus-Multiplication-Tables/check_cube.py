#!/usr/bin/env python3
"""Exact rational check of the six-label J^3=0 cube support family."""
from fractions import Fraction as Q
from itertools import product
import json

A,B,C=range(2),range(2,4),range(4,6)
triples=list(product(A,B,C))
parity=[(-1)**(a+b+c) for a,b,c in triples]
edges=list(product(A,B))+list(product(B,C))+list(product(A,C))
index={e:i for i,e in enumerate(edges)}
M=[]
for a,b,c in triples:
    row=[0]*len(edges)
    row[index[a,b]]=1;row[index[b,c]]=1;row[index[a,c]]=-1
    M.append(row)

def solve(rows,rhs,n):
    m=[[Q(x) for x in row]+[Q(y)] for row,y in zip(rows,rhs)]
    pivot=[];i=0
    for j in range(n):
        r=next((r for r in range(i,len(m)) if m[r][j]),None)
        if r is None:continue
        m[i],m[r]=m[r],m[i];q=m[i][j];m[i]=[x/q for x in m[i]]
        for r in range(len(m)):
            if r!=i and m[r][j]:
                q=m[r][j];m[r]=[a-q*b for a,b in zip(m[r],m[i])]
        pivot.append(j);i+=1
    if any(not any(row[:n]) and row[n] for row in m):return None,len(pivot)
    sol=[Q(0)]*n
    for r,j in enumerate(pivot):sol[j]=m[r][n]
    return sol,len(pivot)

base={(i,j):Q(0 if i==j else 1 if (i,j) in index and (i in A and j in B or i in B and j in C) else 2 if i in A and j in C else 4) for i,j in product(range(6),repeat=2)}
count=fullj2=feasj2=rankproper=gapchecks=0
for support in range(256):
    active=[i for i in range(8) if support>>i&1]
    missing=[i for i in range(8) if not support>>i&1]
    plus=sum(parity[i]==1 for i in missing);minus=len(missing)-plus
    feasible=not missing or plus>0 and minus>0
    all_targets=all(any(support>>i&1 for i,(aa,b,cc) in enumerate(triples) if aa==a and cc==c) for a,c in product(A,C))
    fullj2+=all_targets
    _,rk=solve([M[i] for i in active],[0]*len(active),len(edges))
    assert rk==min(len(active),7)
    if len(active)<8:rankproper+=1
    if not feasible:
        assert bool(missing) and (plus==0 or minus==0)
        continue
    count+=1;feasj2+=all_targets
    gaps=[0 if i in active else minus if parity[i]==1 else plus for i in range(8)]
    sol,r=solve(M,gaps,len(edges));assert sol is not None and r==7
    assert all(sum(Q(z)*q for z,q in zip(row,sol))==g for row,g in zip(M,gaps))
    bound=max(map(abs,sol),default=0)
    eps=Q(1,1)/(1+6*bound)
    w={e:base[e]+eps*sol[index[e]] if e in index else base[e] for e in base}
    assert all(q>0 for (a,b),q in w.items() if a!=b)
    for a,b,c in product(range(6),repeat=3):
        if a==b or b==c:continue
        gap=w[a,b]+w[b,c]-w[a,c]
        if (a,b,c) in triples and support>>triples.index((a,b,c))&1:
            assert gap==0
        else:assert gap>0
        gapchecks+=1
assert (count,fullj2,feasj2,rankproper)==(226,81,51,255)
print(json.dumps(dict(status="PASS",support_patterns=256,realizable_supports=count,all_four_J2_supports=fullj2,realizable_all_four_J2=feasj2,proper_subsets_rank_checked=rankproper,exact_triangle_checks=gapchecks),indent=2))
