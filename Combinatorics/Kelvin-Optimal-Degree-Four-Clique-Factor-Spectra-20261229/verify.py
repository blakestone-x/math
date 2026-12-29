#!/usr/bin/env python3
"""Exact finite corroboration of the tree splitter and weighted substitution.
Python standard library only. Does not replace general proofs or certify priority.
"""
from itertools import combinations, product
from collections import Counter
import random

def graph(n, edges):
    adj=[set() for _ in range(n)]
    for u,v in edges:
        assert u!=v
        adj[u].add(v); adj[v].add(u)
    return adj

def cliques(adj,r):
    out=[]
    def go(prefix, tail):
        if len(prefix)==r:
            out.append(tuple(prefix)); return
        if len(prefix)+len(tail)<r:return
        for i,u in enumerate(tail):
            go(prefix+[u],[v for v in tail[i+1:] if v in adj[u]])
    go([],list(range(len(adj))))
    return set(out)

def construction(r, generators):
    colors=list(range(r)); C=[]
    for m in generators:
        ids={}
        for j in range(1,r):
            for i in range(m):
                for k in range(r):
                    ids[j,i,k]=len(colors); colors.append((k+j)%r)
        for j in range(1,r):
            for i in range(m):
                C.append(tuple(ids[j,i,k] for k in range(r)))
        for i in range(m):
            for k in range(r):
                C.append((k,)+tuple(ids[j,(i+(j-1)*k)%m,k] for j in range(1,r)))
    adj=graph(len(colors),(edge for c in C for edge in combinations(c,2)))
    assert cliques(adj,r)==set(map(lambda c:tuple(sorted(c)),C))
    return adj,colors

def split(adj, colors, r):
    old=sorted(cliques(adj,r)); occurrences=[[] for _ in adj]
    for c in old:
        for v in c:occurrences[v].append(c)
    col=[]; edges=[]; C=[]; ports={}
    def new(c): col.append(c);return len(col)-1
    def group(v):
        P=tuple(new((colors[v]+l)%r) for l in range(r-1))
        edges.extend(combinations(P,2));return P
    for v, inc in enumerate(occurrences):
        if not inc:
            for l in range(r-1):new((colors[v]+l)%r)
            continue
        groups=[group(v) for c in inc]
        for c,P in zip(inc,groups):ports[v,c]=P
        tree=[(0,1)] if len(inc)>1 else []
        for i in range(2,len(inc)):
            a,b=tree.pop(); j=len(groups); groups.append(group(v))
            tree.extend([(a,j),(j,b),(j,i)])
        for a,b in tree:
            u=new((colors[v]-1)%r)
            for P in (groups[a],groups[b]):
                edges.extend((u,w) for w in P);C.append(tuple(sorted(P+(u,))))
    for c in old:
        for l in range(r-1):
            K=tuple(sorted(ports[v,c][l] for v in c))
            edges.extend(combinations(K,2));C.append(K)
    H=graph(len(col),edges)
    assert cliques(H,r)==set(C)
    assert max(map(len,H),default=0)<=max(2*r-2,r+1)
    assert all(col[u]!=col[v] for u,N in enumerate(H) for v in N)
    return H,col

def inflate(X,colors,weights):
    r=sum(weights); blocks=[];uc=[]
    for c in colors:
        block=list(range(len(uc),len(uc)+weights[c]))
        blocks.append(block);lo=sum(weights[:c]);uc.extend(range(lo,lo+weights[c]))
    edges=[e for b in blocks for e in combinations(b,2)]
    for u,N in enumerate(X):
        for v in N:
            if u<v:edges.extend(product(blocks[u],blocks[v]))
    H=graph(len(uc),edges)
    actual=cliques(H,r)
    tri=sorted(cliques(X,3)); expected={tuple(sorted(z for v in c for z in blocks[v])) for c in tri}
    assert actual==expected
    assert all(uc[u]!=uc[v] for u,N in enumerate(H) for v in N)
    assert len(set(Counter(uc).values()))==1
    # Exact incidence-row assertion for all actual cliques in clone coordinates.
    for v,b in enumerate(blocks):
        for u in b:
            assert {K for K in actual if u in K}=={tuple(sorted(z for w in c for z in blocks[w])) for c in tri if v in c}
            assert len(H[u])==len(b)-1+sum(len(blocks[w]) for w in X[v])
    seen={0}; stack=[0]
    while stack:
        for w in H[stack.pop()]-seen:seen.add(w);stack.append(w)
    assert len(seen)==len(H)
    return len(H),len(actual),max(map(len,H))

def feasible(adj, r, t):
    C=list(cliques(adj,r))
    rows=[[i for i,c in enumerate(C) if v in c] for v in range(len(adj))]
    def solve(d):
        if not any(d):return True
        options=[(v,[i for i in rows[v] if all(d[u]>0 for u in C[i])]) for v in range(len(d)) if d[v]]
        v,opts=min(options,key=lambda w:len(w[1]))
        for i in opts:
            D=d.copy()
            for u in C[i]:D[u]-=1
            if solve(D):return True
        return False
    return solve([t]*len(adj))

def main():
    # The generator example exercises internal groups and high incidence.
    X,c=construction(3,[2,3]); X,c=split(X,c,3)
    assert len(set(Counter(c).values()))==1
    print("tree-split <2,3>:",len(X),len(cliques(X,3)),max(map(len,X)),sorted(Counter(c).values()))
    for r in range(3,12):
        k,b=divmod(r,3);w=[k,k,k] if b==0 else ([k,k,k+1] if b==1 else [k,k+1,k+1])
        n,nc,D=inflate(X,c,w)
        bound={0:5*k-1,1:5*k+2,2:5*k+3}[b]
        assert D<=bound
        print("r, order, cliques, degree, upper:",r,n,nc,D,bound)
    G,c=construction(4,[2,3]); G,c=split(G,c,4)
    assert max(map(len,G))==6 and len(set(Counter(c).values()))==1
    print("direct r4:",len(G),len(cliques(G,4)),max(map(len,G)))
    # Exact feasibility of every labelled balanced tripartite graph, 2 per part.
    edges=[(i,j) for i,j in combinations(range(6),2) if i//2!=j//2]
    count=checks=0
    for mask in range(1<<len(edges)):
        G=graph(6,[e for j,e in enumerate(edges) if mask>>j&1])
        if max(map(len,G))>3:continue
        count+=1
        for t in (1,2,3):
            assert feasible(G,3,t)==feasible(G,3,1)
            checks+=1
    print("degree-3 balanced graphs / feasibility tests:",count,checks)
    # Random tiny uncolored graphs recolored only for properly partite examples.
    rng=random.Random(321512); checks=0
    for r in range(3,6):
        for j in range(12):
            n=2*r; color=[v%r for v in range(n)]
            G=graph(n,[e for e in combinations(range(n),2) if color[e[0]]!=color[e[1]] and rng.random()<.4+j*.04])
            H,C=split(G,color,r)
            assert len(set(Counter(C).values()))==1
            for t in (0,1,2):
                assert feasible(G,r,t)==feasible(H,r,t)
                checks+=1
    print("seeded tree feasibility comparisons:",checks)
    print("PASS")
if __name__=='__main__':main()
