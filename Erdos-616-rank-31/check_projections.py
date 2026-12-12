"""Enumerate balanced orthogonal sign rows of length eight, using only Python 3.10+."""
from itertools import combinations, permutations
from collections import Counter


def row_bases(chosen, candidates):
    if len(chosen) == 7:
        yield chosen
        return
    for i, row in enumerate(candidates):
        compatible = [s for s in candidates[i + 1:] if len(row & s) == 2]
        if len(compatible) >= 6 - len(chosen):
            yield from row_bases(chosen + [row], compatible)


def columns(family):
    # A column is the membership mask of one used point in the seven sets.
    return tuple(sorted(sum(1 << i for i, row in enumerate(family) if p in row)
                        for p in set.union(*family)))


def orbit(key):
    for perm in permutations(range(7)):
        yield tuple(sorted(sum(1 << perm[i] for i in range(7) if m & (1 << i))
                           for m in key))


seen = set()
counts = Counter()


def record(family):
    assert len(family) == 7 and all(len(row) == 6 for row in family)
    assert all(len(a & b) == 4 for a, b in combinations(family, 2))
    key = columns(family)
    if key in seen:
        return
    labeled = set(orbit(key))
    assert not seen.intersection(labeled)
    seen.update(labeled)
    degrees = tuple(sorted(x.bit_count() for x in key))
    counts[degrees] += 1
    print("degrees", *degrees, "| labeled patterns", len(labeled))


record([set(range(4)) | {4 + 2*i, 5 + 2*i} for i in range(7)])
total = 0
for basis in row_bases([], [set(s) for s in combinations(range(8), 4)]):
    record([row | {8, 9} for row in basis])
    total += 1
print("Unordered bases on eight labeled positions", total)
print("Labeled projections up to point permutations", len(seen))
print("Classes up to point and set permutations", sum(counts.values()))
assert total == 3840 and len(seen) == 481
assert len(counts) == 5 and all(n == 1 for n in counts.values())
