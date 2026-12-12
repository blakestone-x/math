"""Immediate-entry census with exact one-pick recursion. Assertions required."""
from functools import lru_cache
from itertools import combinations
assert __debug__

@lru_cache(None)
def works(A,L):
    if not A:return L>=0
    if L<0 or L>A[0]:return False
    for u in A:
        if not any(works(tuple(i for i in A if i!=u and i!=v),L-u+v)
                   for v in A if v!=u and L-u+v>=0):
            return False
    return True

def prep(A,d):
    yield ()
    for i,x in enumerate(A):
        if x>=d:return
        for Q in prep(A[i+1:],d-x):
            yield (x,)+Q

hits=0
for N in range(5,31):
    legal=pruned=ok=0
    replies=set()
    for r in range(2,N+1):
        S=tuple(i for i in range(2,N+1) if i!=r)
        d=r-1
        for z in S:
            for C in prep(tuple(i for i in S if i<z),d):
                L=sum(C)+z-d
                if L<0:continue
                A=tuple(x for x in S if x!=z and x not in C)
                if not A or len(A)%2:continue
                legal+=1
                # The elementary k <= L <= minimum condition only.
                if not len(A)//2<=L<=A[0]:continue
                pruned+=1
                if works(A,L):
                    ok+=1
                    replies.add(r)
    assert (N<=12 or not ok)
    if N==12:assert replies=={12} and ok==1
    hits+=ok
    print('N',N,'blocks',legal,'elementary survivors',pruned,'safe',ok,'replies',sorted(replies))
print('PASS: safe blocks',hits)

checked=good=0
for n in range(1,5):
    for A in combinations(range(1,16),2*n):
        D=sum(y-x for x,y in zip(A[::2],A[1::2]))
        for L in range(D,A[0]+1):
            checked+=1
            if works(A,L):
                good+=1
                assert A[0]>=2*n+A[1]-A[0]-2+(L-D)%2
print('PASS: arbitrary-support tests',checked,'feasible',good)
