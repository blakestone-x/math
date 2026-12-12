"""Local checks for the fifteen-vertex proof. Run python3 -B check.py."""
from collections import Counter, defaultdict, deque
from itertools import combinations, permutations, product
from random import Random

if not __debug__:
    raise RuntimeError("Enable assertions to run these checks.")


def edges(path):
    return {tuple(sorted(e)) for e in zip(path, path[1:])}


def adjacency(E):
    adj = defaultdict(set)
    for u, v in E:
        assert u != v
        adj[u].add(v)
        adj[v].add(u)
    return adj


def girth(E):
    """Delete each edge in turn and find a shortest path joining its ends."""
    adj = adjacency(E)
    shortest = len(adj) + 1
    for a, b in E:
        seen = {a}
        queue = deque([(a, 0)])
        while queue:
            u, d = queue.popleft()
            if d + 2 >= shortest:
                continue
            for v in adj[u] - seen:
                if v == b:
                    if u != a:
                        shortest = d + 2
                    continue
                seen.add(v)
                queue.append((v, d + 1))
    return shortest


def forbidden(E):
    adj = adjacency(E)
    assert len(adj) == 15 and min(map(len, adj.values())) >= 2


def configurations():
    for j in range(3, 7):
        t = 16 - 2*j
        left = [0, *range(t + 1, t + j), 0]
        right = [t, *range(t + j, 15), t]
        assert len(left) == len(right) == j + 1
        forbidden(edges(left) | edges(right) | edges(range(t + 1)))
    forbidden(edges([*range(8), 0]) | edges([0, *range(8, 15), 0]))
    ring = edges([*range(10), 0])
    for offset in range(10):
        v = [(offset + j) % 10 for j in range(10)]
        first = edges([v[0], 10, 11, 12, 13, v[5]])
        second = edges([v[1], 14, 15, 16, 17, v[6]])
        # Check that deleting the unused three vertices leaves a forbidden set.
        keep = set(range(18)) - set(v[2:5])
        forbidden({e for e in ring | first | second if set(e) <= keep})
    independent = 0
    for H in product([0, 1], repeat=5):
        if any(H[i] and H[i-1] for i in range(5)):
            continue
        independent += 1
        assert any(not H[i] and not H[i-1] for i in range(5))
    assert independent == 11
    # Negative control. With four positions the alternating mask evades both.
    A = [0, 1, 0, 1]
    assert all(A[i] != A[i-1] for i in range(4))
    print("Linked cycles 4, shared-vertex eights 1, fresh-arc rotations 10")
    print("Independent masks on five positions 11, even-parity control passed")


def overlaps():
    # The second path's internal positions either reuse distinct internal
    # labels of the first or receive new labels in order of appearance.
    p = tuple(range(6))
    counts = Counter()
    tested = 0
    for k in range(5):
        for slots in combinations(range(1, 5), k):
            for old in permutations(range(1, 5), k):
                m = dict(zip(slots, old))
                fresh = iter(range(6, 10))
                q = (0, *(m[i] if i in m else next(fresh) for i in range(1, 5)), 5)
                if q == p:
                    continue
                tested += 1
                if girth(edges(p) | edges(q)) < 6:
                    continue
                D = edges(p) ^ edges(q)
                adj = adjacency(D)
                assert girth(D) == len(D) and set(map(len, adj.values())) == {2}
                assert set(adj) & set(p) & set(q)
                if len(D) == 10:
                    assert set(p) & set(q) == {0, 5}
                counts[len(D)] += 1
    assert tested == 208 and set(counts) == {6, 8, 10}
    print("Distinct ordered overlap patterns", tested)
    print("Girth at least six, by symmetric difference", dict(sorted(counts.items())))


def split(n, E):
    """Exact walk count for the degree-block inequality, no logarithms."""
    total = 2*len(E)
    assert total >= n
    L = (4*total + n - 1)//n
    adj = adjacency(E)
    copies = []
    lift = {}
    for v in range(n):
        nbr = sorted(adj[v])
        for i in range(0, max(len(nbr), 1), L):
            for u in nbr[i:i+L]:
                lift[v, u] = len(copies)
            copies.append(v)
    N = len(copies)
    H = adjacency([(lift[u, v], lift[v, u]) for u, v in E])
    assert N <= n + total//L
    for v in range(N):
        assert len(H[v]) == len({copies[u] for u in H[v]}) <= L
    walks = [1]*N
    for _ in range(5):
        walks = [sum(walks[u] for u in H[v]) for v in range(N)]
    assert sum(walks)*n**6 >= total**5*N**2
    return N > n


def split_tests():
    rng = Random(61413)
    nontrivial = 0
    for n in range(12, 112):
        for h in (1, 2, 3, 5):
            E = {(u, v) for u in range(h) for v in range(u+1, n)}
            E.update(tuple(sorted(rng.sample(range(n), 2))) for _ in range(n//3))
            nontrivial += split(n, E)
    assert nontrivial > 250
    print("Exact walk inequalities 400, with nontrivial splits", nontrivial)


def hexagon():
    # Benson, Theorem 2, over F_2. A projective point is its unique nonzero
    # vector. Coordinates are indexed by 0,1,2,3,-3,-2,-1 in that order.
    points = [x for x in product(range(2), repeat=7)
              if any(x) and (x[0] + sum(x[i]*x[-i] for i in (1, 2, 3))) % 2 == 0]
    assert len(points) == 63
    indices = {x: i for i, x in enumerate(points)}
    triples = [(s*i, s*j, s*k) for i, j, k in ((1, 2, 3), (2, 3, 1), (3, 1, 2))
               for s in (1, -1)]
    lines = set()
    for x, y in combinations(points, 2):
        z = tuple(a ^ b for a, b in zip(x, y))
        if z not in indices:
            continue
        if all((x[0]*y[i] - x[i]*y[0] + x[-j]*y[-k] - x[-k]*y[-j]) % 2 == 0
               for i, j, k in triples):
            lines.add(tuple(sorted((indices[x], indices[y], indices[z]))))
    E = {(v, 63+j) for j, line in enumerate(sorted(lines)) for v in line}
    adj = adjacency(E)
    assert len(lines) == 63 and len(adj) == 126 and len(E) == 189
    assert set(map(len, adj.values())) == {3} and girth(E) == 12
    print("Benson q=2: vertices 126, edges 189, degree 3, girth 12")


if __name__ == "__main__":
    configurations()
    overlaps()
    split_tests()
    hexagon()
