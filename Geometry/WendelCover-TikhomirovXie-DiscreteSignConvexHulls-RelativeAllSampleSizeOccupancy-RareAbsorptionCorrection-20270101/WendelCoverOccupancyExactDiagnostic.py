from itertools import combinations, product
from fractions import Fraction as F
from math import comb
from collections import Counter

def nullrel(rows):
    # Work on the transpose: null relation between supplied row vectors.
    d=len(rows[0]);m=len(rows)
    a=[[F(rows[j][i]) for j in range(m)] for i in range(d)]
    p=[];r=0
    for j in range(m):
        u=next((i for i in range(r,d) if a[i][j]),None)
        if u is None:continue
        a[r],a[u]=a[u],a[r]
        t=a[r][j];a[r]=[x/t for x in a[r]]
        for i in range(d):
            if i!=r and a[i][j]:
                t=a[i][j];a[i]=[u-t*v for u,v in zip(a[i],a[r])]
        p.append(j);r+=1
        if r==d:break
    if len(p)==m:return None
    free=next(i for i in range(m) if i not in p)
    v=[F(0)]*m;v[free]=1
    for i,j in enumerate(p):v[j]=-a[i][free]
    return v

def cover(d,m):
    return 2*sum(comb(m-1,j) for j in range(min(d-1,m-1)+1))

checks=0;orientchecks=0
for d in range(1,5):
    cube=[(1,)+v for v in product((-1,1),repeat=d-1)]
    for m in range(1,len(cube)+1):
        for rows in combinations(cube,m):
            circuits=[]
            for s in range(2,min(d+1,m)+1):
                for I in combinations(range(m),s):
                    rel=nullrel([rows[i] for i in I])
                    if rel is None:continue
                    if any(set(J)<=set(I) for J,_ in circuits):continue
                    assert all(rel)
                    circuits.append((I,tuple(1 if a>0 else -1 for a in rel)))
            broken=[set(I[1:]) for I,_ in circuits]
            nbc=sum(not any(J<=set(I) for J in broken)
                    for s in range(m+1) for I in combinations(range(m),s))
            red=2*sum(not any(J<=set(I) for J in broken)
                      for s in range(min(d-1,m-1)+1)
                      for I in combinations(range(1,m),s))
            assert nbc==red<=cover(d,m)
            exterior=0
            for sig in product((-1,1),repeat=m):
                positive=any(all(sig[i]*a==1 for i,a in zip(I,rel))
                          or all(sig[i]*a==-1 for i,a in zip(I,rel))
                          for I,rel in circuits)
                exterior+=not positive;orientchecks+=1
            assert exterior==nbc;checks+=1
print(f"PASS {checks} exact arrangements / {orientchecks} oriented hull tests")

occchecks=0
for d in range(1,8):
    M=2**(d-1)
    for N in range(1,13):
        # Compute occupied class counts exactly as integer numbers of lists.
        a=[1]+[0]*M
        for _ in range(N):
            b=[0]*(M+1)
            for m,x in enumerate(a):
                b[m]+=m*x
                if m<M:b[m+1]+=(M-m)*x
            a=b
        left=sum(a[m]*cover(d,m) for m in range(1,M+1))
        right=2*sum(comb(M,s)*sum((-1)**j*comb(s,j)*(M-j)**N
                       for j in range(s+1)) for s in range(d) if (d-1-s)%2==0)
        assert left==right;occchecks+=1
print(f"PASS {occchecks} exact occupancy inclusion-exclusion comparisons")
