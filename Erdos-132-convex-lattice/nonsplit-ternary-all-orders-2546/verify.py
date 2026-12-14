from collections import Counter
from itertools import combinations

board = tuple((a, b) for a in range(3) for b in range(3))


def pure(x, y):
    return x[0] == y[0] or x[1] == y[1]


def swap(x):
    a, b = x
    return ((a + b) % 3, (a - b) % 3)


assert {swap(x) for x in board} == set(board)
assert all(pure(x, y) != pure(swap(x), swap(y))
           for x, y in combinations(board, 2))
assert all(z*z % 3 != 2 for z in range(3))

maxima = []
exceptional = 0
patterns = Counter()
for k in range(1, 10):
    counts = []
    for S in combinations(board, k):
        mixed = [(x, y) for x, y in combinations(S, 2) if not pure(x, y)]
        counts.append(len(mixed))
        if k == 7:
            assert 21 - len(mixed) in (10, 11)
        if k != 6 or len(mixed) != 9:
            continue
        exceptional += 1
        neighbors = {x: {y for y in S if x != y and pure(x, y)} for x in S}
        assert all(len(v) == 2 for v in neighbors.values())
        assert not any(neighbors[x] & neighbors[y]
                       for x, y in combinations(S, 2) if pure(x, y))
        for d1, d2 in combinations(mixed, 2):
            ends = set(d1 + d2)
            if len(ends) != 4:
                continue
            deg = {x: len(ends & neighbors[x]) for x in ends}
            kind = tuple(sorted(deg.values()))
            patterns[kind] += 1
            if kind == (0, 1, 1, 2):
                X, = (x for x in ends if deg[x] == 2)
                W, = (x for x in ends if deg[x] == 0)
                assert {X, W} in (set(d1), set(d2))
                for U in set(S) - ends:
                    assert pure(U, W) and not pure(U, X)
    maxima.append(max(counts))

assert maxima == [0, 1, 3, 4, 6, 9, 11, 14, 18]
assert exceptional == 6
assert patterns == {(0, 1, 1, 2): 36, (1, 1, 1, 1): 36, (1, 1, 2, 2): 36}
print("Mixed edge maxima by occupancy 1 through 9:", maxima)
print("Six-cell boards reaching nine mixed edges:", exceptional)
print("Disjoint mixed matchings by induced pure degree sequence:",
      sorted(patterns.items()))
