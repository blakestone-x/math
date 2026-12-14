"""Finite role checks for the induced-window argument in 3029."""
from itertools import combinations
from collections import Counter

if not __debug__:
    raise RuntimeError("Assertions must be enabled.")


def edges(path):
    return {frozenset((u, v)) for u, v in zip(path, path[1:])}


def check(r, window, outside, selectors, h=None):
    graph = edges(tuple(range(r)))
    if h is not None:
        graph.add(frozenset((h, "L")))
    keep = set(window) | set(outside)
    assert len(keep) == len(window)+2 and len(outside) == 2
    assert {e for e in graph if e <= keep} == edges(window) | edges(outside)
    for k in selectors:
        pos = window.index(k)
        assert 0 < pos < len(window)-1
        assert {window[pos-1], window[pos+1]} == {k-1, k+1}


check(11, tuple(range(8)), (9, 10), range(1, 7))
check(11, tuple(range(3, 11)), (0, 1), range(4, 10))
assert set(range(1, 7)) | set(range(4, 10)) == set(range(1, 10))
print("P11: all nine internal pivots have a P8 window plus an edge")

left, right = set(range(1, 6)), set(range(4, 9))
check(10, tuple(range(7)), (8, 9), left)
check(10, tuple(range(3, 10)), (0, 1), right)
survive = []
for b in range(9):
    for it in combinations(range(1, 9), b):
        if len(left.intersection(it)) <= 1 and len(right.intersection(it)) <= 1:
            survive.append(it)
assert Counter(map(len, survive)) == Counter({0: 1, 1: 8, 2: 9})
pairs = [x for x in survive if len(x) == 2]
assert pairs == [(a, b) for a in (1, 2, 3) for b in (6, 7, 8)]
print("P10 retained selection masks by size", sorted(Counter(map(len, survive)).items()))
for a, b in pairs:
    check(10, ("L", 3, 4, 5, 6, 7, 8, 9), (0, 1), [b], 3)
    check(10, (0, 1, 2, 3, 4, 5, 6, "L"), (8, 9), [a], 6)
# All original counts cancel the population n.
rows = []
for u in range(1, 9):
    for i in range(1, 9):
        for b in range(3):
            for e in range(10):
                for j in range(b, b+3):
                    if e+j >= 11+u+i:
                        rows.append((u, i, b, e, j))
assert rows == [(1, 1, 2, 9, 4)]
print("decorated P10 ledger (u,i,b,e,J)", rows)
print("remaining literal positions before reflection", len(pairs)*6)

check(9, ("L", 3, 4, 5, 6, 7, 8), (0, 1), range(4, 8), 3)
check(9, (0, 1, 2, 3, 4, 5, "L"), (7, 8), range(1, 5), 5)
for b in range(3, 8):
    for it in combinations(range(1, 8), b):
        assert (len(set(it) & set(range(1, 5))) >= 2 or
                len(set(it) & set(range(4, 8))) >= 2)
print("P9 split at both 3 and 5: no masks with b>=3")
