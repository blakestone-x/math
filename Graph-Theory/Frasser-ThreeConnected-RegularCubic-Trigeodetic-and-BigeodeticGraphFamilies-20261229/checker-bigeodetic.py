from collections import deque
from itertools import combinations
M=6
E=[(0,3),(0,4),(0,5),(1,2),(1,3),(2,5),(4,5)]
C=[(0,0),(3,1),(4,2)]
def add(g,u,v):
    assert u!=v and v not in g[u] and u not in g[v]
    g[u].append(v);g[v].append(u)
def bfs(g,s,ban=()):
    ban=set(ban);d={s:0};ct={s:1};q=deque([s])
    while q:
        u=q.popleft()
        for v in g[u]:
            if v in ban:continue
            if v not in d:
                d[v]=d[u]+1;ct[v]=0;q.append(v)
            if d[v]==d[u]+1:ct[v]+=ct[u]
    return d,ct
g={a:[] for a in range(M)}
for a,b in E:add(g,a,b)
d,_=bfs(g,0)
assert len(d)==M and max(d.values())==2
# Potentials and tight paths
arcs=[(a,b,0) for a,b in E]+[(b,a,0) for a,b in E]
arcs += [(a,b,1) for a,b in C]+[(b,a,-1) for a,b in C]
for sign,cost,expected in [
    (1,[0,2,2,1,1,1],[0,0,0,0,0,0]),
    (-1,[0,1,1,1,1,1],[0,-1,-1,0,0,0])]:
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
# All deletion patterns reduce to ring of 5 cells
g={(i,a):[] for i in range(5) for a in range(M)}
for i in range(5):
    for a,b in E:add(g,(i,a),(i,b))
    for a,b in C:add(g,(i,a),((i+1)%5,b))
assert [len(g[(0,a)]) for a in range(M)]==[5,3,3,3,3,3]
nc=0
for r in (0,1,2):
    for S in combinations(g,r):
        start=next(v for v in g if v not in S)
        d,_=bfs(g,start,S)
        assert len(d)==30-r
        nc+=1
assert nc==466
# All short displacements
g={(i,a):[] for i in range(-8,9) for a in range(M)}
for i in range(-8,9):
    for a,b in E:add(g,(i,a),(i,b))
    if i<8:
        for a,b in C:add(g,(i,a),(i+1,b))
R=[bfs(g,(0,a)) for a in range(M)]
tab=[]
for k in range(-4,5):
    z=[(d[(k,b)],ct[(k,b)]) for d,ct in R for b in range(M)]
    tab.append((max(x for x,y in z),max(y for x,y in z)))
pos=[(3,2),(4,2),(5,2),(6,2),(7,1)]
assert tab==pos[:0:-1]+pos
d,ct=R[1]
assert d[(-1,5)]==3 and ct[(-1,5)]==2
print("deletion cases:",nc)
print("short displacement maxima:",pos)
print("strict bigeodetic witness: distance 3, multiplicity 2")
