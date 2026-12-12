#!/usr/bin/env python3
"""Independent finite checks of the local geometry and encoding mechanisms.

Run with Python 3.8+ and the standard library, with assertions enabled.
The geometry tests use reduced parameters satisfying the local hypotheses.
The buffer tests use synthetic one-bit compressors. No full code is constructed.

Expected totals
  8,384 interior edits including 2,717 overlapping prefix/suffix cases
  267,661 transfers including 30,570 extensions crossing the join
  532,996 one-sided trimming tests
  47,244 synthetic buffer round trips
"""

from collections import Counter
from itertools import product


def debruijn(q, k):
    """Return a lexicographic de Bruijn cycle opened with k-1 extra letters."""
    work = [0] * (q * k + 1)
    cycle = []

    def visit(position, period):
        if position > k:
            if k % period == 0:
                cycle.extend(work[1:period + 1])
            return
        work[position] = work[position - period]
        visit(position + 1, period)
        for letter in range(work[position - period] + 1, q):
            work[position] = letter
            visit(position + 1, position)

    visit(1, 1)
    return "".join(map(str, cycle + cycle[:k - 1]))


def windows(word, length):
    return [word[i:i + length] for i in range(len(word) - length + 1)]


def common_prefix_length(first, second):
    return next(
        (i for i, (a, b) in enumerate(zip(first, second)) if a != b),
        min(len(first), len(second)),
    )


def check_geometry():
    examples = {
        (2, 6, 1): (94, 43),
        (2, 6, 2): (306, 124),
        (2, 6, 3): (588, 229),
        (3, 4, 2): (1584, 437),
        (4, 3, 2): (1920, 382),
        (2, 7, 3): (3892, 1502),
    }
    cases = overlaps = 0
    for (q, k, b), expected in examples.items():
        x = debruijn(q, k)
        n = len(x)
        length = 3 * (k + b + 1)
        m = length - 1
        assert len(set(windows(x, k))) == n - k + 1 == q ** k
        subtotal = overlap = 0
        for start in range(m, n - m + 1):
            for u in range(min(b, n - m - start) + 1):
                removed = x[start:start + u]
                for v in range(b + 1):
                    for letters in product(map(str, range(q)), repeat=v):
                        inserted = "".join(letters)
                        if inserted == removed:
                            continue
                        y = x[:start] + inserted + x[start + u:]
                        delta = v - u
                        ell = common_prefix_length(x, y)
                        c = n - common_prefix_length(x[::-1], y[::-1])
                        assert ell < min(len(x), len(y))
                        assert c > 0 and c + delta > 0
                        assert 0 <= ell - start < k + b
                        assert 0 <= start + u - c < k + b
                        subtotal += 1
                        overlap += int(c < ell)
                        negative = x[ell - m:c + m]
                        positive = y[ell - m:c + m + delta]
                        left = x[ell - m:start]
                        right = x[start + u:c + m]
                        assert m - k - b <= len(left) <= m
                        assert m - k - b <= len(right) <= m
                        assert negative == left + removed + right
                        assert positive == left + inserted + right
                        assert min(len(negative), len(positive)) >= length
                        assert max(len(negative), len(positive)) <= 2 * m + b
                        vertices = windows(negative, m)
                        changed = windows(positive, m)
                        assert len(set(vertices)) == len(vertices)
                        assert len(set(changed)) == len(changed)
                        assert vertices[0] == changed[0]
                        assert vertices[-1] == changed[-1]
                        assert set(vertices) & set(changed) == {
                            vertices[0], vertices[-1]
                        }
                        # Integer multisets on both sides of the equality.
                        before = Counter(windows(x, length) + windows(positive, length))
                        after = Counter(windows(y, length) + windows(negative, length))
                        assert before == after
        assert (subtotal, overlap) == expected
        cases += subtotal
        overlaps += overlap
    assert (cases, overlaps) == (8384, 2717)
    print(f"Geometry passed {cases:,} edits, {overlaps:,} overlapping")


