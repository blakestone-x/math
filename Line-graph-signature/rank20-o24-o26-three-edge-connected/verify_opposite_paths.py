#!/usr/bin/env python3
"""Independent fixed-profile audit for three same-rank opposite-port square switches."""
from functools import lru_cache
from itertools import combinations

PORT_PAIRS = tuple(combinations(range(4), 2))
SQUARE = ((4, 5), (5, 6), (6, 7), (7, 4),
          (0, 4), (1, 5), (2, 6), (3, 7))
OPPOSITE_PAIRS = ((0, 2), (1, 3))

def install(n, edges, marks):
    out = []
    assert all(0 <= i < len(edges) for i in marks)
    for i, (u, v) in enumerate(edges):
        for _ in range(marks.count(i)):
            out.append((u, n))
            u, n = n, n + 1
        out.append((u, v))
    assert len({frozenset(e) for e in out}) == len(out)
    return n, tuple(out)

def reachable(start, adj, selected):
    seen = 1 << start
    todo = [start]
    while todo:
        a = todo.pop()
        for b in adj[a]:
            if selected & (1 << b) and not seen & (1 << b):
                seen |= 1 << b
                todo.append(b)
    return seen

def endpoint_profile(n, edges):
    adj = [set() for _ in range(n)]
    for a, b in edges:
        adj[a].add(b)
        adj[b].add(a)
    @lru_cache(None)
    def perfect(s):
        if not s:
            return True
        if s.bit_count() % 2:
            return False
        u = s.bit_length() - 1
        return any(s & (1 << v) and perfect(s ^ (1 << u) ^ (1 << v)) for v in adj[u])
    profile = {}
    for s in range(1 << n):
        if not perfect(s):
            continue
        for x in range(16):
            if x & s:
                continue
            selected = x | s
            remaining = selected
            comp = []
            while remaining:
                r = reachable(remaining.bit_length() - 1, adj, selected)
                comp.append(r)
                remaining ^= r
            edge_count = sum(bool(selected & 1 << a) and bool(selected & 1 << b) for a, b in edges)
            if edge_count != selected.bit_count() - len(comp):
                continue
            rel = sum(1 << k for k, (a, b) in enumerate(PORT_PAIRS)
                      if any(r & (1 << a) and r & (1 << b) for r in comp))
            key = (x, s & 15, rel)
            profile[key] = max(profile.get(key, -1), s.bit_count() // 2)
    return profile

def matching_profile(n, edges):
    # Alternative traversal: enumerate all edge subsets, check endpoints
    # by occupancy, then process induced edges by a union-find.
    profile = {}
    for m in range(1 << len(edges)):
        s = 0
        for i, (u, v) in enumerate(edges):
            ends = (1 << u) | (1 << v)
            if not (m >> i & 1):
                continue
            if s & ends:
                break
            s |= ends
        else:
            for x in range(16):
                if x & s:
                    continue
                z = s | x
                parent = list(range(n))
                def find(v):
                    while parent[v] != v:
                        v = parent[v]
                    return v
                for a, b in edges:
                    if not (z >> a & 1 and z >> b & 1):
                        continue
                    u, v = find(a), find(b)
                    if u == v:
                        break
                    parent[u] = v
                else:
                    rel = sum(1 << i for i, (a, b) in enumerate(PORT_PAIRS)
                              if z >> a & 1 and z >> b & 1 and find(a) == find(b))
                    k = (x, s & 15, rel)
                    profile[k] = max(profile.get(k, -1), m.bit_count())
    return profile

def dihedral_orbit(m):
    return {sum(1 << ((a+d*b) % 4) for b in range(4) if m >> b & 1)
            for a in range(4) for d in (1,-1)}

EXPECT = ((140, 64), (173, 80), (206, 100))

def main():
    assert __debug__
    R = ({0}, {1,2,4,8}, {3,6,12,9})
    assert all(dihedral_orbit(m) == r for m,r in zip((0,1,3),R,strict=True))
    assert set.union(*R) == {m for m in range(16) if (m & 5) != 5 and (m & 10) != 10}
    fixtures = (
        ("bare", (), 4, OPPOSITE_PAIRS, (0,1)),
        ("one", (4,), 4, OPPOSITE_PAIRS, (0,0,1)),
        ("adjacent", (4,5), 4, OPPOSITE_PAIRS, (0,0,1,1)),
    )
    for pos, (name, s, n, tree, q) in enumerate(fixtures):
        old = install(8, SQUARE, s)
        new = install(n, tree, q)
        assert len(q) == len(s) + 2 and set(q) == {0, 1}
        # Attaching to the same connected exterior changes usual cycle rank
        # by the change in |E| - |V|; the port vertices cancel.
        assert old[0]-new[0] == (len(old[1])-old[0])-(len(new[1])-new[0]) == 2
        a,b = endpoint_profile(*old), endpoint_profile(*new)
        assert a == matching_profile(*old) and b == matching_profile(*new)
        best = [max((-1, *(sv for (sx, sy, sr), sv in a.items()
                            if sx == x and not (sy & ~y or sr & ~r)))) - v
                for (x,y,r),v in b.items()]
        gain = min(best)
        assert gain == 0
        assert (len(a), len(b)) == EXPECT[pos]
        print(f"{name} old-states {len(a)} replacement-states {len(b)} "
              f"minimum-gain {gain} audited-by-two-independent-profiles")

if __name__ == "__main__":
    main()
