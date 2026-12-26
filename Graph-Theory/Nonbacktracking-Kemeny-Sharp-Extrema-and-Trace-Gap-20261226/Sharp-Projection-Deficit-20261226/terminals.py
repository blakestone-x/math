"""Exhaustive terminal comparison using only the Python standard library.

Fix the root at 0. Order the nonroot degrees. Generate support subsets and
extra link multisets without a graph database. Use the inverse on the
suppressed network and restore the minimum number of subdivision vertices.
"""
from collections import Counter
from fractions import Fraction as F
from itertools import combinations, combinations_with_replacement
from math import factorial, prod


def kernels(h, limit):
    pairs = tuple(combinations(range(h), 2))
    sides = tuple(range(2, 1 << h, 2))
    for size in range(h-1, len(pairs)+1):
        start = max(0, (3*h)//2-size)
        if start > limit:
            continue
        for edges in combinations(pairs, size):
            d = [1] + [0]*(h-1)  # external stub
            for i, j in edges:
                d[i] += 1
                d[j] += 1
            if min(d) == 0 or sum(max(0, 3-u) for u in d) > 2*limit:
                continue
            for extra in range(start, limit+1):
                for more in combinations_with_replacement(range(size), extra):
                    deg = d.copy()
                    for k in more:
                        i, j = edges[k]
                        deg[i] += 1
                        deg[j] += 1
                    if min(deg) < 3 or sorted(deg[1:]) != deg[1:]:
                        continue
                    mult = [1]*size
                    for k in more:
                        mult[k] += 1
                    links = list(zip(edges, mult))
                    # Test all nonempty cut sides excluding the root.
                    if any(sum(m for (i, j), m in links
                               if ((mask >> i) ^ (mask >> j)) & 1) < 2
                           for mask in sides):
                        continue
                    # All orders within ties were enumerated.
                    weight = factorial(h)//prod(factorial(k) for k in Counter(deg[1:]).values())
                    yield deg, links, weight


def inverse(a):
    n = len(a)
    b = [row[:] + [F(i == j) for j in range(n)] for i, row in enumerate(a)]
    for i in range(n):
        assert b[i][i] > 0
        b[i] = [v/b[i][i] for v in b[i]]
        for j in range(n):
            if i != j and b[j][i]:
                b[j] = [x-b[j][i]*y for x, y in zip(b[j], b[i])]
    return [row[n:] for row in b]


def score(deg, links):
    h = len(deg)
    w = [F(d-2, 2*d) for d in deg]
    lap = [[F(0)]*h for _ in range(h)]
    for (i, j), m in links:
        c = m/(w[i]+w[j])
        lap[i][i] += c
        lap[j][j] += c
        lap[i][j] -= c
        lap[j][i] -= c
    G = [[F(0)]*h] + [[F(0)]+r for r in inverse([r[1:] for r in lap[1:]])]
    sums = [F(0)]*h
    val = h-1-sum(w)
    for (i, j), m in links:
        r = w[i]+w[j]
        a = (G[i][i]-G[i][j])/r
        b = (G[j][j]-G[i][j])/r
        q = 1-a-b
        assert min(a, b, q) >= 0
        sums[i] += m*a
        sums[j] += m*b
        val -= m*(a*a+b*b)
        # New vertex takes its parent on the i side if e points to j, or if
        # the link is absent and its j-side segment is lost.
        t = b+q*w[j]/r
        val += 2*(m-1)*t*(1-t)
    assert sums == [0]+[1]*(h-1)
    return val


if __name__ == "__main__":
    grand = 0
    for h in range(2, 8):
        limit = int(16*(F(7, 12)-F(3*h, 40)))
        count = labelled = 0
        low = F(100)
        for deg, links, weight in kernels(h, limit):
            result = score(deg, links)
            assert result >= F(28, 25), (deg, links, result)
            low = min(low, result)
            count += 1
            labelled += weight
        grand += labelled
        print(h, "limit", limit, "checked", count, "labelled", labelled, "min", low, flush=True)
    assert grand == 3771684
    print("labelled total", grand)
