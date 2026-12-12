"""Exact checks for Shankar 9.1 and 9.4. Run with Python 3.10+."""
from collections import Counter
from functools import lru_cache
from itertools import product
from math import comb


def C(n, j):
    return comb(n, j) if 0 <= j <= n else 0


def coefficients(k):
    return [C(2*k, j)*C(k, j) - 2*C(2*k-1, j-1)*C(k+1, j+1)
            + C(2*k-2, j-2)*C(k+2, j+2) for j in range(k+1)]


def direct_polynomial(k):
    # Prefix counts and the last symbol. A 1 after a 3 would complete a 231.
    @lru_cache(None)
    def dp(a, b, c, last):
        if a == b == c == k:
            return (1,)
        out = [0]
        for i, ok in enumerate((a < k and c == 0, b < a, c < b), 1):
            if not ok:
                continue
            shift = int(last > i)
            v = dp(a+(i == 1), b+(i == 2), c+(i == 3), i)
            out.extend([0]*max(0, len(v)+shift-len(out)))
            for j, x in enumerate(v):
                out[j+shift] += x
        return tuple(out)

    p = list(dp(0, 0, 0, 0))
    return p+[0]*(k+1-len(p))


points = {
    3: [40, 100, 400],
    4: [20, 50, 100, 400],
    5: [12, 25, 60, 150, 400],
    6: [9, 20, 40, 90, 170, 400],
    7: [7, 15, 30, 55, 110, 200, 400],
    8: [5, 10, 20, 40, 75, 120, 230, 400],
    9: [4, 8, 16, 32, 50, 90, 140, 240, 400],
    10: [3, 7, 14, 25, 40, 65, 100, 160, 250, 400],
    11: [3, 5, 10, 20, 30, 50, 75, 110, 170, 270, 400],
}


def check_roots():
    assert coefficients(1) == [1, 0]
    assert coefficients(2) == [1, 2, 1]
    for k, row in points.items():
        assert len(row) == k and [0]+row == sorted(set([0]+row))
        p = coefficients(k)
        values = [sum(a*(-s)**j*100**(k-j) for j, a in enumerate(p))
                  for s in [0]+row]
        assert all((-1)**i*x > 0 for i, x in enumerate(values))
        print(k, ''.join('+' if x > 0 else '-' for x in values))
    for k in range(1, 51):
        p = coefficients(k)
        assert direct_polynomial(k) == p
        assert 2*(k+1)*(2*k+1)*sum(p) == (k*k+k+2)*comb(3*k, k)
        for j, t in enumerate(p):
            A, B, D = k*k-k+4, 3*k*k-13*k+2, 4*k*(2*k-1)
            assert D*t*C(j+2, 2) == (A*j*j+B*j+D)*C(k, j)*C(2*k, j)
    print('Prefix recursion, specialization and operator identity agree for 1 <= k <= 50.')


def ballot(k, alphabet):
    def walk(w, counts):
        if len(w) == k*len(alphabet):
            yield w
        for i, a in enumerate(alphabet):
            if counts[i] < (counts[i-1] if i else k):
                counts[i] += 1
                yield from walk(w+a, counts)
                counts[i] -= 1
    yield from walk('', [0]*len(alphabet))


def paths_to_word(p, q, r):
    xs = [p[:i].count('E') for i, a in enumerate(p) if a == 'N']
    ys = [q[:i].count('N') for i, a in enumerate(q) if a == 'E']
    k = len(xs)
    insertions = Counter()
    for x, y in zip(xs, ys):
        if x != k and y != 0:
            return
        if r[:x+y].count('E') != x:
            return
        insertions[x+y] += 1
    w = ''.join('2'*insertions[i]+a for i, a in enumerate(
        list(r.replace('E', '1').replace('N', '3'))+['']))
    b = sum(x < k for x in xs)
    return w, (b, r[:r.rindex('E')].count('N'), xs[b-1] if b else 0)


def check_paths(k):
    expected = set()
    for w in ballot(k, '123'):
        prefix = w[:w.rindex('1')]
        if '2' in prefix and '3' in prefix[:prefix.rindex('2')]:
            continue
        expected.add(w)
    seen = set()
    for paths in product(list(ballot(k, 'EN')), repeat=3):
        result = paths_to_word(*paths)
        if result is None:
            continue
        w, params = result
        assert w not in seen
        seen.add(w)
        prefix = w[:w.rindex('1')]
        assert params == (prefix.count('2'), prefix.count('3'),
                          prefix[:prefix.rindex('2')].count('1') if '2' in prefix else 0)
        assert tuple(''.join('E' if a == i else 'N' for a in w if a in (i, j))
                     for i, j in ('12', '23', '13')) == paths
    assert seen == expected
    print('k =', k, 'triples and words agree including b,c,r:', len(seen))


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Run with assertions enabled')
    check_roots()
    for k in range(1, 6):
        check_paths(k)
