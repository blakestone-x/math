#!/usr/bin/env python3
"""Exact small-case checks for batch 2937; standard library, no tolerances."""
from collections import Counter
from math import gcd


def partitions(prefix=(0,)):
    """Blocks of offsets 1,...,6 numbered in order of first appearance."""
    if len(prefix) == 6:
        yield prefix
    else:
        for new in range(max(prefix) + 2):
            yield from partitions(prefix + (new,))


def seven_columns():
    labels = set(range(1, 7))
    counts = Counter()
    words = list(partitions())
    assert len(set(words)) == len(words) == 203
    for word in words:
        freqs = Counter(word)
        pattern = tuple(sorted(freqs.values(), reverse=True))
        if pattern[0] > 4:
            continue
        colors = (-1,) + word
        D = {j: {k for k in labels - {j}
                 if colors[(-k) % 7] != colors[(j-k) % 7]}
             for j in labels}
        if max(map(len, D.values())) > 3:
            continue
        tight = {j for j in labels if len(D[j]) == 3}
        assert tight
        meet = labels.intersection(*(D[j] | {j} for j in tight))
        if pattern[0] == 4:
            dominant, = [k for k, v in freqs.items() if v == 4]
            assert meet == {k for k in labels if colors[(-k) % 7] != dominant}
            assert len(meet) == 2
        else:
            assert pattern == (3, 3) and not meet
        counts[pattern] += 1
    assert counts == {(4, 2): 6, (4, 1, 1): 6, (3, 3): 1}
    print('partitions:', len(words), 'retained:', sum(counts.values()))
    for pattern, count in sorted(counts.items()):
        print(' ', pattern, count, 'minority pair' if pattern[0] == 4 else 'empty')


def polygons():
    # For a composite candidate its least prime is <= its cofactor <= 7.
    values = {}
    for k in range(21, 50, 2):
        p = next((i for i in range(2, k) if k % i == 0), k)
        if p <= k // p <= 7:
            values[k] = sum(gcd(i, k) == 1 for i in range(1, k))
    assert values == {21: 12, 25: 20, 35: 24, 49: 42}
    assert [k for k, phi in values.items() if phi == k - 7] == [49]
    print('composite k and phi(k):', sorted(values.items()))


def dimensions():
    # Diagnostics for dimension bounds proved for unbounded s in the text.
    assert [(k, f) for k in range(6, 9)
            for f in range(12-k, k) if k % f == 0] == [(8, 4)]
    closed, last = [], []
    for s in range(7, 201):
        for e in range(5):
            for k in range(3, s):
                if 2*k - 2*(e*(k+1)//s) <= 3:
                    closed.append((s, e, k))
            for r in range(4):
                p = 3-r
                if e > r+1:
                    continue
                seven_kernel = e == r+1 and r <= 2
                for ell in range(1, s-1):
                    if seven_kernel:
                        if 2*ell <= e*(ell+2)//s + 4*(ell+2)//s:
                            assert ell <= 1
                    elif 2*ell - 2*(e*(ell+2)//s) <= 2*p:
                        assert ell <= 2 or (ell == 3 and e == r == 0)
                for u in range(2):
                    if seven_kernel and u:
                        continue
                    for a in range(p+2-2*u, 2*s-e+1):
                        if s*(a+2*u-p) <= 2*(1+u)*(a+e):
                            last.append((s, e, r, u, a))
    assert closed == [(7, 4, 3), (8, 4, 3)]
    assert last == [(7, 4, 3, 1, 0), (8, 4, 3, 1, 0)]
    print('diagnostic 7 <= s <= 200; closed (s,e,k):', closed)
    print('one-direction support exceptions (s,e,r,u,a):', last)


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('assertions required')
    seven_columns()
    polygons()
    dimensions()
