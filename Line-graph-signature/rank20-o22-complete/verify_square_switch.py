#!/usr/bin/env python3
"""Independent fixed-profile audit for three same-rank sterile-square switches."""
from functools import lru_cache
from itertools import combinations

PORT_PAIRS = tuple(combinations(range(4), 2))
SQUARE = ((4, 5), (5, 6), (6, 7), (7, 4),
          (0, 4), (1, 5), (2, 6), (3, 7))
TREE = ((4, 5), (4, 0), (4, 2), (5, 1), (5, 3))
OPPOSITE_PAIRS = ((0, 2), (1, 3))

def install(n, edges, marks):
    out = []
    assert len(marks) == len(set(marks)) and all(0 <= i < len(edges) for i in marks)
    for i, (u, v) in enumerate(edges):
        if i in marks:
            out.extend(((u, n), (n, v)))
            n += 1
        else:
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

def main():
    assert __debug__
    R = ({0}, {1,2,4,8}, {3,6,12,9})
    assert all(dihedral_orbit(m) == r for m,r in zip((0,1,3),R,strict=True))
    assert set.union(*R) == {m for m in range(16) if (m & 5) != 5 and (m & 10) != 10}
    fixtures = (
        ("bare", (), 4, OPPOSITE_PAIRS, (0,1)),
        ("one", (4,), 6, TREE, (0,2)),
        ("adjacent", (4,5), 6, TREE, (0,1,4)),
    )
    for name, s, n, tree, q in fixtures:
        old = install(8, SQUARE, s)
        new = install(n, tree, q)
        assert len(q) == len(s) + (2 if name == "bare" else 1)
        a,b = endpoint_profile(*old), endpoint_profile(*new)
        assert a == matching_profile(*old) and b == matching_profile(*new)
        best = [max((-1, *(sv for (sx, sy, sr), sv in a.items()
                            if sx == x and not (sy & ~y or sr & ~r)))) - v
                for (x,y,r),v in b.items()]
        gain = min(best)
        assert gain == 0
        print(f"{name} old-states {len(a)} replacement-states {len(b)} "
              f"minimum-gain {gain} audited-by-two-independent-profiles")

if __name__ == "__main__":
    main()
