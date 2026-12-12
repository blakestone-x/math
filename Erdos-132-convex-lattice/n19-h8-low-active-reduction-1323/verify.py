"""Finite diagonal-only companion for the four-active obstruction."""
from itertools import combinations
from collections import Counter

H=range(8)
def pairs(X):
    return tuple(combinations(sorted(X),2))

def compatible(G,x,y):
    if set(x)&set(y):return True
    i,j,k,l=sorted(x+y)
    diagonals=((i,k),(j,l))
    if x in diagonals:return True
    return sum(p in G for p in diagonals)>=1+(x in G)+(y in G)

def count():
    histogram=Counter()
    for A in combinations(H,4):
        if A[0]!=0:continue
        B=set(H)-set(A)
        for m in (2,3):
            for G in combinations(pairs(A),m):
                if set().union(*G)!=set(A):continue
                if not all(compatible(G,x,y) for x,y in combinations(G,2)):continue
                P=[p for p in pairs(H) if p not in G and
                   all(compatible(G,p,q) for q in G)]
                for k in (2,3):
                    for L in combinations([p for p in P if set(p)<=B],k):
                        if not any(not set(x)&set(y) for x,y in combinations(L,2)):continue
                        if not all(compatible(G,x,y) for x,y in combinations(L,2)):continue
                        covers=[set(A)|set(t) for t in pairs(B)
                                if all(set(x)&set(t) for x in L)]
                        assert covers
                        pool=[x for x in P if not set(x)<=B and
                              all(compatible(G,x,y) for y in L)]
                        def visit(M,J):
                            e=min(sum(set(x)<=C for x in M) for C in covers)
                            histogram[m,k,e]+=1
                            for i,x in enumerate(J):
                                visit(M+(x,),[y for y in J[i+1:] if compatible(G,x,y)])
                        visit(L,pool)
    for m in (2,3):
        for k in (2,3):
            print(m,k,[histogram[m,k,e] for e in range(5)])
    print("total",sum(histogram.values()),"largest minimum",max(e for m,k,e in histogram))
    assert max(e for m,k,e in histogram)==4

count()

