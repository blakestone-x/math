#!/usr/bin/env python3
"""Exact finite certificate for the 25-vertex DP-parity graph.

Uses only Python's standard library. Scaled cube coordinates are doubled.
Verifies graph/triangle/systole witness counts, primal/dual tree elimination,
the final one-generator relator, and all Hamming repair constants.
"""
from itertools import product, combinations
from collections import deque

def neg(v):
    return tuple(-x for x in v)

def canon(v):
    return min(v, neg(v))

def sign(v):
    return int(v != canon(v))

def distance(a, b):
    return sum(abs(x-y) for x, y in zip(a,b))

def inv(w):
    return [-x for x in reversed(w)]

def reduce_word(w):
    out = []
    for x in w:
        if out and out[-1] == -x:
            out.pop()
        else:
            out.append(x)
    return out

grid = [v for v in product((-2,0,2), repeat=3) if max(map(abs,v)) == 2]
centers, faces_lift = [], []
for f in range(3):
    for s in (-2,2):
        for a,b in product((-1,1), repeat=2):
            z = tuple(s if i == f else (a,b)[i-int(i>f)] for i in range(3))
            centers.append(z)
            corners = []
            for da,db in product((-1,1), repeat=2):
                w = tuple(s if i == f else (a+da,b+db)[i-int(i>f)] for i in range(3))
                corners.append(w)
            for u,v in combinations(corners,2):
                if distance(u,v) == 2:
                    faces_lift.append((z,u,v))
assert len(grid) == 26 and len(centers) == 24
assert len(faces_lift) == 96
reps = sorted({canon(v) for v in grid+centers})
ix = {v:i for i,v in enumerate(reps)}
def vi(v):
    return ix[canon(v)]

edges, faces = {}, set()
for f in faces_lift:
    faces.add(tuple(sorted(map(vi,f))))
    for x,y in combinations(f,2):
        a,b = sorted((vi(x),vi(y)))
        assert a != b
        voltage = sign(x)^sign(y)
        if (a,b) in edges:
            assert edges[a,b] == voltage
        edges[a,b] = voltage
E = sorted(edges)
F = sorted(faces)
assert len(reps) == 25 and len(E) == 72 and len(F) == 48
eix = {e:i+1 for i,e in enumerate(E)}
def edge(a,b):
    return eix[tuple(sorted((a,b)))] * (1 if a<b else -1)

adj = [[] for _ in reps]
for a,b in E:
    adj[a].append(b)
    adj[b].append(a)
for a in adj:
    a.sort()
triangles = [(a,b,c) for a in range(25) for b in adj[a] if b>a
             for c in adj[b] if c>b and c in adj[a]]
assert triangles == F
assert all(edges[a,b]^edges[b,c]^edges[a,c] == 0 for a,b,c in F)
all4, essential4 = [], []
for a in range(25):
    for b in adj[a]:
        if b<=a:
            continue
        for c in adj[b]:
            if c<=a or c==b:
                continue
            for d in adj[c]:
                if d<=b or d==c or a not in adj[d]:
                    continue
                q=(a,b,c,d)
                all4.append(q)
                voltage=0
                for x,y in zip(q,q[1:]+q[:1]):
                    voltage ^= edges[tuple(sorted((x,y)))]
                if voltage:
                    assert c not in adj[a] and d not in adj[b]
                    essential4.append(q)
assert len(all4)==87
assert essential4==[(1,6,11,22),(5,6,7,24),(21,22,23,24)]

# Spanning tree in the primal graph, deterministic sorted-neighbor BFS.
tree, queue, tsign = set(), [0], {0:0}
for a in queue:
    for b in adj[a]:
        if b not in tsign:
            queue.append(b)
            tree.add(abs(edge(a,b)))
            tsign[b]=tsign[a]^edges[tuple(sorted((a,b)))]
assert len(tree)==24

# Triangle relators in cotree generators; orientation by sorted triples.
R=[[e for e in (edge(a,b),edge(b,c),edge(c,a)) if abs(e) not in tree]
   for a,b,c in F]
du=[[] for _ in F]
face_at={}
for i,w in enumerate(R):
    for e in w:
        g=abs(e)
        if g in face_at:
            j=face_at[g]
            du[i].append((j,g))
            du[j].append((i,g))
        else:
            face_at[g]=i
# Preserve deterministic edge-appearance order as above.
qd=[0]
seen={0}
parent={}
dtree=set()
for a in qd:
    for b,e in du[a]:
        if b not in seen:
            seen.add(b)
            qd.append(b)
            parent[b]=(a,e)
            dtree.add(e)
assert len(dtree)==47
remaining=[e for e in range(1,73) if e not in tree and e not in dtree]
assert remaining==[36]

# Eliminate each leaf-face generator g using its relator.
# Initially each relator has Hamming defect <= D.
# Replacing g by an expression from a relator with defect <= cD
# changes a single occurrence in the parent word by <= cD.
expr={}
defect={i:1 for i in range(len(F))}
for f in reversed(qd[1:]):
    par,g=parent[f]
    w=R[f]
    positions=[i for i,x in enumerate(w) if abs(x)==g]
    assert len(positions)==1
    i=positions[0]
    ex=w[i+1:]+w[:i]
    if w[i]>0:
        ex=inv(ex)
    ex=reduce_word(ex)
    expr[g]=(ex,defect[f])
    hits=[]
    for j in qd:
        if j==f:
            continue
        old=R[j]
        if not any(abs(x)==g for x in old):
            continue
        assert sum(abs(x)==g for x in old)==1
        hits.append(j)
        R[j]=reduce_word(y for x in old
                         for y in (ex if x==g else inv(ex) if x==-g else [x]))
        defect[j]+=defect[f]
    assert hits==[par]
    R[f]=[]
assert R[0]==[36,36]
assert defect[0]==48

# Back-substitute all expressions into the last generator g=36.
# bound[g] is a coefficient for d(sigma_g,sigma_36^power[g]) <= bound[g] D.
bound={36:0}
power={36:1}
for g,(w,c) in reversed(list(expr.items())):
    bound[g]=c+sum(bound[abs(s)] for s in w)
    power[g]=sum((1 if s>0 else -1)*power[abs(s)] for s in w)
assert sum(bound.values())==462
assert sum(map(abs,power.values()))==25
C=sum(bound.values())+defect[0]*sum(map(abs,power.values()))
assert C==1662
for i,(a,b) in enumerate(E,1):
    assert (power.get(i,0)%2)==(edges[a,b]^tsign[a]^tsign[b])

# Every triangular face word vanishes modulo 2 after assigning
# generator powers; this also checks the converse flat construction.
for a,b,c in F:
    assert sum((1 if e>0 else -1)*power.get(abs(e),0)
               for e in (edge(a,b),edge(b,c),edge(c,a)))%2==0

print("DP parity graph: V=25, E=72, F=48; triangles=48.")
print("C4 count=87, essential induced C4 count=3:", essential4)
print("Primal tree edges=24; dual tree edges=47; remaining generator=36.")
print("Final relator=36^2; sum repair coefficients=1662.")
print("Explicit sufficient q > 1662 * 2^72 =", C*(2**72))
print("PASS")

