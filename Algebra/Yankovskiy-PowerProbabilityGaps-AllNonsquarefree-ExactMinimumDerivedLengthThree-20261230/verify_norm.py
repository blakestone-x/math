"""Finite checks of the arrow-array norm formula; not a proof of the groups."""
from itertools import product
from random import Random
from math import prod

def norm_power(p, k, r, arr, a, j):
    L, m = p**(k-1), p**(k-2)
    points = list(product(range(L), repeat=r))
    pos = {x:i for i,x in enumerate(points)}
    step = next(t for t in range(1,L+1)
                if t*j % L == 0 and all(t*x % L == 0 for x in a))
    if step <= m:
        return (0,)*m
    # τ: shift position by 1, rotate arrow coordinates by 1 on wrap.
    w = [[[0]*p for _ in points] for _ in range(m)]
    for t in range(L):
        for c in range(m):
            old = (c-t*j) % m
            wraps = (old+t*j-c)//m
            for b in points:
                src = tuple((b[i]-t*a[i])%L for i in range(r))
                u = arr[old][pos[src]]
                wi = w[c][pos[b]]
                for e in range(p):
                    wi[e]=(wi[e]+u[(e-wraps)%p])%p
    return tuple(sum(prod(u)%p for u in row)%p for row in w)

def predicted(p,k,r,arr,a,j):
    m=p**(k-2)
    low=all(x%p==0 for x in a)
    if low and j%p:
        v=sum(sum(sum(u) for u in row) for row in arr)%p
        return (v,)*m
    return (0,)*m

rng=Random(20261230)
checks=0
for p,k,r,rounds in [(2,2,1,16),(2,3,1,30),(2,4,1,10),(3,2,1,12),
                       (3,3,1,8),(5,2,1,8),(2,2,2,16),(3,2,2,6)]:
    L,m=p**(k-1),p**(k-2)
    points=list(product(range(L),repeat=r))
    for _ in range(rounds):
        if (p,k,r)==(2,2,1):
            bits=[(_>>i)&1 for i in range(4)]
            arr=[[bits[:2],bits[2:]]]
        else:
            arr=[[[rng.randrange(p) for _ in range(p)] for b in points] for c in range(m)]
        for a in points:
            for j in range(L):
                assert norm_power(p,k,r,arr,a,j)==predicted(p,k,r,arr,a,j),(p,k,r,a,j)
                checks+=1
print(f"{checks} arrow-array norm cases passed; exhaustive for p=2,k=2,r=1, sampled arrays otherwise.")
