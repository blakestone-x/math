#!/usr/bin/env python3
"""Exact finite diagnostics, not a substitute for the general proof."""
from itertools import combinations

def bits(m):
    while m:
        b=m&-m; yield b.bit_length()-1; m-=b

def reach(adj,x,allowed):
    q=1<<x; seen=q
    while q:
        b=q&-q;q-=b; z=adj[b.bit_length()-1]&allowed&~seen;seen|=z;q|=z
    return seen

def chordal(adj,n):
    rem=(1<<n)-1
    while rem:
        for v in bits(rem):
            N=adj[v]&rem
            if all((N&~(1<<w))&~adj[w]==0 for w in bits(N)):
                rem^=1<<v;break
        else:return False
    return True

def solve(adj,n,targets_all):
    full=(1<<n)-1;closed=[a|(1<<i) for i,a in enumerate(adj)]
    cl=[m for m in range(1,full+1) if all(m&~closed[i]==0 for i in bits(m)) and not any(m&~closed[i]==0 for i in bits(full^m))]
    q=len(cl);par=list(range(q));T=[[] for _ in cl]
    def find(u):
        while par[u]!=u:u=par[u]
        return u
    s=1
    for a,i,j in sorted(((cl[i]&cl[j]).bit_count(),i,j) for i,j in combinations(range(q),2))[::-1]:
        if find(i)==find(j):continue
        assert a>0;par[find(i)]=find(j);T[i].append(j);T[j].append(i);s=max(s,a)
    memb=[sum(1<<j for j,b in enumerate(cl) if b&(1<<i)) for i in range(n)]
    for m in memb:
        z=m&-m; todo=z
        while todo:
            b=todo&-todo;todo-=b
            for j in T[b.bit_length()-1]:
                c=1<<j
                if m&c and not z&c:z|=c;todo|=c
        assert z==m
    # Exact intrinsic separator parameter, from definition (all small graphs).
    max_sep=1
    for S in range(1,full):
        comp=full^S
        for u,v in combinations(bits(comp),2):
            if reach(adj,u,comp)&(1<<v):continue
            if all(reach(adj,u,comp|(1<<w))&(1<<v) for w in bits(S)):max_sep=max(max_sep,S.bit_count())
    assert max_sep==s
    S=[];near=[]
    for v in range(n):
        z=0;h=0
        for w in bits(closed[v]):z|=memb[w];h|=closed[w]
        S.append(z);near.append(h)
    # Brute all possible D/P once, independent of greedy.
    cover=[0]*(full+1); pack=[False]*(full+1);pack[0]=True
    for D in range(1,full+1):
        b=D&-D; v=b.bit_length()-1; rest=D^b
        cover[D]=cover[rest]|closed[v];pack[D]=pack[rest] and not(rest&near[v])
    targets=range(full+1) if targets_all else [full];count=0
    for r in range(q):
        dep=[-1]*q;dep[r]=0;queue=[r];anc=[-1]*q
        for u in queue:
            for v in T[u]:
                if dep[v]<0:dep[v]=dep[u]+1;anc[v]=u;queue.append(v)
        top=[min(bits(z),key=dep.__getitem__) for z in S];
        for X in targets:
            active=X; D=P=0
            while active:
                v=max(bits(active),key=lambda w:dep[top[w]]); t=top[v]
                if t==r:
                    out=active&~cl[t]
                    if not out: D|=1<<v;P|=1<<v;active=0;break
                    v=next(bits(out));assert top[v]==t
                assert not cl[t]&(1<<v)
                w=next(bits(memb[v]));assert dep[w]>dep[t]
                while anc[w]!=t:w=anc[w];assert w>=0
                A=cl[t]&cl[w];assert A and A.bit_count()<=s
                removed=near[v]&active; assert not removed&~cover[A]
                D|=A; P|=1<<v;active&=~removed
            assert X&~cover[D]==0 and P&~X==0 and pack[P] and D.bit_count()<=s*P.bit_count()
            if r==0:
                gamma=min(y.bit_count() for y in range(full+1) if not X&~cover[y])
                rho=max(y.bit_count() for y in range(full+1) if pack[y] and not y&~X)
                assert gamma<=s*rho
            count+=1
    return count

if __name__=='__main__':
    G=Q=0
    for n in range(1,7):
        edges=list(combinations(range(n),2));ng=nq=0;full=(1<<n)-1
        for code in range(1<<len(edges)):
            adj=[0]*n
            for j,(a,b) in enumerate(edges):
                if code&(1<<j):adj[a]|=1<<b;adj[b]|=1<<a
            if reach(adj,0,full)!=full or not chordal(adj,n):continue
            nq+=solve(adj,n,n<=5);ng+=1
        G+=ng;Q+=nq;print(f'n={n}: connected chordal graphs={ng}; rooted target runs={nq}',flush=True)
    print(f'PASS graphs={G}; rooted target runs={Q}',flush=True)
