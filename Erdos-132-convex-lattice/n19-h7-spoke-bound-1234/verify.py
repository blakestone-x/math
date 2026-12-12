"""Seven active hull vertices: five smooth contacts and the spoke bound."""
from itertools import combinations
from collections import Counter

def crosses(p,q):
    i,j=p;k,l=q
    return i<k<j<l or k<i<l<j

def inner(n,k):
    E=list(combinations(range(n),2))
    inds=[set(T) for T in combinations(range(n),k)]
    stats=Counter()
    def visit(G,rest,L):
        u=len(set().union(*L))
        stats[u]+=1
        if n==7 and u==0:
            assert len(G)==7 and all(b-a in (3,4) for a,b in G)
        if n==6:assert u>=5
        if n==5:assert u>=4
        for i,p in enumerate(rest):
            visit(G+[p],[q for q in rest[i+1:] if set(p)&set(q) or crosses(p,q)],
                  [T for T in L if not set(p)<=T])
    visit([],E,inds)
    if n==7:assert stats[0]==1
    print('inner vertices / independent order / union histogram:',n,k,sorted(stats.items()))
for n,k in [(7,4),(6,3),(5,2)]:inner(n,k)

def contact():
    rows=Counter()
    for c in range(3,8):
        for e in range(6):
            for t in range(13):
                for j in range(min(c,12-t)+1):
                    n=12-t+j
                    if n+e<20 or n<2*c+5:continue
                    assert t<=2 and 12-t-j>=5
                    if n==2*c+5:
                        z=7-c
                        assert e>=1+2*z and z<=2
                        rows[z,e]+=1
    print('equality incidence rows (sterile count,e):',sorted(rows.items()))
contact()

def outer():
    V=range(7)
    pairs=list(combinations(V,2))
    def diag(p,q):
        i,j,k,l=sorted(p+q)
        return (i,k),(j,l)
    tests=Counter()
    hits=0
    for m in range(4,8):
        for G in combinations(pairs,m):
            if any(not 1<=sum(i in p for p in G)<=3 for i in V):continue
            if any(not set(p)&set(q) and not crosses(p,q) for p,q in combinations(G,2)):continue
            for z in range(1,4):
                # Two sterile vertices at cyclic step z. Their own
                # d-pair is forced by the fan capacity at equality.
                Z={0,z}
                if (0,z) in G:continue
                choices=[p for p in pairs if p not in G and len(Z&set(p))==1]
                for M0 in combinations(choices,4):
                    if any(sum(i in p for p in M0)!=2 for i in Z):continue
                    M=M0+((0,z),)
                    tests[m,z]+=1
                    if any(not set(p)&set(q) and not crosses(p,q) and
                           not all(r in G for r in diag(p,q)) for p in M for q in G):continue
                    if any(not set(p)&set(q) and not crosses(p,q) and
                           not any(r in G for r in diag(p,q)) for p,q in combinations(M,2)):continue
                    hits+=1
    print('outer (diameters,sterile step) before diagonal tests:',sorted(tests.items()),'after diagonal tests:',hits)
    assert hits==0
outer()

