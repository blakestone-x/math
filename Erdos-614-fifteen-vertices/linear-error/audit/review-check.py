"""Independent local checks for the referee report. Standard-library Python."""
from collections import Counter, deque
from itertools import combinations, permutations, product
from fractions import Fraction as Q


def overlap(p, B):
    """All identifications of the interior of a second path with p's interior."""
    k = len(p)-2
    for r in range(k+1):
        for ids in combinations(range(1, k+1), r):
            for vals in permutations(p[1:-1], r):
                changes = dict(zip(ids, vals))
                yield tuple(changes.get(i, v) for i, v in enumerate(B))


def graph(paths):
    g = {}
    for p in paths:
        for u, v in zip(p, p[1:]):
            g.setdefault(u, set()).add(v)
            g.setdefault(v, set()).add(u)
    return g


def small_cycle(g):
    """BFS at every label. A cross-edge between distances summing to <= 5
    detects a cycle of length <= 6. Starting on a shortest cycle detects it."""
    for u in g:
        depth = {u: 0}
        prev = {u: None}
        todo = deque([u])
        while todo:
            v = todo.popleft()
            for w in g[v]:
                if w not in depth:
                    depth[w], prev[w] = depth[v]+1, v
                    todo.append(w)
                elif (prev[w] != v and prev[v] != w and
                      depth[w]+depth[v] <= 5):
                    return True
    return False


def compatible_copies(p, q):
    """Whether intersecting labels are the same copy, under unique edge lifts."""
    common = set(p[1:-1]) & set(q[1:-1])
    forced = set()
    for v in common:
        i, j = p.index(v), q.index(v)
        if {p[i-1], p[i+1]} & {q[j-1], q[j+1]}:
            forced.add(v)
    for bits in product((0, 1), repeat=len(common-forced)):
        yield forced | {v for v, use in zip(sorted(common-forced), bits) if use}


def local(paths):
    g = graph(paths)
    assert len(g) <= 15
    if len(g)==15:
        assert all(len(g[v]) >= 2 for v in g)
    return len(g) < 15 and not small_cycle(g)


def check():
    if not __debug__:
        raise ArithmeticError("Enable assertions")
    # In each experiment the two base paths can intersect only as prescribed.
    # No additional label can meet the reference interior.
    xy = (0, 1, 2, 3, 4, 5)
    xz = (0, 6, 7, 8, 9, 10)
    counts = Counter()
    for yz in overlap(xz, (5, 11, 12, 13, 14, 10)):
        if not local((xy, xz, yz)):
            continue
        for same in compatible_copies(xz, yz):
            found = False
            for v in set(xz[1:-1]) & set(yz[1:-1]):
                i, j = xz.index(v), yz.index(v)
                if i+j >= 4:
                    assert v in same and xz[i:] == yz[j:] and i == j
                else:
                    assert (i,j) in ((1,1),(1,2),(2,1))
                found = True
            assert found
            counts[len(same)] += 1
    print("Triangle patterns by coinciding interior copies", sorted(counts.items()))
    A = (0, 1, 2, 3, 4)
    P = (0, 5, 6, 7, 8, 9, 4)
    counts = Counter()
    for B in overlap(P, (0, 10, 11, 12, 13, 14, 4)):
        if B == P or not local((A, P, B)):
            continue
        for same in compatible_copies(P, B):
            f, l = P[1] == B[1], P[-2] == B[-2]
            assert (f or l) and (not f or P[1] in same) and (not l or P[-2] in same)
            if f and l:
                # The middle four-edge paths with their common endpoints
                # produce an eight-cycle even with the splitting.
                assert len(set(P[1:-1]) | set(B[1:-1])) == 8
            counts[f, l] += 1
    print("Complement patterns by first and last agreement", sorted(counts.items()))
    # The exact triangle deletion gap and the fourth moment remainder.
    for n in range(1, 101):
        for r in range(n+1):
            gap = Q(n*n-r*r, 4) - sum(Q(s, 3)+Q(n,24) for s in range(r+1,n+1))
            assert gap == Q((n-r)*(n+2*r-4), 24)
    for d,x in product(range(1, 51), range(201)):
        assert x**4-d**4-4*d**3*(x-d) == (x-d)**2*(x*x+2*x*d+3*d*d)
    print("Deletion gap and fourth moment identities checked")


if __name__ == "__main__":
    check()
