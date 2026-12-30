#!/usr/bin/env python3
"""Exact tests of the primal involution, on disk subgraphs.
Each fixture is a subgraph of an explicitly constructed plane triangulation;
no random generation or external packages. Boundary cycle is retained.
This is diagnostic only; theorem is analytic.
"""
from itertools import product
from collections import Counter

base = {(i, (i + 1) % 5) if i < (i + 1) % 5 else ((i + 1) % 5, i) for i in range(5)}
words = [(0,1,0,1,3), (0,1,0,2,3), (0,1,3,2,3), (0,1,3,1,3)]
sgn = dict(zip(words, [1,-1,1,-1]))

def e(a,b): return tuple(sorted((a,b)))
def component(adj, c, start, colors):
    out = {start}
    stack = [start]
    while stack:
        for v in adj[stack.pop()]:
            if v not in out and c[v] in colors:
                out.add(v); stack.append(v)
    return out

def involution(adj,c):
    x = component(adj,c,2,{0,3})
    if not x.intersection({0,4}):
        mode=0; part=x; a,b=0,3
    else:
        mode=1; part=component(adj,c,3,{1,2}); a,b=1,2
        assert 1 not in part
    return tuple(((a+b)-z if i in part else z) for i,z in enumerate(c)),mode

fixtures=set()
# Fan triangulation with center 0 on boundary and triangular faces,
# then repeatedly insert an interior vertex into the first face.
# Also center wheel with 5 triangular faces and progressively insert vertices.
for seed in (0,1):
    if seed==0:
        n=5; ed=base | {e(0,2),e(0,3)}; faces=[(0,1,2),(0,2,3),(0,3,4)]
    else:
        n=6; ed=base|{e(i,5) for i in range(5)}; faces=[(i,(i+1)%5,5) for i in range(5)]
    while n<=8:
        extras=sorted(ed-base)
        for mask in range(1<<len(extras)):
            chosen=base|{x for j,x in enumerate(extras) if (mask>>j)&1}
            fixtures.add((n,tuple(sorted(chosen))))
        if n==8:break
        a,b,c=faces.pop(0)
        ed=ed|{e(a,n),e(b,n),e(c,n)}
        faces += [(a,b,n),(b,c,n),(c,a,n)]
        n+=1

counter=Counter()
for n,edges in sorted(fixtures):
    adj=[[] for _ in range(n)]
    for i,j in edges:
        adj[i].append(j); adj[j].append(i)
    counts=Counter()
    for word in words:
        for rest in product(range(4),repeat=n-5):
            c=word+rest
            if not all(c[i]!=c[j] for i,j in edges): continue
            counts[word]+=1
            d,mode=involution(adj,c)
            assert all(d[i]!=d[j] for i,j in edges)
            assert sgn[d[:5]]==-sgn[word]
            inv,m2=involution(adj,d)
            assert inv==c and m2==mode
            counter['valid_coloring_checks']+=1
            counter[f'branch_{mode}']+=1
    assert sum(sgn[w]*counts[w] for w in words)==0
    counter['graph_fixtures']+=1
    counter['nonempty_four_word_fixtures']+=bool(sum(counts.values()))
print(dict(counter))
