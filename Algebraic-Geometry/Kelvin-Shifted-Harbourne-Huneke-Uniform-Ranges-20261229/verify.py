"""Exact combinatorial and modular checks for the sufficient cardinality ranges."""
from math import comb
from itertools import combinations,product

checks=0
for N in range(4,101):
 for a in range(9,101):
  assert comb(N+((N+1)*(a-1))//2,N)>=(a+1)**N
  checks+=1
print('Exact large-cardinality grid cutoff checks:',checks)

def rank(A,q):
    A=[list(x) for x in A];r=0
    for j in range(len(A[0])):
        pivot=next((i for i in range(r,len(A)) if A[i][j]%q),None)
        if pivot is None:continue
        A[r],A[pivot]=A[pivot],A[r];z=pow(A[r][j]%q,-1,q);A[r]=[(x*z)%q for x in A[r]]
        for i in range(r+1,len(A)):
            z=A[i][j]%q
            A[i]=[(x-z*y)%q for x,y in zip(A[i],A[r])]
        r+=1
    return r
systems=0
for N in range(3,6):
 E=list(combinations(range(N),2))
 for bit in range(1<<len(E)):
    pairs=[e for i,e in enumerate(E) if bit>>i&1]
    if any(all(e in pairs for e in combinations(t,2)) for t in combinations(range(N),3)):continue
    supports=[set()]+[{i} for i in range(N)]+[set(e) for e in pairs]
    B=[[int(t<=u) for t in supports] for u in supports]
    for q in (2,3,5):assert rank(B,q)==len(supports);systems+=1
print('Exact Boolean-point evaluation-rank systems:',systems)
