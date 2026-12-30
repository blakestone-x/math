#!/usr/bin/env python3
"""Exact finite base tables and an independent bitset cross-check of the formulas.
Python 3 standard library only. No reliance on this test for the general proof."""
from collections import Counter
from math import isqrt

def tail_step(x):
    h=0; heights=[]
    for a in x:
        heights.append(h); h+=a
    multiplicities=Counter(heights)
    return tuple(-a if h>=0 and multiplicities[h]==1 else a
                 for a,h in zip(x,heights))

def orbit(start,step):
    seen={}; seq=[]
    while start not in seen:
        seen[start]=len(seq); seq.append(start); start=step(start)
    return seen[start], len(seq)-seen[start], seq

def graph_orbit(n):
    # Direct graph evolution: rows are adjacency bitsets, not sign vectors.
    mask=(1<<n)-1
    graph=tuple(sum(1<<j for j in range(n)
                    if i!=j and i+j>=n-1) for i in range(n))
    def step(rows):
        counts=Counter(row.bit_count() for row in rows)
        S=sum(1<<i for i,row in enumerate(rows) if counts[row.bit_count()]>=2)
        return tuple(row^(S^mask if S>>i&1 else S) for i,row in enumerate(rows))
    return orbit(graph,step)

def even_formula(n):
    m=n//2; k=isqrt(m); r=m-k*k
    periods=(1,2,4,6,2,1,6,4)
    T=(0,0,0,0,4,5,5,6,8)[r] if r<=8 else r-(r%8 in (2,3,6,7))
    return k-1+T,periods[r%8]

# n=3,5,...,31.
odd_small=((1,1),(1,2),(1,1),(2,1),(3,1),(6,1),(4,1),(2,1),
           (3,1),(4,1),(4,1),(4,1),(4,1),(6,1),(3,1))
def odd_formula(n):
    m=n//2;k=isqrt(m);r=m-k*k
    if k<4:return odd_small[(n-3)//2]
    return k+(0 if r in (0,2*k) else 2 if r==2*k-1 else 1),1

base_T=(0,0,0,0,4,5,5,6,8)
base_P=(1,2,4,6,2,1,6,4,1)
for r in range(9):
    t,p,seq=orbit((1,)*r,tail_step)
    assert (t,p)==(base_T[r],base_P[r])
    cy=seq[t:]
    H=[]
    for x in cy[:max(1,p//2)]:
        h=0;hs=[]
        for a in x:hs.append(h);h+=a
        H.append(tuple(sorted(hs)))
    assert len(set(H))==len(H)
    if p>1:
        assert all(cy[(i+p//2)%p]==x[:-1]+(-x[-1],)
                   for i,x in enumerate(cy))
    assert all(min(v,default=0)>=-2 for v in H)
print('9 tail base tables, half-period last-step flips and histogram distinction: PASS')

# Independent direct graph bitset recurrence, including small odd cases and all n<=500.
for n in range(2,501):
    t,p,s=graph_orbit(n)
    assert (t,p)==(even_formula(n) if n%2==0 else odd_formula(n)), (n,t,p)
    if n%2==0 and p>1:
        # At the opposite half of the cycle, swapping outermost pair gives the exact graph.
        perm=list(range(n));perm[0],perm[-1]=perm[-1],perm[0]
        def swap_graph(rows):
            out=[]
            for i in range(n):
                row=rows[perm[i]]
                if ((row&1)!=0)!=((row>>(n-1)&1)!=0):row^=1|(1<<(n-1))
                out.append(row)
            return tuple(out)
        assert all(swap_graph(s[t+i])==s[t+(i+p//2)%p] for i in range(p))
        hist=[tuple(sorted(row.bit_count() for row in s[t+i])) for i in range(p)]
        assert len(set(hist[:p//2]))==p//2
print('499 direct adjacency-bitset graph orbits (n=2,...,500): PASS')
print('All even half-cycle outer-pair isomorphisms and histogram lower bounds: PASS')
