"""Reproduce the marked random two-order experiment. Requires Python 3.10+ and numpy.
Run python falsification.py > rerun.csv. Rows aggregate independent trials at each n.
"""
from bisect import bisect_left
import csv
import math
from itertools import permutations
import sys
import numpy as np

SEED = 9400721
DESIGN = ((256, 3000), (1024, 2200), (4096, 1400), (16384, 900), (65536, 500), (262144, 240))


def height(values):
    # tails[j] is the smallest last value of a subsequence of length j+1.
    tails = []
    for y in values:
        pos = bisect_left(tails, y)
        if pos == len(tails):
            tails.append(y)
        else:
            tails[pos] = y
    return len(tails)


def sample(rng, n, bins):
    # Rank the events by the first coordinate. Conditional on the first-coordinate
    # bin counts, second coordinates in that order are independent uniforms.
    counts = rng.multinomial(n, np.full(bins, 1 / bins))
    ends = np.cumsum(counts).tolist()
    ys = rng.random(n).tolist()
    return ends, ys


def marked(ends, ys, m):
    bins = len(ends)
    assert bins % m == 0
    augmented = []
    forced = m - 1
    start = 0
    for j, end in enumerate(ends[bins // m - 1::bins // m]):
        segment = ys[start:end]
        lo, hi = j / m, (j + 1) / m
        forced += height([y for y in segment if lo < y < hi])
        if j:
            augmented.append(lo)
        augmented.extend(segment)
        start = end
    return height(augmented), forced


def check():
    # Brute force all subsequences at small n, requiring every inserted anchor
    # in the constrained version. Doubles as a check of empty bins.
    rng = np.random.default_rng(8291)
    for n in range(8):
        for _ in range(12):
            ends, ys = sample(rng, n, 4)
            for m in (1, 2, 4):
                pairs = [(1 + 2 * bisect_left(ends, i + 1), y, False)
                         for i, y in enumerate(ys)]
                pairs += [(2 * j * (4 // m), j / m, True) for j in range(1, m)]
                pairs.sort(key=lambda p: p[0])
                best = forced = 0
                for mask in range(1 << len(pairs)):
                    seq = [p for i, p in enumerate(pairs) if mask & (1 << i)]
                    if all(a[1] < b[1] for a, b in zip(seq, seq[1:])):
                        best = max(best, len(seq))
                        if sum(p[2] for p in seq) == m - 1:
                            forced = max(forced, len(seq))
                assert marked(ends, ys, m) == (best, forced)


def dense_constant():
    # Direct enumeration up to eight points. The omitted mean is bounded by
    # E[K 1{K>8}] = P(K>=8) for K Poisson(1).
    g8 = math.exp(-1) * sum(
        sum(height(p) for p in permutations(range(k))) / math.factorial(k)**2
        for k in range(9))
    tail = 1 - math.exp(-1) * sum(1 / math.factorial(k) for k in range(8))
    assert 0.81390 < g8 < g8 + tail < 0.81393
    return g8, g8 + tail


def experiment():
    writer = csv.writer(sys.stdout, lineterminator="\n")
    writer.writerow(["n", "trials", "protocol", "m", "mean_L", "mean_augmented",
                     "mean_forced", "mean_D", "mean_Dplus", "se_Dplus", "mean_relative",
                     "se_relative", "fraction_positive", "Dplus_per_n_sixth",
                     "Dplus_per_sqrt_n", "Dplus_per_sparse_scale", "se_per_sparse_scale"])
    for n, trials in DESIGN:
        rng = np.random.default_rng([SEED, n])
        bins = math.isqrt(n)
        protocols = {"fixed": 2, "growing": 2**int(round(math.log2(n) / 4)), "dense": bins}
        records = {key: [] for key in protocols}
        for _ in range(trials):
            ends, ys = sample(rng, n, bins)
            full = height(ys)
            for key, m in protocols.items():
                augmented, forced = marked(ends, ys, m)
                d = full - (forced - m + 1)
                gap = augmented - forced
                assert max(0, d - (m - 1)) <= gap <= d
                records[key].append([full, augmented, forced, d, gap, gap / (augmented + 1)])
        for key, m in protocols.items():
            a = np.array(records[key])
            full, aug, forced, d, gap, relative = a.mean(axis=0)
            se, rse = a[:, 4:].std(axis=0, ddof=1) / math.sqrt(trials)
            scale = n**(1/6) * (m**(2/3) - 1)
            row = [full, aug, forced, d, gap, se, relative, rse, (a[:, 4] > 0).mean(),
                   gap/n**(1/6), gap/bins, gap/scale, se/scale]
            writer.writerow([n, trials, key, m] + [f"{x:.9g}" for x in row])
        sys.stdout.flush()


if __name__ == "__main__":
    check()
    dense_constant()
    experiment()
