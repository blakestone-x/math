"""Deterministic finite cross-checks for tuple indexing and terminal binary rows.

Run with Python 3.10+ (standard library). Coordinates are numbered from the
least significant bit, so vector >> (j+1) is the suffix beyond coordinate j.
"""
from bisect import bisect_left
from collections import defaultdict
from itertools import combinations, combinations_with_replacement


def subsets(values, limit):
    for size in range(min(len(values), limit) + 1):
        yield from combinations(values, size)


def test_index():
    total = nonzero = prefixes = 0
    # All distinct unordered tuples, in last-ID insertion batches. Include
    # collisions, a constant hash, and a hash label absent from each index.
    for t, labels in [(2, (0, 1, 3, 1, 2, 0)), (3, (0,) * 6),
                      (3, (2, 3, 1, 0, 3, 1)), (4, (0, 2, 1, 0, 3, 2))]:
        ids = tuple(range(len(labels)))
        records = []
        index = defaultdict(list)
        for last in ids:
            for prev in combinations(range(last), t - 1):
                item = prev + (last,)
                h = 0
                for i in item:
                    h ^= labels[i]
                for subset in subsets(item, t):
                    index[h, subset].append(len(records))
                records.append((h, item))
        assert sum(map(len, index.values())) == len(records) * (1 << t)
        for forbidden in subsets(ids, len(ids)):
            F = frozenset(forbidden)
            for h in range(5):
                parts = [((-1) ** len(s), index.get((h, s), ()))
                         for s in subsets(forbidden, t)]
                for lo, end in combinations_with_replacement(range(len(records) + 1), 2):
                    got = sum(sign * (bisect_left(pos, end) - bisect_left(pos, lo))
                              for sign, pos in parts)
                    want = sum(k == h and F.isdisjoint(item)
                               for k, item in records[lo:end])
                    if got != want:
                        raise AssertionError((t, labels, forbidden, h, lo, end, got, want))
                    total += 1
                    nonzero += got > 0
                    prefixes += lo == 0
    print(f"PASS inclusion-exclusion: {total} interval counts, {prefixes} prefixes, "
          f"{nonzero} positive counts")
    print("  t = 2, 3, 4. All 64 forbidden sets on 6 IDs, all half-open intervals, "
          "5 hash labels per instance.")


def dot(row, vector):
    return (row & vector).bit_count() & 1


def grouped(vectors, rows, j, prefix):
    bins = defaultdict(lambda: [0, 0, 0, 0])
    for u in vectors:
        key = tuple(dot(p, u) for p in rows), u >> (j + 1)
        bins[key][2 * ((u >> j) & 1) + dot(prefix, u)] += 1
    same = opposite = 0
    for a, b, c, d in bins.values():
        same += a * c + b * d
        opposite += a * d + b * c
    return same, opposite


def test_rows():
    comparisons = halved = selected = 0
    traces = []
    for width, vectors in [(4, (0, 0, 0, 0)), (4, (0, 1, 1, 2, 6, 7, 7, 15)),
                           (5, tuple(range(32)) + (0, 12, 12, 27)),
                           (6, (3, 5, 33, 33, 40, 7, 9, 0, 14, 31, 32, 56, 60, 63))]:
        # This expansion belongs to the reference test only. Keep repeated
        # tuple vectors as distinct occurrences, dropping zero differences.
        differences = [u ^ v for u, v in combinations(vectors, 2) if u != v]

        def check(rows, j, prefix):
            nonlocal comparisons
            got = grouped(vectors, rows, j, prefix)
            want = [0, 0]
            for delta in differences:
                if delta.bit_length() == j + 1 and not any(dot(p, delta) for p in rows):
                    want[dot(prefix, delta)] += 1
            if got != tuple(want):
                raise AssertionError((width, rows, j, prefix, got, want))
            comparisons += 1
            return got

        # Compare every possible prefix under six prior matrices, including dependent rows.
        for rows in ((), (0,), (3,), (5, 9), (1, 2, 3), (7, 7, 8)):
            for j in range(width):
                for prefix in range(1 << j):
                    check(rows, j, prefix)

        for irregular in ((), (1, 3, 3, 9, (1 << width) - 1)):
            rows = []
            live = differences + list(irregular)
            trace = [len(live)]
            while live:
                prefix = predicted = 0
                for j in range(width):
                    counts = list(check(rows, j, prefix))
                    for delta in irregular:
                        if delta >> j == 1 and not any(dot(p, delta) for p in rows):
                            counts[dot(prefix, delta)] += 1
                    # Bit one flips the parity of every member of this group.
                    bit = int(counts[0] > counts[1])
                    prefix |= bit << j
                    predicted += min(counts)
                    selected += 1
                survivors = [d for d in live if dot(prefix, d) == 0]
                if len(survivors) != predicted or 2 * len(survivors) > len(live):
                    raise AssertionError((rows, prefix, predicted, live, survivors))
                rows.append(prefix)
                halved += 1
                live = survivors
                trace.append(len(live))
            traces.append((width, len(irregular), trace))
    print(f"PASS terminal groups: {comparisons} parity-count comparisons, "
          f"{selected} greedy bits, {halved} rows checked against brute force")
    for width, extra, trace in traces:
        print(f"  width {width}, extra vectors {extra}, surviving multiplicities {trace}")


if __name__ == "__main__":
    test_index()
    test_rows()
    print("All finite checks passed.")
