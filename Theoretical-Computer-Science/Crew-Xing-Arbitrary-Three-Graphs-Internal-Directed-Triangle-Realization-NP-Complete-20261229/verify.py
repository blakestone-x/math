#!/usr/bin/env python3
'''Exact finite corroboration on both four-regular linear instances.'''
from itertools import combinations,product
from collections import defaultdict,Counter

def reduction(clauses):
    occ=defaultdict(list); edges=set(); wires=[]
    nxt=3*len(clauses)
    clause_tri=[]
    for i,C in enumerate(clauses):
        v=[3*i+j for j in range(3)];clause_tri.append(tuple(v))
        for j,x in enumerate(C):occ[x].append((v[j],v[(j+1)%3]))
    assert all(len(v)==4 for v in occ.values())
    for x,os in occ.items():
        for (a,b),(c,d) in zip(os,os[1:]):
            w=(a,b,nxt,nxt+1,c,d);nxt+=2
            wires.append((x,w))
            for j in range(4):edges.add(frozenset(w[j:j+3]))
    return nxt,edges,wires,clause_tri

def check(clauses,expected):
    assert all(len(set(c))==3 for c in clauses)
    assert all(len(set(a)&set(b))<=1 for a,b in combinations(clauses,2))
    N,E,wires,clause_tri=reduction(clauses)
    P=Counter(frozenset(p) for e in E for p in combinations(e,2))
    adj=defaultdict(set)
    for a,b in P:adj[a].add(b);adj[b].add(a)
    tris={frozenset((a,b,c)) for a in adj for b in adj[a] for c in adj[a]&adj[b] if a<b<c}
    assert tris==E|set(map(frozenset,clause_tri))
    assert max(map(len,adj.values()))<=8 and max(P.values())<=2
    E=list(E);SL=[{j for j,f in enumerate(E) if i!=j and len(e&f)==2} for i,e in enumerate(E)]
    seen=set();sizes=[]
    for i in range(len(E)):
        if i in seen:continue
        Q=[i];S={i}
        while Q:
            j=Q.pop()
            for z in SL[j]-S:S.add(z);Q.append(z)
        seen|=S;sizes.append(len(S));assert len(S)==12
        assert sorted(len(SL[j]) for j in S)==[1,1]+[2]*10
    var=sorted(set(x for C in clauses for x in C));cnt=0
    for bits in product((0,1),repeat=len(var)):
        truth=dict(zip(var,bits));arcs=set()
        for x,w in wires:
            sign=truth[x]
            for i in range(5):arcs.add((w[i],w[i+1]) if sign else (w[i+1],w[i]))
            for i in range(4):arcs.add((w[i+2],w[i]) if sign else (w[i],w[i+2]))
        assert all((b,a) not in arcs for a,b in arcs)
        assert {frozenset((a,b)) for a,b in arcs}==set(P)
        cyclic=set()
        for T in tris:
            a,b,c=sorted(T)
            if ((a,b) in arcs and (b,c) in arcs and (c,a) in arcs) or ((b,a) in arcs and (c,b) in arcs and (a,c) in arcs):cyclic.add(T)
        nae=all(0<sum(truth[x] for x in C)<3 for C in clauses)
        assert (cyclic==set(E))==nae
        cnt+=nae
    assert (cnt>0)==expected
    print('PASS variables',len(var),'clauses',len(clauses),'target vertices',N,'listed triples',len(E),'SL P12 components',len(sizes),'shadow max degree',max(map(len,adj.values())),'satisfying assignments',cnt)
# Affine plane of order 3, twelve lines, no 2-coloring.
pts={(i,j):3*i+j for i in range(3) for j in range(3)}
no=[tuple(pts[i,j] for j in range(3)) for i in range(3)]
no += [tuple(pts[i,(a*i+b)%3] for i in range(3)) for a in range(3) for b in range(3)]
check(no,False)
# 3-partite cyclic Latin-square triples, each vertex has degree 4, linear.
yes=[(i,4+j,8+(i+j)%4) for i in range(4) for j in range(4)]
check(yes,True)
