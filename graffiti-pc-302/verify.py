"""Independent finite checks of the family for Graffiti.pc Conjecture 302."""

from collections import deque
from functools import lru_cache
from itertools import combinations
from math import comb


def graph(k):
    # Disjoint ranges for c, u, v, w, a, b, d, with indices 0..k-1.
    c, a = 0, 3 * k + 1
    u, v, w, b, d = [
        list(range(start, start + k))
        for start in (1, k + 1, 2 * k + 1, a + 1, a + k + 1)
    ]
    q = [a] + b + d
    g = [set() for _ in range(5 * k + 2)]

    def add(x, y):
        assert x != y and y not in g[x]
        g[x].add(y)
        g[y].add(x)

    for x, y in combinations(q, 2):
        add(x, y)
    for i in range(k):
        add(c, u[i])
        add(u[i], v[i])
        add(v[i], w[i])
        add(u[i], a)
        add(v[i], b[i])
        add(w[i], d[i])
    assert sum(map(len, g)) == 2 * (6 * k + comb(2 * k + 1, 2))
    return g, c, u, v, w, b


def even_count(g, root):
    dist = {root: 0}
    queue = deque([root])
    while queue:
        x = queue.popleft()
        for y in g[x]:
            if y not in dist:
                dist[y] = dist[x] + 1
                queue.append(y)
    assert len(dist) == len(g)
    return sum(d % 2 == 0 for d in dist.values())


def complement_local_independence(g):
    # Compute directly on complement neighborhoods by including or excluding x.
    vertices = frozenset(range(len(g)))
    h = [vertices - {x} - nbrs for x, nbrs in enumerate(g)]

    @lru_cache(None)
    def alpha(s):
        if not s:
            return 0
        x = max(s, key=lambda y: len(h[y] & s))
        t = s - {x}
        return max(alpha(t), 1 + alpha(t - h[x]))

    return [alpha(nbrs) for nbrs in h]


def exhaustive_total_domination(g):
    masks = [sum(1 << x for x in nbrs) for nbrs in g]
    full = (1 << len(g)) - 1
    for size in range(1, len(g) + 1):
        for chosen in combinations(masks, size):
            covered = 0
            for mask in chosen:
                covered |= mask
            if covered == full:
                return size
    raise AssertionError("No total dominating set")


def check(k):
    g, c, u, v, w, b = graph(k)
    neighborhoods = [g[x] for x in v + w]
    assert all(not (p & q) for p, q in combinations(neighborhoods, 2))
    witness = set(v + u[1:] + [b[0]])
    assert all(witness & nbrs for nbrs in g)
    gamma = len(witness)
    assert gamma == len(neighborhoods) == 2 * k
    if k == 4:
        assert exhaustive_total_domination(g) == gamma
    counts = [even_count(g, x) for x in range(len(g))]
    local = complement_local_independence(g)
    e, f = min(counts), local.count(max(local))
    assert counts[c] == e == k + 2
    assert local[c] == max(local) == 2 * k + 1 and f == 1
    assert gamma - e - f == k - 3 > 0
    print(f"k={k} n={len(g)} gamma_t={gamma} e={e} f={f} gap={gamma-e-f}")


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run without -O so all checks are enabled.")
    for k in range(4, 13):
        check(k)
