"""Check the first-discrepancy formula by exact enumeration on a 3-cover."""
from collections import deque
from itertools import combinations
from math import prod
from fractions import Fraction as F
from verify import Model

n, m = 3, 3
identity = (0, 1, 2)
edges = [(0, 1, F(1, 2), identity), (0, 1, F(1, 3), (1, 0, 2)),
         (1, 2, F(2, 3), identity), (2, 0, F(3, 5), (0, 2, 1))]


def lifted(subset):
    return [(u+n*s, v+n*p[s], b, 0) for u, v, b, p in subset for s in range(m)]


def distances(arcs, start):
    found = {start: 0}
    queue = deque([start])
    while queue:
        i = queue.popleft()
        for u, v, *_ in arcs:
            if i in (u, v):
                j = u+v-i
                if j not in found:
                    found[j] = found[i]+1
                    queue.append(j)
    return found


def predicted(x, R):
    total = F(0)
    for k in range(1, len(edges)+1):
        for subset in combinations(edges, k):
            U = {v for u, w, *_ in subset for v in (u, w)}
            if len(U) != R or set(distances(subset, x % n)) != U:
                continue
            component = distances(lifted(subset), x)
            if not any(y != x and y % n == x % n for y in component):
                continue
            total += (prod(b for i in U for u, v, b, _ in edges if i in (u, v)) *
                      prod(b**(-2)-1 for u, v, b, _ in subset))
    return total * 2 / (4**R)


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled")
    base = Model(n, [(u, v, p, 0) for u, v, p, _ in edges])
    cover = Model(n*m, lifted(edges))
    d = [distances(lifted(edges), i) for i in range(n*m)]
    for x in range(n*m):
        R = min(d[x][y]+d[y][z] for y in range(n*m) for z in range(n*m)
                if z != y and z % n == y % n)
        assert cover.q[x][:R] == base.q[x % n][:R]
        gap = cover.q[x][R] - base.q[x % n][R]
        assert gap == predicted(x, R) > 0
        print(f"lift {x}, root {x % n}, first strict degree {R}, gap {gap}")
