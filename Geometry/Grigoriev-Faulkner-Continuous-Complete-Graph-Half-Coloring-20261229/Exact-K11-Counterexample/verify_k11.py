from collections import deque
from itertools import combinations

V = list(range(6))
C = list(range(6, 11))
N, SCALE = 11, 48
MATCH = [
    [(5,0),(1,4),(2,3)], [(5,1),(2,0),(3,4)],
    [(5,2),(3,1),(4,0)], [(5,3),(4,2),(0,1)],
    [(5,4),(0,3),(1,2)]
]
ROWS = [
    [[],[2,4],[3,0],[1],[5]],
    [[2],[],[3,5],[0,4],[1]],
    [[5],[1],[],[3,0],[2,4]],
    [[1,3],[5],[2],[],[4,0]],
    [[0,2],[1,4],[5],[3],[]]
]
DOMINANT = [1,2,3,1,0,3]
all_edges = set()
balls = []
mins = []
for color in range(5):
    edges = MATCH[color] + [(6+j,v) for j in range(5)
                             if j != color for v in ROWS[j][color]]
    assert len(edges) == 9
    adj = [[] for _ in range(N)]
    for u,v in edges:
        key = tuple(sorted((u,v)))
        assert key not in all_edges
        all_edges.add(key)
        adj[u].append(v)
        adj[v].append(u)
    root = 6 + (color+1)%5
    parent = {root: None}
    depth = {root: 0}
    q = deque([root])
    while q:
        u = q.popleft()
        for v in adj[u]:
            if v not in parent:
                parent[v] = u
                depth[v] = depth[u]+1
                q.append(v)
    assert set(parent) == set(range(N))-{6+color}
    # A ball is recorded as (color, edge endpoints, distances from endpoints).
    group = [(color, 6+color, 6+color, 0, 0)]
    for u,v in parent.items():
        if v is None:
            continue
        dom = u in V and DOMINANT[u] == color
        if dom:
            assert len(adj[u]) == 1
        e = 12 if dom else depth[u]
        assert 0 < e <= 12
        group.append((color,u,v,24-e,24+e))
    # Exact shortest distance between any two recorded centers of one color.
    def distance(a,b):
        _,u,v,du,dv = a
        _,w,z,dw,dz = b
        if {u,v} == {w,z} and u != v:
            # A same-edge segment is another possible path.
            direct = abs(du-(dw if u == w else dz))
        else:
            direct = 10**9
        return min(direct, *(r+s+(0 if i==j else SCALE)
                    for i,r in [(u,du),(v,dv)]
                    for j,s in [(w,dw),(z,dz)]))
    min_dist = min(distance(a,b) for a,b in combinations(group,2))
    assert min_dist > SCALE
    mins.append(min_dist)
    balls.extend(group)

assert all_edges == {e for e in combinations(range(N),2) if not set(e)<=set(C)}
assert len(balls) == 50
# The ball on the host edge extends to within eps of its head.
# Each vertex has a ball containing it with ordinary reach >=12.
reach = [0]*N
for color,u,v,du,dv in balls:
    if u==v:
        reach[u] = max(reach[u],24)
    else:
        reach[u] = max(reach[u],24-du)
        reach[v] = max(reach[v],24-dv)
assert min(reach) >= 12
for color,u,v,du,dv in balls:
    if u != v:
        assert reach[v] >= dv-24
print("PASS edges",len(all_edges),"balls",len(balls),
      "same-color minimum center distances in units 1/48:",mins,
      "ordinary reach in units 1/48:",reach)
