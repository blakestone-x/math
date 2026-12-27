"""Reproduce finite checks for sensor-proof.md with standard-library Python.

python sensors.py                 # small witness, trees through 11, blocks to h=3
python sensors.py --trees 15      # extend the subcubic census (slower)
python sensors.py --height 4      # larger block construction (slower)
"""
from argparse import ArgumentParser
from fractions import Fraction
from itertools import combinations
from math import gcd


def add_vertex(g):
    g.append([])
    return len(g) - 1


def connect(g, a, b):
    g[a].append(b)
    g[b].append(a)


def extend(g, a, length):
    for _ in range(length):
        b = add_vertex(g)
        connect(g, a, b)
        a = b
    return a


def observed(g, sites):
    """Start with closed neighborhoods. Process one legal force at a time."""
    n = len(g)
    marked = bytearray(n)
    queue = []
    for v in sites:
        for u in [v, *g[v]]:
            if not marked[u]:
                marked[u] = 1
                queue.append(u)
    while queue:
        v = queue.pop()
        only = None
        for u in g[v]:
            if not marked[u]:
                if only is not None:
                    break
                only = u
        else:
            if only is not None:
                marked[only] = 1
                queue.append(only)
                for w in g[only]:
                    if marked[w]:
                        queue.append(w)
    return sum(marked)


def all_scores(g):
    """Enumerate every unordered pair directly, with no tree reductions."""
    singleton = [observed(g, [i]) for i in range(len(g))]
    scores = {}
    for a, b in combinations(range(len(g)), 2):
        key = observed(g, [a, b]), singleton[a] + singleton[b]
        scores.setdefault(key, []).append((a, b))
    return scores


def envelope(scores):
    """Return all positive-width winners, with exact left endpoints.

    Intersect the winning inequalities for each candidate with [0,1].
    Equal slopes can only contribute their largest intercept.
    """
    lines = {}
    for c, s in scores:
        d = s - c
        lines[d] = max(lines.get(d, -1), c)
    winners = []
    for d, c in lines.items():
        left, right = Fraction(0), Fraction(1)
        for e, k in lines.items():
            if d > e:
                left = max(left, Fraction(k - c, d - e))
            if d < e:
                right = min(right, Fraction(c - k, e - d))
            if left >= right:
                break
        if left < right:
            winners.append((left, c, c + d))
    return sorted(winners)


def example():
    g = [[]]
    for _ in range(2):
        v = extend(g, 0, 1)
        extend(g, v, 1)
        extend(g, v, 1)
    extend(g, 0, 4)
    scores = all_scores(g)
    winners = envelope(scores)
    assert sum(map(len, scores.values())) == 55
    assert winners == [(0, 11, 8), (Fraction(2, 5), 9, 11), (Fraction(2, 3), 7, 12)]
    assert scores[11, 8] == [(1, 4)]
    assert scores[9, 11] == [(0, 1), (0, 4)]
    assert scores[7, 12] == [(0, i) for i in range(7, 11)]
    print("11 vertices, all 55 pairs. Each row gives left endpoint, c, s, pairs.")
    for q, c, s in winners:
        print(f"  {q!s:>3}  {c:2}  {s:2}  {scores[c, s]}")


def tree_code(g):
    """Canonical unrooted tree code via the minimum of all rooted encodings."""
    def rooted(v, parent):
        return "(" + "".join(sorted(rooted(u, v) for u in g[v] if u != parent)) + ")"
    return min(rooted(v, None) for v in range(len(g)))


def census(limit):
    trees = [[[1], [0]]]
    print("Subcubic trees. Columns give size, unlabeled count, maximum regimes.")
    expected = [None, None, 1, 1, 1, 1, 1, 1, 1, 2, 2, 3, 3, 3, 3, 4]
    for n in range(2, limit + 1):
        largest = max(len(envelope(all_scores(g))) for g in trees)
        if n < len(expected):
            assert largest == expected[n], (n, largest)
        print(f"  {n:2}  {len(trees):5}  {largest:2}")
        if n == limit:
            return
        # Deleting any leaf preserves the degree bound, so growth is exhaustive.
        next_level = {}
        for g in trees:
            for v, neighbors in enumerate(g):
                if len(neighbors) < 3:
                    h = [a.copy() for a in g]
                    extend(h, v, 1)
                    next_level[tree_code(h)] = h
        trees = list(next_level.values())


def blocks(h):
    ratios = sorted((Fraction(a, b) for b in range(2, h + 1)
                     for a in range(1, b) if gcd(a, b) == 1), reverse=True)
    g = [[]]
    d = extend(g, 0, 2)
    length = 4 + 2 * sum(r.denominator for r in ratios)
    size = length + 8
    candidates = []
    for i in range(len(ratios) + 1):
        q = Fraction(0)
        if i:
            r = ratios[i - 1]
            q = 1 - r
            length -= 2 * r.denominator
            size += r.numerator
            d = extend(g, d, 2)
        x = extend(g, d, 2)
        center = extend(g, x, 2)
        y = extend(g, center, 2)
        extend(g, x, size - 5)
        extend(g, center, length)
        extend(g, y, 2)
        extend(g, y, size - 5)
        candidates.append(((q, 2 * size - 1 + length, 2 * size), (x, y)))
    extend(g, d, 2)
    assert sum(map(len, g)) == 2 * (len(g) - 1) and max(map(len, g)) == 3
    scores = all_scores(g)
    winners = envelope(scores)
    assert winners == [item for item, pair in candidates]
    for (_, c, s), pair in candidates:
        assert scores[c, s] == [pair]
    print(f"Blocks h={h}, n={len(g)}, pairs={len(g)*(len(g)-1)//2}, "
          f"left endpoints={[str(row[0]) for row in winners]}")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run without -O so that verification assertions are enabled.")
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("--trees", type=int, default=11)
    parser.add_argument("--height", type=int, default=3)
    options = parser.parse_args()
    example()
    census(options.trees)
    for height in range(2, options.height + 1):
        blocks(height)
    print("All finite checks passed.")
