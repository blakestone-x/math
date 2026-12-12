#!/usr/bin/env python3
"""Exhaustive small-case regression tests for prefix_encoder.py."""
from collections import Counter
from itertools import product
from math import comb
from prefix_encoder import PrefixEncoder, count_completions


def check(condition, message):
    if not condition:
        raise AssertionError(message)


def rejected(function, *args):
    try:
        function(*args)
    except ValueError:
        return
    raise AssertionError("unexpected acceptance")


def words(q, size):
    return product(range(q), repeat=size)


def test(q, m, k):
    enc = PrefixEncoder(q, m, k)
    check(enc.size == q**m - comb(m-k+1, 2) * q**(m-k), "root count")
    # Independent direct enumeration. Each word contributes separately to
    # every repeated pair, even if many equalities hold simultaneously.
    brute_events = {pair: Counter() for pair in enc.events}
    valid = Counter()
    for word in words(q, m):
        windows = [word[i:i+k] for i in range(m-k+1)]
        if len(set(windows)) == len(windows):
            valid.update(word[:h] for h in range(m+1))
        for (i, j), counts in brute_events.items():
            if windows[i] == windows[j]:
                counts.update(word[:h] for h in range(m+1))
    prefixes = comparisons = overlaps = negative = slack = 0
    for h in range(m+1):
        for p in words(q, h):
            prefixes += 1
            expected = q**(m-h)
            for pair, part in enc.events.items():
                c = count_completions(q, p, part)
                check(c == brute_events[pair][p], "event count mismatch")
                expected -= c
                comparisons += 1
                if pair[1] - pair[0] < k:
                    overlaps += 1
            signed = enc.capacity(p)
            check(signed == expected, "prefix capacity mismatch")
            check(max(0, signed) <= valid[p], "overcount of unique words")
            negative += signed < 0
            if h < m:
                sizes = [enc.capacity(p + (x,)) for x in range(q)]
                check(sum(sizes) == signed, "signed additivity failed")
                clipped = sum(max(0, x) for x in sizes)
                check(clipped >= max(0, signed), "too little child capacity")
                slack += 0 < signed < clipped
            else:
                check((signed == 1) == (valid[p] == 1), "incorrect leaf")
    image = {}
    for rank in range(enc.size):
        word = enc.encode_rank(rank)
        check(valid[word] == 1 and word not in image, "collision or repetition")
        check(enc.decode_rank(word) == rank, "rank round trip")
        image[word] = rank
    rejected(enc.encode_rank, -1)
    rejected(enc.encode_rank, enc.size)
    payloads = {}
    for p in words(q, enc.payload_length):
        word = enc.encode_payload(p)
        check(enc.decode_payload(word) == p, "payload round trip")
        check(word not in payloads, "payload collision")
        payloads[word] = p
    # Every word is tested, including unique words outside the images.
    for word in words(q, m):
        if word not in image:
            rejected(enc.decode_rank, word)
        if word not in payloads:
            rejected(enc.decode_payload, word)
    check(overlaps and negative, "insufficient test coverage")
    print(q, m, k, prefixes, comparisons, overlaps, negative, slack, valid[()],
          len(image), enc.payload_length, len(payloads), valid[()] - len(image))


if __name__ == "__main__":
    print("q m k prefixes event_tests overlap_tests negative positive_slack "
          "unique ranks payload_length payloads unused_unique")
    for case in [(2, 8, 4), (2, 9, 4), (3, 7, 3), (3, 8, 6), (2, 12, 10)]:
        test(*case)
    rejected(PrefixEncoder, 2, 7, 3)
    # A unique word can follow positive-capacity prefixes and still be outside
    # the assigned subintervals. Decoding must reject this tempting alias.
    enc = PrefixEncoder(2, 8, 4)
    alias = tuple(map(int, "00010100"))
    check(all(enc.capacity(alias[:h]) > 0 for h in range(9)), "alias prefixes")
    rank = sum(max(0, enc.capacity(alias[:i] + (a,)))
               for i, y in enumerate(alias) for a in range(y))
    check(rank == 2 and enc.encode_rank(rank) == tuple(map(int, "00100001")),
          "alias regression")
    rejected(enc.decode_rank, alias)
    print("Rejected alias 00010100. Rank 2 maps to 00100001.")
    print("All checks passed.")
