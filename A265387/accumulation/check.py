#!/usr/bin/env python3
"""Exact finite diagnostics for the proof. Run with Python 3.9+ and assertions."""

from fractions import Fraction as Q


def gray(x):
    return x ^ (x >> 1)


def prefix_test():
    expected = {
        (1, 2): [(2, 2), (1, 3)], (1, 3): [(1, 3), (1, 3)],
        (2, 2): [(1, 3), (1, 3)], (2, 3): [(1, 3), (1, 2)],
        (3, 2): [(1, 3), (1, 2)], (3, 3): [(1, 2), (1, 2)],
    }
    for u, v in expected:
        targets = []
        for carry in (0, 1):
            w = u + v + carry
            step = int(w >= 4)
            targets.append((v >> step, gray(w) >> step))
        assert targets == expected[u, v]
    states = set(expected)
    for _ in range(3):
        states = {q for p in states for q in expected[p]}
    assert states == {(1, 3)}
    print("Prefix table: all 12 edges confirmed, absorption within 3 steps.")


def valuation(q):
    def v(n):
        assert n > 0
        return (n & -n).bit_length() - 1
    return v(q.numerator) - v(q.denominator)


def rational_test():
    # A prefix of width m followed by a block of width t repeated forever.
    # Gray-transform two copies of the block. Only the first copy can differ.
    count = negative_h = 0
    for m in range(6):
        for t in range(1, 8):
            mask = (1 << t) - 1
            for prefix in range(1 << m):
                for block in range(mask + 1):
                    if not (prefix or block):
                        continue
                    v = Q(prefix * mask + block, (1 << m) * mask)
                    full = (prefix << (2*t)) | (block << t) | block
                    transformed = gray(full)
                    u = Q((transformed >> t) * mask + (transformed & mask),
                          (1 << (m+t)) * mask)
                    assert valuation(u) == valuation(v) - 1
                    negative_h += int(valuation(v) > 0)
                    count += 1
    print(f"Valuation (2): {count} nonzero eventually periodic words"
          f" including {negative_h} with h < 0.")


def grid_test(bits=9):
    # A word with 'bits' prefix bits and constant tail b is encoded by
    # appending b once to the prefix. All values below use units 2^(-bits-1).
    scale = 2 << bits
    values = [i + (i & 1) for i in range(scale)]
    images = [gray(i) for i in range(scale)]
    jumps = tails = gaps = 0
    for i in range(scale):
        x, u = values[i], images[i]
        assert 2*u <= 3*x
        for j in range(i):
            y, v = values[j], images[j]
            weight = 1 << ((i ^ j).bit_length() - 1)
            assert 2 * abs(abs(u - v) - weight) <= 3 * (x - y)
            jumps += 1
            # The word for x ends in ones and y agrees into that run.
            if i & 1 and weight < ((i+1) & -(i+1)):
                # weight is the differing bit. Its predecessor must be one.
                if 2 * weight >= ((i+1) & -(i+1)):
                    continue
                suffix = (~j) & (2 * weight - 1)
                assert x - y == suffix + (suffix & 1)
                assert v - u == gray(suffix)
                tails += 1
        for r in (Q(101, 100), Q(9, 8), Q(4, 3), Q(149, 100)):
            bound = min((r-1)/2, (Q(3, 2)-r)/4, Q(1, 4))
            assert abs(u + r*x - scale) >= scale * bound
            gaps += 1
    print(f"Jump (3): {jumps} pairs including both encodings of inner dyadics.")
    print(f"Gap (4): {gaps} cases. Complemented tails (5): {tails} pairs.")


def discrepancy_test():
    # Each row is (numerator on the 1/1024 grid, constant tail bit).
    # Two exact three-row segments at times -1, 0, 1. The ratio agreement
    # lasts for this comparison only. No extension to a trajectory is assumed.
    def read(n, tail):
        return Q(n, 1024), Q(gray(2*n - tail), 2048)

    def segment(first, second):
        x, u = read(*first)
        y, v = read(*second)
        z = (u + 2*v) / 4
        assert all(Q(1, 2) <= val < Q(3, 4) for val in (x, z))
        return x, y, z, u, v

    x, y, z, u, v = segment((640, 0), (768, 1))
    xp, yp, zp, up, vp = segment((625, 0), (750, 1))
    c = yp / y
    assert c == xp / x == zp / z
    delta = vp - c*v
    assert delta > 0 and up - c*u == -2 * delta
    assert delta == read(18, 0)[1] + (1-c)*v
    weight = 1 << ((640 ^ 625).bit_length() - 1)
    assert abs(2 * delta - Q(weight, 1024)) <= (1-c) * (u + Q(3, 2)*x)
    print(f"Backward step (5)-(6): c = {c}, delta(0) = {delta},"
          f" delta(-1) = {up - c*u}.")


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Please run with assertions enabled.")
    prefix_test()
    rational_test()
    grid_test()
    discrepancy_test()
    print("All finite diagnostics passed. The proof for all periods is in README.md.")
