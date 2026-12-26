"""Test both degree laws against prefix inequalities and the quantitative gap.

Run next to audit_ties.py and set PYTHONPATH as for that program.
"""
from functools import cache
from heapq import heappop, heappush

from audit_ties import trees, degrees_and_pairs


@cache
def huffman(ds, terminal):
    t = ds.count(1)
    q = [1 if terminal else 7]*t
    out = []
    for d in ds[t:-1]:
        a = 0 if terminal else d
        for _ in range(d-1):
            a += heappop(q)
        out.append(a)
        heappush(q, a)
    assert len(q) == ds[-1]
    assert sorted(out) == out
    return tuple(out)


@cache
def subtree(T):
    """List both raw masses below every internal edge with the given root."""
    if not T:
        return 7, 1, ()
    a = len(T)+1
    b = 0
    cuts = []
    for child in T:
        x, y, c = subtree(child)
        a += x
        b += y
        if child:
            cuts.append((x, y))
            cuts.extend(c)
    return a, b, tuple(cuts)


def main():
    for terminal in [False, True]:
        total = 0
        classes = set()
        winners = set()
        for n in range(3, 19):
            for T in trees(n):
                N, _, pairs, ds = degrees_and_pairs(T, 0)
                if terminal and 2 in ds:
                    continue
                total += 1
                classes.add(ds)
                if terminal:
                    N = ds.count(1)
                cuts = []
                for child in T:
                    if child:
                        a, b, c = subtree(child)
                        cuts.append((a, b))
                        cuts.extend(c)
                # Choosing a centroid orients each edge toward its smaller side
                # when recording a descendant subtree, even if there are ties.
                s = sorted(min(pair[terminal], N-pair[terminal]) for pair in cuts)
                h = huffman(ds, terminal)
                assert len(s) == len(h)
                partial = gap = square = 0
                for a, b in zip(s, h):
                    partial += a-b
                    assert partial >= 0
                    gap += a*(N-a)-b*(N-b)
                    square += (a-b)**2
                assert gap >= square
                if not terminal:
                    assert sum(a*(N-a) for a in s)+7*(N-7)*ds.count(1) == pairs
                if not gap:
                    assert ds not in winners
                    winners.add(ds)
        assert winners == classes
        print("terminal" if terminal else "walk", "trees", total,
              "unique minimizing degree classes", len(winners))


if __name__ == "__main__":
    assert __debug__
    main()
