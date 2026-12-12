"""Exhaustive small-shape orbit, thinning and two-swap checks. No asymptotic inference."""
from itertools import permutations, product, combinations
from collections import Counter
from math import factorial,comb

def cycles(p):
    c=[]
    seen=set()
    for i in range(len(p)):
        if i in seen:continue
        j=i;s=0
        while j not in seen:
            seen.add(j);j=p[j];s+=1
        c.append(s)
    return c

def weak(n,k):
    if k==1: yield (n,); return
    for i in range(n+1):
        for tail in weak(n-i,k-1): yield (i,)+tail

total=profiles=0
for n in range(1,6):
    index=Counter(tuple(sorted(cycles(p))) for p in permutations(range(n)))
    for k in range(1,min(3,n)+1):
        for m in range(k,min(3,n)+1):
            direct=Counter()
            for M in weak(n,k*m):
                if all(sum(M[i*m:i*m+m]) for i in range(k)) and all(sum(M[j::m]) for j in range(m)):
                    direct[M]=factorial(n)
            packed=Counter()
            for lengths,count in index.items():
                t=len(lengths)
                if t<m:continue
                for f in product(range(k*m),repeat=t):
                    if len({v%m for v in f})!=m or len({v//m for v in f})!=k: continue
                    M=[0]*(k*m)
                    for cell,l in zip(f,lengths): M[cell]+=l
                    packed[tuple(M)]+=count
                    if max(M)<=2:
                        assert M.count(2)==n-t+t-len(set(f))
            assert packed==direct
            profiles+=1
            total+=len(direct)
print(f'PASS orbit-stabilizer weights and double-cell split: {profiles} shapes by total, {total} packed matrices')

for n in range(2,9):
    # Symmetry permits fixing one prescribed pair of row indices and column targets.
    a,b,u,v=0,1,n-1,n-2
    images=set()
    for p in permutations(range(n)):
        A=p.index(u)
        z=list(p);z[a],z[A]=z[A],z[a]
        B=z.index(v)
        z[b],z[B]=z[B],z[b]
        assert z[a]==u and z[b]==v and B!=a and {A,B}<={p.index(u),p.index(v)}
        images.add((tuple(z),A,B))
    assert len(images)==factorial(n-2)*n*(n-1)==factorial(n)
print('PASS bijection of two swaps and reverse indices through N=8')
