#!/usr/bin/env python3
"""Exact scores including empty. No input, third-party libraries or random choices."""
from itertools import combinations
from math import comb


def breadth(w, circular=False):
    def distance(i, j):
        d = j - i
        if circular:
            d = min(d, len(w) - d)
        return d + abs(w[i] - w[j])
    return min(distance(i, j) for i, j in combinations(range(len(w)), 2))


def cuts(w):
    return [w[c:] + w[:c] for c in range(len(w))]


def row(w):
    """Direct position-subset standardization by sorting selected positions by value."""
    levels = []
    for k in range(len(w) + 1):
        patterns = set()
        for pos in combinations(range(len(w)), k):
            # Relative positions in increasing-value order give the inverse pattern.
            patterns.add(tuple(sorted(range(k), key=lambda j: w[pos[j]])))
        levels.append(len(patterns))
    return levels


def split_counts(w, g):
    """Rank splitting at one gap, using inverse patterns as in row()."""
    old, marked = set(), set()
    for k in range(len(w) + 1):
        for pos in combinations(range(len(w)), k):
            t = tuple(sorted(range(k), key=lambda j: w[pos[j]]))
            old.add(t)
            marked.add((t, sum(i < g for i in pos)))
    with_max = {tuple(j + (j >= r) for j in t) + (r,) for t, r in marked}
    assert len(with_max) == len(marked)
    return len(old), len(marked), len(old & with_max), len(old | with_max)


def circles(n):
    """All oriented circles of circular breadth >=4, with the minimum first."""
    def extend(w, available):
        if not available:
            if breadth(w, True) >= 4:
                yield w
            return
        for x in sorted(available):
            if abs(x - w[-1]) >= 3 and (len(w) < 2 or abs(x - w[-2]) >= 2):
                yield from extend(w + (x,), available - {x})
    yield from extend((1,), set(range(2, n + 1)))


def tables(n):
    """For each position subset encode one attainable rank per gap in disjoint fields."""
    packed = []
    for m in range(1 << n):
        packed.append(sum(1 << (g * (n + 1) + (m & ((1 << g) - 1)).bit_count())
                          for g in range(n + 1)))
    prev = [(m ^ (1 << (m.bit_length() - 1)), m.bit_length() - 1)
            for m in range(1, 1 << n)]
    return packed, prev


def pooled(w, packed, prev):
    """Maximum-deletion recurrence. Compute D(w) and all linear insertion scores."""
    n = len(w)
    bits = [1 << w.index(x) for x in range(1, n + 1)]
    positions = [0] * (1 << n)
    code = [1] * (1 << n)
    occupied = {}
    ranks = {1: packed[0]}
    for m, (r, x) in enumerate(prev, 1):
        i = bits[x]
        a = code[r]
        j = (positions[r] & (i - 1)).bit_count()
        positions[m] = z = positions[r] | i
        code[m] = t = (a << 4) | j
        occupied[a] = occupied.get(a, 0) | (1 << j)
        ranks[t] = ranks.get(t, 0) | packed[z]
    width = n + 1
    stripe = (1 << width) - 1
    rep = ((1 << (width * width)) - 1) // stripe
    unseen = [v & ~(occupied.get(t, 0) * rep) for t, v in ranks.items()]
    parent = len(ranks)
    return parent, [parent + sum(((u >> (g * width)) & stripe).bit_count() for u in unseen)
                    for g in range(n + 1)]


def small():
    print('n circles addresses linear-bad-addresses max(bad - 2*best_parent)')
    for n in range(2, 12):
        packed, prev = tables(n)
        count = addresses = bad_count = 0
        excess = None
        for p in circles(n):
            count += 1
            parent = bad = 0
            for w in cuts(p):
                d, scores = pooled(w, packed, prev)
                parent = max(parent, d)
                for g, s in enumerate(scores):
                    addresses += 1
                    if (g > 0 and w[g-1] >= n-1 or g < n and w[g] >= n-1 or
                            g > 1 and w[g-2] == n or g < n-1 and w[g+1] == n):
                        bad_count += 1
                        bad = max(bad, s)
            value = bad - 2 * parent
            excess = value if excess is None else max(value, excess)
        print(n, count, addresses, bad_count, excess, flush=True)
        assert excess is None or excess < 0
        assert addresses == n * (n + 1) * count


def witness():
    p = (10, 1, 8, 5, 12, 3, 6, 11, 4, 9, 2, 7)
    n = len(p)
    assert breadth(p, True) == 4
    parents = [sum(row(w)) for w in cuts(p)]
    assert parents[0] == max(parents) == 1589
    assert row(p)[-3] == comb(n, 2)
    print('P:', *p)
    print('parent D by cut:', *parents)
    print('g circular-breadth scores at cuts 0..12 (* = linear breadth below 4)')
    data = {}
    fast = {}
    packed, prev = tables(n)
    for c, w in enumerate(cuts(p)):
        d, scores = pooled(w, packed, prev)
        assert d == parents[c]
        for j, s in enumerate(scores):
            z = w[:j] + (n+1,) + w[j:]
            assert z not in fast
            fast[z] = s
    for g in range(1, n+1):
        q = p[:g] + (n+1,) + p[g:]
        texts = []
        for c, z in enumerate(cuts(q)):
            levels = row(z)
            s = sum(levels)
            assert fast.pop(z) == s
            b = breadth(z)
            data[g,c] = (s, b, levels)
            texts.append(str(s) + ('*' if b < 4 else '.'))
        print(g, breadth(q, True), *texts)
    assert not fast and len(data) == n * (n+1)
    best = data[8,0]
    assert best[0:2] == (3181, 3) and best[0] > 2 * max(parents)
    assert best[2][-3] == comb(n+1,2) - 1
    assert max(a[0] for (g,c),a in data.items() if g == 8 and c != 0) == 3117
    assert [(c,a[0]) for (g,c),a in data.items() if g == 8 and a[1]>=4] == [(8,3092)]
    assert all(a[0] < best[0] for k,a in data.items() if k != (8,0) and a[1] < 4)
    assert data[11,6][:2] == (3431, 4)
    assert all(a[0] < 3431 for k,a in data.items() if k != (11,6))
    counts = split_counts(p, 8)
    assert counts == (1589, 2127, 535, 3181)
    print('gap 8 at displayed cut: D(parent), marked, overlap, D(child):', *counts)
    print('top linear-defective address (8,0), counts by length:', *best[2])
    print('unique global winner (11,6), counts by length:', *data[11,6][2])


if __name__ == '__main__':
    assert __debug__, 'run with assertions enabled'
    small()
    witness()
