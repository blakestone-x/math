#!/usr/bin/env python3
"""Exact diagnostic; all simple labelled graphs through six vertices."""
from functools import lru_cache
from itertools import combinations
from math import prod

def graph(n, bits):
    adj = [0]*n
    for i, (u,v) in enumerate(combinations(range(n),2)):
        if bits >> i & 1:
            adj[u] |= 1<<v
            adj[v] |= 1<<u
    return tuple(adj)

def zykov(n,r):
    adj = [0]*n
    off = 0
    for i in range(r):
        size = n//r+(i<n%r)
        mask = ((1<<size)-1)<<off
        for u in range(off,off+size):
            adj[u] = mask^(1<<u)
        off += size
    return tuple(adj)

def coefficients(adj):
    n=len(adj)
    N=1<<n
    independent=[True]*N
    for mask in range(1,N):
        bit=mask&-mask
        independent[mask] = independent[mask^bit] and not (adj[bit.bit_length()-1] & mask)
    @lru_cache(None)
    def dp(mask):
        if not mask: return (1,)+(0,)*n
        out=[0]*(n+1)
        bit=mask&-mask
        remainder=mask^bit
        sub=remainder
        while True:
            block=bit|sub
            if independent[block]:
                for k,v in enumerate(dp(mask^block)[:-1]):
                    out[k+1]+=v
            if not sub: break
            sub=(sub-1)&remainder
        return tuple(out)
    return dp(N-1),max(m.bit_count() for m in range(N) if independent[m])

def is_zykov(adj,r):
    n=len(adj)
    seen=0
    sizes=[]
    for u in range(n):
        if seen>>u&1: continue
        block=adj[u]|(1<<u)
        if seen&block:return False
        for v in range(n):
            if block>>v&1 and adj[v]!=(block^(1<<v)):return False
        sizes.append(block.bit_count())
        seen|=block
    return len(sizes)<=r and sorted(sizes+[0]*(r-len(sizes)))==sorted(n//r+(i<n%r) for i in range(r))

def coloring(coeff,q):
    return sum(v*prod(range(q-k+1,q+1)) for k,v in enumerate(coeff))

graphs=checks=coeff_checks=color_checks=0
for n in range(7):
    opt={r:coefficients(zykov(n,r))[0] for r in range(1,max(1,n)+1)}
    for bits in range(1<<(n*(n-1)//2)):
        adj=graph(n,bits)
        coeff,a=coefficients(adj)
        graphs+=1
        for r in range(max(1,a),max(1,n)+1):
            best=opt[r]
            equal=is_zykov(adj,r)
            checks+=1
            for k in range(n+1):
                assert coeff[k]<=best[k],(n,bits,r,k,coeff,best)
                if (n+r-1)//r<=k<n:
                    assert (coeff[k]==best[k])==equal,(n,bits,r,k)
                coeff_checks+=1
            for q in range(n+2):
                p,P=coloring(coeff,q),coloring(best,q)
                assert p<=P,(n,bits,r,q)
                if q>=(n+r-1)//r:
                    assert (p==P)==equal,(n,bits,r,q)
                else:
                    assert p==P==0
                color_checks+=1
print(f"PASS graphs={graphs} graph_r_pairs={checks} partition_coefficients={coeff_checks} color_counts={color_checks}")
