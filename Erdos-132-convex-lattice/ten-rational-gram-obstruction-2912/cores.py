"""Rational ranks and parallel-line widths of the Amit--Claude ten-site records."""
from collections import Counter
from fractions import Fraction as F
from hashlib import sha256
from itertools import combinations
import json
from pathlib import Path
import sys


def rank(rows):
    a = [list(row) for row in rows]
    assert a and all(len(row) == len(a[0]) for row in a)
    r = 0
    for col in range(len(a[0])):
        s = next((i for i in range(r, len(a)) if a[i][col]), None)
        if s is None:
            continue
        a[r], a[s] = a[s], a[r]
        for i in range(r + 1, len(a)):
            if a[i][col]:
                c = a[i][col] / a[r][col]
                a[i] = [x - c*y for x, y in zip(a[i], a[r])]
        r += 1
    return r


def width(g):
    # Gram entries are twice inner products, in coordinates based at site 0.
    i, j = next((i, j) for i, j in combinations(range(1, 10), 2)
                if g(i, i)[0] * g(j, j)[0] != g(i, j)[0] ** 2)
    points = [(g(a, i)[0], g(a, j)[0]) for a in range(10)]
    assert len(set(points)) == 10
    ans = 10
    for (x, y), (z, t) in combinations(points, 2):
        n = len({(z - x)*b - (t - y)*a for a, b in points})
        ans = min(ans, n)
    return ans


def main(pfile, sfile):
    assert sha256(pfile).hexdigest() == '39a9595682162a7e9e5ec48d65c6a1f42210856668349bd4ced5fadf8cd6cc3f'
    assert sha256(sfile).hexdigest() == '0009b7ebf3dce76c4d57d6e4f11688f239736307eed1a6a7b57964b41139b3b6'
    data, solutions = json.loads(pfile), json.loads(sfile)
    patterns = data['patterns']
    assert data['n'] == 10 and len(patterns) == len(solutions) == 228
    assert len(set(map(tuple, patterns))) == 228
    assert Counter(map(len, solutions)) == {1: 227, 2: 1}
    assert all(len({json.dumps(row, sort_keys=True) for row in cell}) == len(cell)
               for cell in solutions)
    sizes = Counter()
    widths = Counter()
    for pairs, cell in zip(patterns, solutions):
        assert len(pairs) == 45
        D = dict(zip(combinations(range(10), 2), pairs))
        for sol in cell:
            poly, raw = sol['f'], sol['lengths']
            if poly is None:
                deg = 1
                val = [[F(x)] for x in raw]
            else:
                deg = len(poly) - 1
                assert deg >= 2 and F(poly[-1]) == 1
                val = [list(map(F, a)) for a in raw]
            k = len(val)
            assert set(pairs) == set(range(k)) and k in (5, 6)
            assert all(len(a) == deg and any(a) for a in val)
            assert len(set(map(tuple, val))) == k
            assert val[D[0, 1]] == [1] + [0]*(deg - 1)
            assert rank(val) == deg

            def length(i, j):
                if i == j:
                    return [F(0)] * deg
                return val[D[min(i, j), max(i, j)]]

            def gram(i, j):
                return [x + y - z for x, y, z in
                        zip(length(0, i), length(0, j), length(i, j))]

            v = rank([[x for i in range(1, 10) for x in gram(i, j)]
                      for j in range(1, 10)])
            sizes[k, deg, v] += 1
            if deg == 1:
                h = width(gram)
                assert h >= 3
                widths[k, h] += 1
    assert sum(sizes.values()) == 229
    assert sum(deg*c for (k, deg, v), c in sizes.items()) == 282
    print('length count, field degree, rational affine dimension, records')
    for key in sorted(sizes):
        print(*key, sizes[key])
    print('rational: length count, parallel-line width, records')
    for key in sorted(widths):
        print(*key, widths[key])


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('enable assertions')
    if len(sys.argv) == 3:
        main(*(Path(name).read_bytes() for name in sys.argv[1:]))
    else:
        assert len(sys.argv) == 1
        main(*(s.encode('utf-8') for s in json.load(sys.stdin)))
