"""Supplementary exact rational replay of all-endpoint sufficiency.
This is not the asymptotic proof; see the manuscript for complete reasoning.
"""
from fractions import Fraction as F
from itertools import product
from collections import deque

def linearize(clauses, truth):
    truth2 = []
    copies = [[] for _ in truth]
    c2 = []
    for clause in clauses:
        d = []
        for i, neg in clause:
            k = len(truth2); truth2.append(truth[i]); copies[i].append(k)
            d.append((k, neg))
        c2.append(d)
    for i, ls in enumerate(copies):
        if len(ls) == 2:
            ls.append(len(truth2)); truth2.append(truth[i])
        if len(ls) >= 3:
            c2.extend([(x, True), (y, False)] for x,y in zip(ls, ls[1:]+ls[:1]))
    for i,a in enumerate(c2):
        for b in c2[i+1:]:
            assert len(set(x for x,_ in a)&set(x for x,_ in b)) <= 1
    return c2, truth2

def check(L, b, clauses, truth, unconditional, exact):
    K=L*L+2*L-1; T=b*K; nodes=0; edges=[]; terminals=[]
    def v():
        nonlocal nodes
        nodes+=1
        return nodes-1
    def edge(a,z,g,h):
        edges.append((a,z,F(g),F(h)))
    def chain(a,z,length,g,h):
        for j in range(length):
            w=z if j==length-1 else v()
            edge(a,w,g,h); a=w
    for value in truth:
        u,m,w=v(),v(),v()
        terminals.append(((u,m),(m,w)))
        totals=[L,L*(L+1)] if value else [L*(L+1),L]
        if unconditional: totals=[F(K,2)+F(1,4)]*2
        chain(u,m,L,T/L,F(totals[0])/L)
        chain(m,w,L,T/L,F(totals[1])/L)
        chain(u,w,K,1,1)
    for clause in clauses:
        s,t=v(),v()
        for i,neg in clause:
            a,z=terminals[i][int(neg)]
            edge(s,a,1,1); edge(z,t,1,1)
        edge(s,t,b*(T+2)+1,F(K,2)+F(5,2) if unconditional else L+F(5,2))
    scaleG=b.denominator**2*L; scaleH=4*L
    adj=[[] for _ in range(nodes)]; indeg=[0]*nodes
    for a,z,g,h in edges:
        g=g*scaleG; h=h*scaleH
        assert g.denominator==h.denominator==1
        adj[a].append((z,int(g),int(h))); indeg[z]+=1
    todo=deque(i for i,x in enumerate(indeg) if not x); order=[]
    while todo:
        a=todo.popleft(); order.append(a)
        for z,_,_ in adj[a]:
            indeg[z]-=1
            if not indeg[z]: todo.append(z)
    assert len(order)==nodes
    alpha=F(1) if exact else b
    for s in range(nodes):
        dg=[None]*nodes; dh=[None]*nodes; worst=[None]*nodes
        dg[s]=dh[s]=worst[s]=0
        for a in order:
            if dg[a] is None: continue
            for z,g,h in adj[a]:
                g0=dg[a]+g; h0=dh[a]+h; w0=worst[a]+g
                if dg[z] is None or g0<dg[z]: dg[z]=g0
                if dh[z] is None or h0<dh[z]:
                    dh[z]=h0; worst[z]=w0
                elif h0==dh[z]: worst[z]=max(worst[z],w0)
        for z in range(nodes):
            if dg[z] is not None:
                assert worst[z]*alpha.denominator<=alpha.numerator*dg[z], (L,b,s,z,dg[z],worst[z],exact)
    return nodes

cases=0; maxnodes=0
for L,b,rep in product((2,3,5),(F(1),F(3,2),F(2),F(7,3),F(11)),range(12)):
    truth=[bool(rep&(1<<i)) for i in range(4)]; clauses=[]
    for j in range(5):
        var=[j%4,(j+1)%4,(j+2)%4]
        neg=[bool((rep*13+j*7)>>(i+1)&1) for i in range(3)]
        if not any(truth[x]!=s for x,s in zip(var,neg)): neg[0]=not neg[0]
        clauses.append(list(zip(var,neg)))
    for linear in (False,True):
        c,t=linearize(clauses,truth) if linear else (clauses,truth)
        for unconditional in (False,True):
            n=check(L,b,c,t,unconditional,linear)
            cases+=1; maxnodes=max(maxnodes,n)
print(f"PASS: {cases} graphs, all ordered reachable pairs and all H-shortest ties; maximum vertices {maxnodes}")
