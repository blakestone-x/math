#!/usr/bin/env python3
from functools import lru_cache
from itertools import combinations,permutations
from random import Random

def p(a,m,B,t):
    for j in range(1,m+1):
        if t+j*a<=B*j*(j+1)//2:return j*a
    return None

def schedule(A,B):
    m=len(A)//3; N=1<<len(A)
    dp=[None]*N; dp[0]=(0,())
    for s in range(N):
        if dp[s] is None:continue
        t,order=dp[s]
        for i,a in enumerate(A):
            if s>>i&1:continue
            d=p(a,m,B,t)
            if d is None:continue
            z=s|1<<i
            if dp[z] is None or t+d<dp[z][0]:dp[z]=(t+d,order+(i,))
    return dp[-1]

def threepart(A,B):
    @lru_cache(None)
    def f(A):
        if not A:return True
        for j,k in combinations(range(1,len(A)),2):
            if A[0]+A[j]+A[k]==B and f(tuple(a for i,a in enumerate(A) if i not in (0,j,k))):return True
        return False
    return f(tuple(sorted(A)))

def deadlines(a,m,B):
    return tuple(r if r<a else r+B*(r//a)*(r//a+1)//2-(r//a)*a+1 for r in range(1,m*a))

def gadget_min(a,m,B,x):
    d=deadlines(a,m,B); b=len(d); k=B*m*(m+1)//2+1
    if 1+x+b>k:return None
    best=None
    for order in permutations(range(b+1)):
        q=1; before=None; good=True
        for i in order:
            if i==b:before=q;q+=x
            elif q>d[i]:good=False;break
            else:q+=1
        if good and (best is None or before<best):best=before
    return best

def actual_tree(A,B,order):
    m=len(A)//3; K=B*m*(m+1)//2+1
    N=1; sequence=[]; leaves=[]; gadgets={}
    for i,a in enumerate(A):
        v=N;N+=1; stars=[]
        for d in deadlines(a,m,B):
            c=N;N+=1; stars.append((v,c,d))
            for _ in range(K-1-d):leaves.append((c,N));N+=1
        gadgets[i]=(v,stars)
    x=1
    for i in order:
        v,stars=gadgets[i]; q=p(A[i],m,B,x-1)
        assert q is not None
        sequence += [(v,c) for v,c,d in stars[:q-1]]+[(0,v)]+[(v,c) for v,c,d in stars[q-1:]]
        x+=q
    sequence+=leaves
    # Use Python exact integer bitsets for labels, independent of load formulas.
    labels=[1<<i for i in range(N)]
    for u,v in sequence:
        assert labels[u]&labels[v]==0
        labels[u]=labels[v]=labels[u]|labels[v]
    counts=[z.bit_count() for z in labels]
    assert counts[0]==x and max(counts)<=K
    # Direct outgoing temporal reachability, using reversed permutation.
    # All-start scan for small examples checks the reversal independently.
    if N<=300:
        for u in range(N):
            reached={u}
            for s,t in reversed(sequence):
                if s in reached or t in reached:reached.update((s,t))
            assert len(reached)==counts[u]
    return N

rng=Random(20261225); yes=no=0; maxN=0; g=0
for m in range(1,4):
    for B in range(3,13):
        for a in range(1,B):
            if not B/4<a<B/2 or m*a>7:continue
            for x in range(1,B*m*(m+1)//2+2):
                assert gadget_min(a,m,B,x)==p(a,m,B,x-1),(a,m,B,x)
                g+=1
for _ in range(700):
    m=rng.choice([2,3]); B=rng.randrange(7,21)
    vals=[a for a in range(1,B) if B/4<a<B/2]
    A=[rng.choice(vals) for _ in range(3*m-1)]
    A+=[m*B-sum(A)]
    if A[-1] not in vals:continue
    ans=threepart(A,B); sc=schedule(A,B)
    assert ans==(sc is not None),(A,B,ans,sc)
    if ans:
        yes+=1
        if yes<=20:maxN=max(maxN,actual_tree(A,B,sc[1]))
    else:no+=1
assert yes and no
print(f"PASS {g} exhaustive integer gadget states; {yes+no} independent 3partition-vs-schedule DP instances ({yes} yes, {no} no); 20 explicit exact-label tree simulations (max vertices {maxN})")
