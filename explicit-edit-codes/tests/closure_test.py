#!/usr/bin/env python3
"""Small exhaustive binary deletion-code tests. Python 3.10+, standard library.

For each finite case, enumerate every (L-1)-unique word of length n, every
distinct subsequence of length n-t, and every confusable pair. This is an
exponential test harness, not a proposed method for finding all rules at scale.
All pairs of equal syndrome supply rules, even when the two endpoints have a
syndrome different from the test word's. There are no spacing or endpoint
exclusions. The two directed versions of an edge are both included.

Usage: python3 closure_test.py
"""
from collections import Counter, defaultdict
from functools import reduce
from hashlib import sha256
from itertools import combinations, product
from operator import xor


def check(condition, message):
    if not condition:
        raise AssertionError(message)


def grams(word, size):
    return [word[i:i+size] for i in range(len(word) - size + 1)]


def mask(word, length):
    """An L-gram interpreted in binary is the zero-based bit index."""
    return sum(1 << int(g, 2) for g in grams(word, length))


def bits(value):
    while value:
        bit = value & -value
        yield bit.bit_length() - 1
        value -= bit


def linear(value, columns):
    return reduce(xor, (columns[i] for i in bits(value)), 0)


def build(n, length, t):
    """Return all eligible inputs and all edges without duplicate witnesses."""
    W, A = [], []
    bins = defaultdict(list)
    for letters in product("01", repeat=n):
        word = ''.join(letters)
        shorter = grams(word, length - 1)
        if len(shorter) != len(set(shorter)):
            continue
        value = mask(word, length)
        check(value.bit_count() == n - length + 1, "non-Boolean spectrum")
        i = len(W)
        W.append(word)
        A.append(value)
        desc = {''.join(word[h] for h in indices)
                for indices in combinations(range(n), n - t)}
        for s in desc:
            bins[s].append(i)
    check(len(set(A)) == len(W), "noninjective spectra")
    edges = sorted({pair for parents in bins.values()
                    for pair in combinations(parents, 2)})
    return W, A, bins, edges


def saturation(start, rules):
    """Synchronous exhaustive iteration to the least fixed point."""
    seen, depth = start, 0
    while True:
        after = seen
        for neg, pos in rules:
            if neg & ~seen == 0:
                after |= pos
        if after == seen:
            return seen, depth
        seen = after
        depth += 1


def saturate_asynchronously(start, rules):
    """Independent implementation with sets, reverse order and in-place updates."""
    seen = set(bits(start))
    old_size = -1
    while len(seen) != old_size:
        old_size = len(seen)
        for neg, pos in reversed(rules):
            if neg <= seen:
                seen.update(pos)
    return sum(1 << i for i in seen)


def dot(z, value):
    return (z & value).bit_count() & 1


def canonical(rows):
    """Solve row.z = 1 over GF(2), preferring least significant pivots.

    Return (z, empty set) or (None, odd set of rows with XOR zero).
    The free coordinates of z are zero. Provenance tracks inconsistency.
    """
    basis = {}
    for row in sorted(set(rows)):
        r, rhs, used = row, 1, {row}
        while r:
            pivot = r & -r
            if pivot not in basis:
                basis[pivot] = (r, rhs, used)
                break
            q, val, witness = basis[pivot]
            r ^= q
            rhs ^= val
            used ^= witness
        if not r and rhs:
            check(len(used) % 2 and reduce(xor, used, 0) == 0, "bad certificate")
            return None, used
    z = 0
    for pivot in sorted(basis, reverse=True):
        r, rhs, _ = basis[pivot]
        if dot(z, r) != rhs:
            z |= pivot
    check(all(dot(z, r) == 1 for r in rows), "not a solution")
    return z, set()


