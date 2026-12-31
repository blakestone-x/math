"""Finite diagnostic: enumerate rank layers and exact maximum cliques;
independent direct meet computation from restricted-growth strings."""
from functools import lru_cache
from math import comb

def parts(N):
    def go(a, m):
        if len(a)==N:
            yield tuple(a); return
        for i in range(m+2):
            yield from go(a+[i],max(m,i))
    yield from go([0],0)

def clique(adj):
    best=0
    def rec(P,s):
        nonlocal best
        if not P:
            best=max(best,s);return
        if s+P.bit_count()<=best:return
        # Proper greedy coloring of remaining graph gives upper bound.
        order=[]; bounds=[]; Q=P; c=0
        while Q:
            c+=1; R=Q
            while R:
                b=R&-R; i=b.bit_length()-1
                order.append(i);bounds.append(c); Q^=b
                R &= ~b & ~adj[i]
        for i,bound in zip(reversed(order),reversed(bounds)):
            if s+bound<=best:return
            b=1<<i
            if P&b:
                rec(P&adj[i],s+1)
                P^=b
    rec((1<<len(adj))-1,0)
    return best

tests=0; pairs=0
for N in range(4,9):
    layers={}
    for a in parts(N): layers.setdefault(N-1-max(a),[]).append(a)
    for k in range(2,N-1):
        A=layers[k]; adj=[0]*len(A)
        for i,a in enumerate(A):
            for j,b in enumerate(A[:i]):
                pairs+=1
                if N-len(set(zip(a,b)))>=k-1:
                    adj[i]|=1<<j;adj[j]|=1<<i
        z=clique(adj)
        want=max(comb(N-k+1,2),2*k+1)
        assert z==want,(N,k,z,want)
        print(f"N={N}, k={k}: {len(A)} vertices, clique={z}, expected={want}")
        tests+=1
print(f"PASS: {tests} rank layers, {pairs} exact pairwise meet tests.")
