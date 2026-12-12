"""Finite companion to the inactive-hull lift. No external dependencies."""
from itertools import combinations, product
from collections import Counter

def count_contact():
    # (centers, lower bound on contacts)
    for c,n in [(5,15),(6,16)]:
        rows=[]
        for t in range(14):
            for j in range(min(c,13-t)+1):
                m=13-t+j
                if m<n:continue
                supported=13-t
                smooth=supported-j-2*(c-j)
                rows.append((supported,smooth,m))
        assert min(r[0] for r in rows)==10
        assert min(r[1] for r in rows)==(5 if c==5 else 4)
        print(c,'centers: (unsupported,junction) rows',len(rows),
              'min supported / smooth',min(r[0] for r in rows),min(r[1] for r in rows))

def masks(n):
    # labels in cyclic order; if n=5 fix a contiguous cut after the
    # first b vertices and check all possible sizes b after rotation.
    V=range(n)
    P=list(combinations(V,2))
    def crosses(p,q):
        i,j=p;k,l=q
        return i<k<j<l or k<i<l<j
    def diag(p,q):
        i,j,k,l=sorted(p+q)
        return (i,k),(j,l)
    rows=Counter()
    for m in range((n+1)//2,n):
        for G in combinations(P,m):
            if any(not 1<=sum(i in p for p in G)<=2 for i in V):continue
            if any(not set(p)&set(q) and not crosses(p,q) for p,q in combinations(G,2)):continue
            for e in range(0,n+1):
                for M in combinations([p for p in P if p not in G],e):
                    if n==5 and not any(all(i<b<=j for i,j in G+M) for b in range(1,n)):continue
                    if any(not set(p)&set(q) and not crosses(p,q) and
                           not all(d in G for d in diag(p,q)) for p,q in product(G,M)):continue
                    if any(not set(p)&set(q) and not crosses(p,q) and
                           not any(d in G for d in diag(p,q)) for p,q in combinations(M,2)):continue
                    for i in V:
                        fan=[tuple(sorted((i,(i+s)%n))) for s in range(1,n)]
                        fan=[p for p in fan if p in G+M]
                        if any(p in M for p in fan[1:-1]):break
                    else:rows[m,e]+=1
    print(n,'active: (diameter count, active d count): cyclic masks',sorted(rows.items()))
    if n==5:assert max(e for _,e in rows)==2
    if n==6:assert {(m,e):v for (m,e),v in rows.items() if e>=5}=={
        (3,5):6,(4,5):6,(5,5):6,(3,6):1}
count_contact()
masks(5)
masks(6)

