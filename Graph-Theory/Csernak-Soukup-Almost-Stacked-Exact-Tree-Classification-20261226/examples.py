"""Independent reconstruction from winning positions, using only legal moves."""
from itertools import combinations
from math import comb


def boards(n, size):
    for bars in combinations(range(size+n-1), n-1):
        breaks = (-1,) + bars + (size+n-1,)
        yield tuple(b-a-1 for a, b in zip(breaks, breaks[1:]))


def losing(n, edges, cap, clearing=False):
    # Invert every legal last step into a known winning configuration.
    # Include zero-move wins separately, so induction on size is exact.
    arcs = [uv for i, j in edges for uv in ((i, j), (j, i))]
    wins = set()
    for size in range(1, cap+1):
        layer = set()
        if not clearing or size == 1:
            for i in range(n):
                layer.add(tuple(size if i == j else 0 for j in range(n)))
        for c in wins:
            for u, v in arcs:
                if c[v]:
                    parent = list(c)
                    parent[u] += 2
                    parent[v] -= 1
                    layer.add(tuple(parent))
        wins = layer
        if size >= 2:
            bad = {c for c in boards(n, size) if c not in wins}
            assert len(bad) + len(wins) == comb(n+size-1, n-1)
            yield size, bad


def five_path():
    successes = []
    for t, bad in losing(5, [(i, i+1) for i in range(4)], 31):
        if t == 25:
            assert (1, 0, 0, 2, 22) in bad
        assert bool(bad) == (t < 31)
        if all(sum(x >= 2 for x in c) >= 2 for c in bad):
            successes.append(t)
    assert successes == [25, 28, 31]
    print("P5 restricted passes through 31:", successes)


def eight_vertices():
    edges = [(0, 1)] + [(u, v) for u, v in combinations(range(1, 8), 2)
                         if (u, v) != (1, 2)]
    for clearing in (False, True):
        for t, bad in losing(8, edges, 12, clearing):
            if t == 12:
                assert bad == {(9, 0, 3, 0, 0, 0, 0, 0), (9, 2, 1, 0, 0, 0, 0, 0)}
                print("clear" if clearing else "stack", "failures at size 12:", sorted(bad))


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled")
    five_path()
    eight_vertices()
