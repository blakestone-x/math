"""Exhaustively certify the two anchored Mathieu packings. Run with Python 3."""

from collections import deque
from math import perm


def permutation(n, cycles):
    """Convert the ATLAS's one-based cycles to zero-based permutation images."""
    image = list(range(n))
    for cycle in cycles:
        for i, x in enumerate(cycle):
            image[x - 1] = cycle[(i + 1) % len(cycle)] - 1
    return tuple(image)


def verify(base, sharpness, cycles, expected_orbit_labels):
    n = len(base)
    k = sharpness + 1
    assert sorted(base) == list(range(n))
    generators = [permutation(n, g) for g in cycles]
    identity = tuple(range(n))
    group = {identity}
    queue = deque([identity])
    while queue:
        element = queue.popleft()
        for generator in generators:
            image = tuple(generator[x] for x in element)
            if image not in group:
                group.add(image)
                queue.append(image)
    assert len(group) == perm(n, sharpness)
    by_prefix = {g[:sharpness]: g for g in group}
    assert len(by_prefix) == len(group)
    orbit_labels = tuple(by_prefix[base[i:i + sharpness]].index(base[i + sharpness])
                         for i in range(n - sharpness))
    assert orbit_labels == expected_orbit_labels
    assert set(orbit_labels) == set(range(sharpness, n))

    # Independently check every actual circular window, including all that wrap
    # through the new point n. Fixed-width base-(n+1) encoding is injective.
    seen = bytearray((n + 1) ** k)
    for g in group:
        row = (n,) + tuple(g[x] for x in base)
        assert sorted(row) == list(range(n + 1))
        extended = row + row[:k - 1]
        for i in range(n + 1):
            key = 0
            for x in extended[i:i + k]:
                key = key * (n + 1) + x
            assert not seen[key]
            seen[key] = 1
    assert sum(seen) == perm(n + 1, k)
    print(f"f({n + 1},{k}): {len(group):,} orders, {sum(seen):,} distinct windows")


if __name__ == '__main__':
    verify((0, 1, 2, 3, 4, 5, 10, 7, 9, 6, 8), 4,
           (((2, 10), (4, 11), (5, 7), (8, 9)), ((1, 4, 3, 8), (2, 5, 6, 9))),
           (4, 8, 7, 9, 6, 5, 10))
    verify((0, 1, 2, 3, 4, 5, 6, 8, 11, 10, 9, 7), 5,
           (((1, 4), (3, 10), (5, 11), (6, 12)),
            ((1, 8, 9), (2, 3, 4), (5, 12, 11), (6, 10, 7))),
           (5, 11, 10, 8, 9, 6, 7))
