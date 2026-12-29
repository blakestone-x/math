from collections import deque
E = [(0,3),(0,4),(1,2),(1,3),(2,3),(3,4)]
V = [(i,a) for i in range(-8,9) for a in range(5)]
adj = {v: [] for v in V}
def add(u,v):
    adj[u].append(v)
    adj[v].append(u)
for i in range(-8,9):
    for a,b in E:
        add((i,a),(i,b))
    if i < 8:
        for a,b in [(0,0),(3,1),(4,2)]:
            add((i,a),(i+1,b))

def bfs(s):
    dist={s:0}; count={s:1}; q=deque([s])
    while q:
        u=q.popleft()
        for v in adj[u]:
            if v not in dist:
                dist[v]=dist[u]+1
                count[v]=0
                q.append(v)
            if dist[v]==dist[u]+1:
                count[v]+=count[u]
    assert len(dist)==85
    return dist,count

R=[bfs((0,a)) for a in range(5)]
tab=[]
for k in range(-4,5):
    z=[(d[(k,b)],c[(k,b)]) for d,c in R for b in range(5)]
    tab.append((max(x for x,y in z),max(y for x,y in z)))
assert tab==[(7,1),(6,2),(5,3),(4,2),(2,1),(4,2),(5,3),(6,2),(7,1)]
d,c=R[1]
assert d[(2,2)]==5 and c[(2,2)]==3
print(tab)
print("strict trigeodetic local witness: distance 5, multiplicity 3")
