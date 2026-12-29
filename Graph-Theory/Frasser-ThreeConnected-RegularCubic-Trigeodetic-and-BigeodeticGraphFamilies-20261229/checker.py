from collections import deque
from itertools import combinations
M=12
E=[(5,11),(2,6),(6,8),(6,10),(1,9),(3,7),(4,5),
   (0,10),(1,4),(3,8),(7,11),(7,9),(9,11),(5,8),(2,10)]
C=[(0,0),(3,1),(4,2)]
def add(g,u,v):
    assert v not in g[u] and u not in g[v] and u!=v
    g[u].append(v);g[v].append(u)
def bfs(g,start,forbidden=()):
    ban=set(forbidden);d={start:0};ct={start:1};q=deque([start])
    assert start not in ban
    while q:
        u=q.popleft()
        for v in g[u]:
            if v in ban: continue
            if v not in d:
                d[v]=d[u]+1;ct[v]=0;q.append(v)
            if d[v]==d[u]+1: ct[v]+=ct[u]
    return d,ct
# Internal maximum to rail
g={a:[] for a in range(M)}
for a,b in E: add(g,a,b)
d,_=bfs(g,0)
assert [d[a] for a in range(M)]==[0,6,2,4,5,4,2,5,3,6,1,5]
# Tight directional tables and shifts
arcs=[(a,b,0) for a,b in E]+[(b,a,0) for a,b in E]
arcs += [(a,b,1) for a,b in C]+[(b,a,-1) for a,b in C]
for sign,cost,expected in [
    (1,[0,3,2,3,2,3,2,4,3,4,1,4],[0,1,0,2,1,1,0,2,0,1,0,1]),
    (-1,[0,4,2,4,4,4,2,5,3,5,1,5],[0,-1,0,0,1,0,0,0,0,-1,0,0])]:
    assert all(abs(sign*s+cost[a]-cost[b])<=1 for a,b,s in arcs)
    succ={}
    for a in range(1,M):
        good=[(b,s) for u,b,s in arcs if u==a and sign*s+cost[a]-cost[b]==1]
        assert len(good)==1
        succ[a]=good[0]
    shifts=[]
    for a in range(M):
        seen=set();j=0
        while a!=0:
            assert a not in seen
            seen.add(a);a,s=succ[a];j+=s
        shifts.append(j)
    assert shifts==expected
# Connectivity finite deletion-pattern base
g={(i,a):[] for i in range(5) for a in range(M)}
for i in range(5):
    for a,b in E:add(g,(i,a),(i,b))
    for a,b in C:add(g,(i,a),((i+1)%5,b))
assert all(len(ns)==3 for ns in g.values())
nc=0
for r in (0,1,2):
    for S in combinations(g,r):
        start=next(v for v in g if v not in S)
        d,_=bfs(g,start,S)
        assert len(d)==60-r
        nc+=1
assert nc==1831
# All relevant short displacements of infinite lift
g={(i,a):[] for i in range(-23,24) for a in range(M)}
for i in range(-23,24):
    for a,b in E:add(g,(i,a),(i,b))
    if i<23:
        for a,b in C:add(g,(i,a),(i+1,b))
R=[bfs(g,(0,a)) for a in range(M)]
tab=[]
for k in range(-10,11):
    z=[(d[(k,b)],ct[(k,b)]) for d,ct in R for b in range(M)]
    tab.append((max(x for x,y in z),max(y for x,y in z)))
pos=[(6,3),(7,3),(9,3),(11,3),(13,3),(14,1),(15,1),(16,1),(17,1),(18,1),(19,1)]
assert tab==pos[:0:-1]+pos
d,ct=R[0]
assert d[(0,9)]==6 and ct[(0,9)]==3
print("deletion cases:",nc)
print("short displacement maxima:",pos)
print("strict cubic witness: distance 6, multiplicity 3")
