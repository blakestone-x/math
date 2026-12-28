"""Exact tests for similar-squares.md, Python 3.10+, no packages."""

from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import product
from pathlib import Path
from runpy import run_path

if not __debug__:
    raise RuntimeError("Use assertions")

ops = run_path(str(Path(__file__).with_name("check_rotated_squares.py")))
# Coordinates in Q(i,sqrt(3)) are pairs of Gaussian rationals, constant first.
(O, I, add, sub, mul, div, height, embed, plus, minus, times, adj, quotient,
 squared) = (ops[k] for k in ("O I add sub mul div height embed plus minus times "
                              "adj quotient squared").split())
one = embed(I)
r_irr = ((F(1, 2), 1), (0, 1))
r_big = embed((F(1, 2), F(10**50, 10**50+3)))


def two_pins():
    grid = list(product(range(8), repeat=2))
    c = Counter()
    for r in (r_irr, r_big):
        weight = quotient(one, squared(r))
        assert (weight[1] != O) == (r == r_irr)
        if r == r_big:
            assert height(weight[0]) > 10**50
        for a in (embed((4, 0)), plus(embed((2, 3)), r)):
            offsets = {s: minus(a, times(r, embed(s))) for s in grid}
            for s, t in zip(grid, grid[1:]):
                recovered = quotient(minus(offsets[t], offsets[s]), embed(sub(s, t)))
                assert recovered == r
                assert quotient(one, squared(recovered)) == weight
                c["recoveries"] += 1
            if r == r_big:
                continue
            assert sum(f[1] == O for f in offsets.values()) <= 1
            for f in offsets.values():
                exceptional = 0
                for v in grid:
                    q = times(weight, squared(plus(f, embed(v))))
                    assert q[0][1] == q[1][1] == 0
                    # The two real embeddings agree iff the length is rational.
                    exceptional += q[1] == O
                    c["primitive lengths"] += q[1] != O
                assert exceptional <= 2*8
                c["embedding ties"] += exceptional
    assert c["embedding ties"] > 0
    print("Two pins and the length field", dict(c))


def repeated():
    # Re(r)=1/2. Repeated multipliers exist in both the irrational-scale
    # and the large rational scale cases. They fix a single physical image.
    M = 6
    grid = list(product(range(M), repeat=2))
    for r in (r_irr, r_big):
        by_arm = defaultdict(set)
        counts = []
        for j in (1, 2, 3, 4):
            u = embed((-j, 0))
            t = times(embed((j, 0)), adj(r))
            tr = minus(t, times(u, r))
            c = quotient(minus(embed(O), u), tr)
            assert tr == embed((j, 0)) and c == one
            physical = quotient(times(u, r), t)
            assert squared(physical) == one and physical != one
            pins = set()
            for s, v in product(grid, repeat=2):
                w = mul((j, 0), sub(s, v))
                if w not in grid:
                    continue
                d = minus(embed(v), times(r, embed(s)))
                e = minus(embed(w), times(t, embed(s)))
                if d == embed(O):
                    continue
                assert e == times(u, d)
                site = quotient(embed(w), t)
                assert minus(site, embed(s)) == times(physical, quotient(d, r))
                by_arm[s, v].add(site)
                pins.add(s)
            assert len(pins) > 1
            counts.append(len(pins))
        assert all(len(sites) == 1 for sites in by_arm.values())
        print("Repeated", "irrational" if r == r_irr else "large rational",
              "pins per multiplier", counts, "distinct arms", len(by_arm))


def coefficients():
    # Recover r from two distinct c's, independently of N(r).
    coeff = {(F(a, d), F(b, d)) for a, b in product(range(-4, 5), repeat=2)
             for d in range(1, 6)}
    for r in (r_irr, r_big):
        good = {c for c in coeff if tuple(z[0] for z in times(embed(c), r))
                == (F(1, 2), 0)}
        assert good == {I}
    count = 0
    for (a, b), (c, d) in product(coeff, repeat=2):
        det = b*c-a*d
        if not det:
            continue
        r = ((b-d)/(2*det), (a-c)/(2*det))
        assert mul((a, b), r)[0] == mul((c, d), r)[0] == F(1, 2)
        assert height(r) < 10000
        count += 1
    print("Independent small coefficients", count)


def positive_records():
    # Two pairs of conjugate prime ideals. The two scale valuations may differ.
    groups = defaultdict(list)
    counts = Counter()
    for scales in product(range(-1, 2), repeat=2):
        for vals in product(range(-2, 3), repeat=4):
            neg = tuple(min(0, v) for v in vals)
            pos = tuple(max(0, v) for v in vals)
            marked = any(scales) or any(neg)
            if marked and any(pos):
                counts["removed"] += 1
                continue
            length = tuple(scales[i]+vals[2*i]+vals[2*i+1] for i in range(2))
            assert all(v <= length[j//2] for j, v in enumerate(pos) if v)
            groups[length, pos].append(((scales, neg), vals))
    seen = {}
    for pairs in groups.values():
        for (a, v), (b, w) in product(pairs, repeat=2):
            orders = tuple(t-s for s, t in zip(v, w))
            assert orders == seen.setdefault((a, b), orders)
            counts["kept comparisons"] += 1
            counts["unequal scale orders"] += int(a[0] != b[0])
    assert counts["unequal scale orders"]
    print("Positive records", dict(counts))


if __name__ == "__main__":
    two_pins()
    repeated()
    coefficients()
    positive_records()
