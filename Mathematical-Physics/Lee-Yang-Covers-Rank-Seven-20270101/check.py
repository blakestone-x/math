"""First exclusion certificate for rank seven. Pure Python 3.10+.
Run with assertions enabled. No data files or packages are needed.
Vertices use the labels 0,...,n-1. Repeated neighbours are significant.
"""
from functools import lru_cache
from itertools import combinations, combinations_with_replacement


def degrees(n, excess, cap):
    if n == 0:
        if excess == 0:
            yield ()
        return
    for x in range(min(cap, excess), -1, -1):
        if n*x >= excess:
            for tail in degrees(n-1, excess-x, x):
                yield (3+x,) + tail


def connected(g):
    seen = {0}
    queue = [0]
    for v in queue:
        for j in g[v]:
            if j not in seen:
                seen.add(j)
                queue.append(j)
    return len(seen) == len(g)


def graphs(d):
    # Include the lexicographically greatest upper triangle in each orbit
    # under equal-degree permutations. Additional copies do no harm.
    n = len(d)
    rows = [[] for _ in d]
    free = list(d)

    def put(i):
        if i == n:
            if connected(rows):
                assert tuple(map(len, rows)) == d
                yield tuple(map(tuple, rows))
            return
        if free[i] == 0:
            yield from put(i+1)
            return
        js = [j for j in range(i+1, n) if free[j]]
        if sum(free[j] for j in js) < free[i]:
            return
        for a in combinations_with_replacement(js, free[i]):
            if any(a.count(j) > free[j] for j in a):
                continue
            # Rows at untouched vertices list exactly the earlier neighbours.
            if any(j > i+1 and d[j-1] == d[j] and rows[j-1] == rows[j]
                   and a.count(j-1) < a.count(j) for j in a):
                continue
            if i and d[i-1] == d[i]:
                before = [v for v in rows[i-1] if v != i]
                now = [v for v in rows[i] if v != i-1] + list(a)
                if before > now:
                    continue
            for j in a:
                rows[i].append(j)
                rows[j].append(i)
                free[j] -= 1
            yield from put(i+1)
            for j in a:
                rows[i].pop()
                rows[j].pop()
                free[j] += 1
    yield from put(0)


def supports(g):
    """All sets of size >= 4 passing the three-edge test."""
    n = len(g)

    def add(used, start):
        if len(used) >= 4:
            yield used
        for i in range(start, n):
            if all(j not in used or min(len(g[i]), len(g[j])) >= 4
                   for j in g[i]):
                yield from add(used | {i}, i+1)
    yield from add(frozenset(), 0)


def erase(g, v, S, edges):
    def ix(z):
        assert z != v
        return z - (z > v)
    t = [[ix(j) for j in r if j != v] for i, r in enumerate(g) if i != v]
    for a, b in edges:
        if a != b:
            t[ix(a)].append(ix(b))
            t[ix(b)].append(ix(a))
    return tuple(tuple(sorted(r)) for r in t), frozenset(ix(i) for i in S if i != v)


@lru_cache(180000)
def possible(g, S):
    """False certifies the interior comparison on every support inside S."""
    n = len(g)
    b = 1 + sum(map(len, g))//2 - n
    assert b <= 6 and connected(g)
    if n <= 6 or b <= 5 or len(S) <= 2:
        return False
    assert min(map(len, g)) >= 3
    for u, row in enumerate(g):
        if len(set(row)) < 3:
            continue
        T = S - set(row) - {u}
        if len(T) < 3:
            continue
        for v in sorted(set(row)):
            if len(g[v]) != 3:
                continue
            # The three slots at v give three pairs before discarding loops.
            pairs = list(combinations(g[v], 2))
            if len(set(g[v])) < 3:
                if not possible(*erase(g, v, T, pairs)):
                    T = frozenset()
            else:
                for w in sorted(set(g[v]) & T):
                    left = [(j, k) for j, k in pairs if {j, k} != {u, w}]
                    assert len(left) == 2
                    if not possible(*erase(g, v, T, left)):
                        T = T - {w}
            if len(T) < 3:
                break
        if len(T) >= 3:
            return True
    return False


def may_fail(g, S, i, j):
    h = [list(a) for a in g]
    h[i].remove(j)
    h[j].remove(i)
    if not connected(h):
        return False
    h, T = tuple(map(tuple, h)), S - {i}
    # A degree-two end is unmarked after lowering the i angle.
    while min(map(len, h)) == 2:
        k = next(l for l, r in enumerate(h) if len(r) == 2)
        assert k not in T
        a, b = h[k]
        if a == b:
            return False  # discarding the new loop lowers the rank
        h, T = erase(h, k, T, [(a, b)])
    return possible(h, T)


def verify(n):
    seen = tested = 0
    for d in degrees(n, 12-n, 12-n):
        for g in graphs(d):
            seen += 1
            assert sum(d) == 2*(n+6)
            for S in supports(g):
                tested += 1
                if all(may_fail(g, S, i, j) for i in sorted(S) for j in sorted(set(g[i]))):
                    raise RuntimeError(("survivor", g, S))
    print(n, seen, tested, 0, flush=True)
    return seen, tested


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("run without -O")
    print("vertices graph_records supports survivors", flush=True)
    records = [verify(n) for n in range(7, 13)]
    print("total", *map(sum, zip(*records)), 0)
