#!/usr/bin/env python3
"""Check the entire quotient-expansion census independently, using BFS in the literal 18-vertex graph."""
import itertools, json, sys

def g_with_removed_edge_at_least_seven(adj, a, b):
    # Test only paths up to five edges: adding back the omitted edge would close a short cycle.
    seen = 1 << a
    wave = seen
    for _ in range(5):
        new = 0
        current = wave
        while current:
            v = current & -current
            current -= v
            v = v.bit_length() - 1
            neighbors = adj[v]
            if v == a:
                neighbors &= ~(1 << b)
            new |= neighbors
        if new & (1 << b):
            return False
        wave = new & ~seen
        seen |= wave
        if not wave:
            return True
    return True

def verify_witness(graph, e, row):
    matching = [tuple(sorted(x)) for x in row["matching"]]
    assert len(matching) == 7 and all(x in e for x in matching)
    used = {x for x2 in matching for x in x2}
    assert len(used) == 14
    bits = sum(1 << z for z in used)
    assert bits == row["keep"]
    assert sum((graph[z] & bits).bit_count() for z in used) % 2 == 0
    size = sum((graph[z] & bits).bit_count() for z in used) // 2
    todo, components = set(used), 0
    while todo:
        cur = [todo.pop()]
        components += 1
        while cur:
            v = cur.pop()
            linked = {w for w in todo if ((graph[v] >> w) & 1)}
            todo -= linked
            cur.extend(linked)
    assert size == 14 - components

with open(sys.argv[1], encoding="utf-8") as f:
    receipts = {}
    for s in f:
        row = json.loads(s)
        key = (row["name"], tuple(row["split"]))
        assert key not in receipts
        receipts[key] = row

cube = [(u,v) for u in range(4) for v in range(4,8) if v-u != 4]
wagner = [(v, (v+1)%8) for v in range(8)] + [(v,v+4) for v in range(4)]
totals = {}
for name, base, sub in (("cube",cube,(0,5)), ("W-ring",wagner,(0,1)), ("W-antipode",wagner,(0,4))):
    q = sorted({tuple(sorted(j)) for j in base if j != sub} | {(sub[0],8),(sub[1],8)})
    neighbors = [sorted(v if u==z else u for u,v in q if z in (u,v)) for z in range(9)]
    assert list(map(len,neighbors)) == [3]*8+[2]
    order = list(itertools.product(range(3), repeat=8))
    good=0
    for first in order:
        for last in (0,2):
            split=first+(last,)
            # A cubic pair has one distinguished endpoint incidence; for the degree-two
            # pair, last=2 puts both incidences on one endpoint.
            end = [{j:2*v+(i==split[v]) for i,j in enumerate(neighbors[v])} for v in range(9)]
            literal = {(2*v,2*v+1) for v in range(9)} | {(end[u][v],end[v][u]) for u,v in q}
            assert len(literal)==22
            graph=[0]*18
            for u,v in literal:
                graph[u] |= 1<<v
                graph[v] |= 1<<u
            has_girth = all(g_with_removed_edge_at_least_seven(graph,u,v) for u,v in sorted(literal))
            row=receipts.pop((name,split),None)
            assert has_girth == (row is not None), (name,split)
            if row:
                verify_witness(graph,literal,row)
                good += 1
    totals[name]=good
assert not receipts and totals=={"cube":290,"W-ring":1122,"W-antipode":1958}
print(json.dumps({"examinedPerOrbit":13122,"accepted":totals,"witnesses":sum(totals.values())},separators=(",",":")))