def check_transfers():
    cases = straddling = 0
    for b in (1, 2, 3):
        for k in (b + 1, b + 2, b + 5):
            length = 3 * (k + b + 1)
            m = length - 1
            flanks = range(m - k - b, m + 1)
            for left_len, right_len in product(flanks, repeat=2):
                # Distinct symbolic tokens make all erroneous shifts observable.
                left = [("A", i) for i in range(left_len)]
                right = [("B", i) for i in range(right_len)]
                joined = left + right
                for u, v in product(range(b + 1), repeat=2):
                    if u == v == 0:
                        continue
                    removed = [("U", i) for i in range(u)]
                    inserted = [("V", i) for i in range(v)]
                    negative = left + removed + right
                    positive = left + inserted + right
                    d = len(negative) - length
                    for i in range(len(positive) - k + 1):
                        known = [a for a in positive[i:i + k] if a[0] != "V"]
                        start = joined.index(known[0])
                        assert joined[start:start + len(known)] == known
                        idx = min(start, len(joined) - k)
                        assert idx <= start and idx + k >= start + len(known)
                        assert 0 <= k - len(known) <= b
                        extended = joined[idx:idx + k]
                        if idx < left_len < idx + k:
                            straddling += 1
                            cut = left_len - idx
                            transferred = (extended[:cut] + removed + extended[cut:])[:k]
                            new = idx
                        else:
                            transferred = extended
                            new = idx + u * int(idx >= left_len)
                        assert transferred == negative[new:new + k]
                        assert any(off <= new and new + k <= off + length
                                   for off in (0, d // 2, d))
                        cases += 1
    assert (cases, straddling) == (267661, 30570)
    print(f"Transfers passed {cases:,} cases, {straddling:,} straddling")


def binary_words(maximum):
    return ["".join(bits) for size in range(maximum + 1)
            for bits in product("01", repeat=size)]


def check_trimming():
    count = 0
    words = binary_words(8)
    for b in (1, 2, 3):
        replacements = binary_words(b)
        for x in words:
            for start in range(len(x) + 1):
                for u in range(min(b, len(x) - start) + 1):
                    for inserted in replacements:
                        if x[start:start + u] == inserted:
                            continue
                        y = x[:start] + inserted + x[start + u:]
                        for first, second in ((x[1:], y[1:]), (x[:-1], y[:-1])):
                            left = common_prefix_length(first, second)
                            right = common_prefix_length(first[::-1], second[::-1])
                            # Shorten a matching suffix if it overlaps the prefix.
                            right = min(right, min(len(first), len(second)) - left)
                            assert max(len(first), len(second)) - left - right <= b
                            count += 1
    assert count == 532996
    print(f"Trimming passed {count:,} cases")


def missing_bit(mode, tail):
    if mode == "zero":
        return "0"
    return str((1 + tail.count("1") + len(tail)) % 2)


def check_buffers():
    # An injective failure map drops the last seed bit on its failure set.
    count = 0
    for seed_len, tail_len in product(range(1, 6), range(1, 8)):
        width = seed_len + tail_len
        for mode in ("none", "parity", "zero"):
            seen = set()
            for message in range(2 ** width):
                original = format(message, "0" + str(width) + "b")
                buf = original
                while len(buf) > seed_len:
                    seed, tail = buf[:seed_len], buf[seed_len:]
                    if mode == "none" or seed[-1] != missing_bit(mode, tail):
                        break
                    buf = seed[:-1] + tail
                assert buf not in seen
                seen.add(buf)
                while len(buf) < width:
                    prefix, tail = buf[:seed_len - 1], buf[seed_len - 1:]
                    buf = prefix + missing_bit(mode, tail) + tail
                assert buf == original
                count += 1
    assert count == 47244
    print(f"Buffer inversion passed {count:,} synthetic round trips")


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run without -O so assertions are enabled.")
    check_geometry()
    check_transfers()
    check_trimming()
    check_buffers()
