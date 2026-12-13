"""Integer population checks for the regular pentagon third-distance spectrum.

This tests the bookkeeping of the analytic proof, not the geometric reduction.
The third-length codes P, 1, low, N, high refer to its five distinct regimes.
"""
from itertools import product


def span(lo, hi):
    return set(range(lo, hi + 1))


def hits(i):
    # Each unsupported site may have 0, 1, or 2 hits when d > 1.
    return {sum(word) for word in product((0, 1, 2), repeat=i)}


def spectra(j, b, i):
    assert 0 <= i < j <= 5 and b >= 0
    inner = hits(i)
    assert inner == span(0, 2 * i)
    actual = {
        "P": {2 * j} if b == i == 0 else set(),
        "1": {5} if b == 0 and i == 1 else set(),
        "low": inner - {0} if b == 0 else set(),
        "N": {2 * b + x for x in inner} - {0} if b <= 5 else set(),
        "high": {x + t for x in inner for t in range(11) if t <= b} - {0},
    }
    assert actual["low"] == (span(1, 2 * i) if not b else set())
    assert actual["N"] == (span(max(1, 2 * b), 2 * b + 2 * i) if b <= 5 else set())
    assert actual["high"] == span(1, min(10, b) + 2 * i)
    return actual


def maximum(f):
    if f <= 5:
        return 2 * f
    if f <= 14:
        return 2 * ((f + 4) // 2)
    return min(f - 1, 18)


def witness(f):
    if f <= 5:
        return f, 0, 0, "P"
    if f <= 14:
        j = (f - 3) // 2
        return j, f - 2 * j + 1, j - 1, "N"
    return 5, f - 9, 4, "high"


def check():
    population_count = 0
    counts = []
    equality = []
    for f in range(1, 101):
        best = 0
        for j in range(1, 6):
            for i in range(j):
                b = f - j - i
                if b < 0:
                    continue
                population_count += 1
                for regime, values in spectra(j, b, i).items():
                    best = max(best, max(values, default=0))
                    if f + 5 in values:
                        equality.append((f, j, b, i, regime))
        j, b, i, regime = witness(f)
        assert j + b + i == f and best in spectra(j, b, i)[regime]
        assert best == maximum(f) <= min(f + 5, 18)
        counts.append(best)
    assert equality == [(5, 5, 0, 0, "P")]
    print("populations:", population_count)
    print("M(1..19):", *counts[:19])
    print("equality (f, j, b, i, regime):", equality)
    print("PASS: all positive f through 100")


if __name__ == "__main__":
    check()