def analyse(case, show=True):
    n, L, t, width, seed = case
    W, A, bins, edges = build(n, L, t)
    # Low width bits of SHA256("seed:index"), read as a big-endian integer.
    # This selects a reproducible matrix, without a randomness assumption.
    columns = [int.from_bytes(sha256(f"{seed}:{i}".encode()).digest(), 'big')
               % (1 << width) for i in range(1 << L)]
    H = [linear(w, columns) for w in A]
    residual = [(i, j) for i, j in edges if H[i] == H[j]]
    rules = sorted({(A[i] & ~A[j], A[j] & ~A[i])
                    for a, b in residual for i, j in ((a, b), (b, a))})
    setrules = [(set(bits(neg)), set(bits(pos))) for neg, pos in rules]
    for neg, pos in rules:
        check(neg and pos and not (neg & pos), "bad rule")
        check(linear(neg | pos, columns) == 0, "nonzero syndrome")
    closures, depths, colors = [], [], []
    systems = {}
    one_step = []
    forward = []
    one_way = sorted({(A[i] & ~A[j], A[j] & ~A[i]) for i, j in residual})
    for a in A:
        S, depth = saturation(a, rules)
        check(S == saturate_asynchronously(a, setrules), "order dependence")
        closures.append(S)
        depths.append(depth)
        if S not in systems:
            rows = {neg | pos for neg, pos in rules if not (neg & ~S)}
            check(all((r & ~S) == 0 for r in rows), "not closed")
            systems[S] = canonical(rows)
        z, witness = systems[S]
        colors.append(None if z is None else dot(z, a))
        short = a
        for neg, pos in rules:
            if not (neg & ~a):
                short |= pos
        one_step.append(short)
        forward.append(saturation(a, one_way)[0])

    kept_edges = []
    for i, j in residual:
        check(closures[i] == closures[j], "unequal fixed points on an edge")
        check((colors[i] is None) == (colors[j] is None), "mixed acceptance")
        if colors[i] is not None:
            check(colors[i] ^ colors[j] == 1, "improper coloring")
            kept_edges.append((i, j))
    # Verify independently from the original channel outputs. Every retained
    # word must be uniquely decodable given any descendant and its two labels.
    largest_class = Counter()
    for i, color in enumerate(colors):
        if color is not None:
            largest_class[H[i], color] += 1
    decodings = 0
    for parents in bins.values():
        lookup = {}
        for i in parents:
            if colors[i] is None:
                continue
            key = H[i], colors[i]
            check(key not in lookup, "ambiguous decoder")
            lookup[key] = i
            decodings += 1
    # Negative controls on the same data. Save concrete witnesses for review.
    controls = {}
    def record(name, i, j):
        controls.setdefault(name, (W[i], W[j]))
    for i, j in residual:
        if forward[i] != forward[j]:
            record('one_way', i, j)
        if one_step[i] != one_step[j]:
            record('one_round', i, j)
        if colors[i] is None:
            record('force_zero_on_inconsistency', i, j)
    for i, j in kept_edges:
        record('omit_color_bit', i, j)
        if A[i].bit_count() % 2:
            # All differences are even-weight. The all-ones vector is null,
            # so changing only one endpoint's solution may erase the color gap.
            S = closures[i]
            z2 = systems[S][0] ^ ((1 << (1 << L)) - 1)
            check(all(dot(z2, a | b) == 1 for a, b in rules if not a & ~S),
                  "alternate solution invalid")
            check(dot(z2, A[i]) == colors[j], "alternative solution control")
            record('different_solutions', i, j)
            break
    incident = {i for pair in residual for i in pair}
    isolated_rejections = sum(i not in incident and color is None
                              for i, color in enumerate(colors))
    result = (len(W), len(edges), len(residual), len(rules), max(depths),
              len(W) - colors.count(None), len(kept_edges),
              max(largest_class.values(), default=0), decodings, isolated_rejections)
    if show:
        print(" ".join(map(str, (*case, *result))))
    return result, controls


CASES = [
    (7, 4, 2, 6, 0),
    (8, 4, 2, 8, 0),
    (8, 5, 2, 8, 0),
    (9, 6, 2, 9, 0),
    (10, 7, 2, 10, 0),
    (11, 7, 2, 10, 0),
]


if __name__ == '__main__':
    print("n L t bits seed words edges residual rules rounds accepted "
          "accepted_edges largest_class decoder_cases isolated_rejections")
    controls = {}
    totals = Counter()
    for case in CASES:
        result, found = analyse(case)
        check(result[6] > 0, "no accepted conflicts to test")
        totals.update(dict(zip(("words", "edges", "residual", "rules", "rounds",
                                "accepted", "accepted_edges", "largest", "decoder_cases",
                                "isolated_rejections"), result)))
        for name, pair in found.items():
            controls.setdefault(name, (case, pair))
    print("Totals", *(f"{k}={v}" for k, v in totals.items() if k not in ("largest", "rounds")))
    print("Negative controls (case and confusable pair)")
    for name, witness in sorted(controls.items()):
        print(name, *witness)
    check(len(controls) == 5, "a negative control was not exercised")
    print("All checks passed.")
