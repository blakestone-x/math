"""Literal cyclic-neighbor checks and arithmetic. Python 3 standard library."""
from itertools import product
from fractions import Fraction as F


def pair(a, b):
    assert a != b
    return tuple(sorted((a, b)))


def paths(limit):
    for size in range(limit+1):
        yield from product((0, 1), repeat=size)


def grid(marks, word, x, y, a, b, m, n):
    """Closed lists a X b and m Y n with all four outer marks."""
    cells = [(0, 0)]
    for step in word:
        i, j = cells[-1]
        cells.append((i+(step == 0), j+(step == 1)))
    X = [x+str(z) for z in range(cells[-1][0]+1)]
    Y = [y+str(z) for z in range(cells[-1][1]+1)]
    marks.update(pair(X[i], Y[j]) for i, j in cells)
    marks.update([pair(X[0], m), pair(X[-1], n),
                  pair(Y[0], a), pair(Y[-1], b)])
    base = set()
    if not word:
        base.update([pair(a, n), pair(b, m)])
    else:
        base.add(pair(m, X[1]) if word[0] == 0 else pair(a, Y[1]))
        base.add(pair(n, X[-2]) if word[-1] == 0 else pair(b, Y[-2]))
        for (i, j), (k, l), (u, v) in zip(cells, cells[1:], cells[2:]):
            if u > i and v > j:
                base.add(pair(X[i+u-k], Y[j+v-l]))
    assert len(base) <= max(2, len(X)+len(Y)-1)
    runs = bool(word)+sum(t != s for t, s in zip(word, word[1:]))
    if runs <= 3:
        assert len(base) <= 4
    return X, Y, base


def mutual(marks, polygon):
    limits = {}
    for j, pin in enumerate(polygon):
        line = polygon[j+1:]+polygon[:j]
        used = [h for h, v in enumerate(line) if pair(pin, v) in marks]
        lo, hi = min(used), max(used)
        assert used == list(range(lo, hi+1))
        assert 0 < lo and hi < len(line)-1
        limits[pin] = {line[lo-1], line[hi+1]}
    return {pair(a, b) for a in polygon for b in limits[a]
            if a in limits[b]}


def inventory(first, second):
    marks = {pair('P', 'Q'), pair('R', 'T')}
    X, Y, base = grid(marks, first, 'X', 'Y', 'P', 'R', 'Q', 'T')
    if second is None:
        Z = W = []
        marks.update([pair('P', 'R'), pair('Q', 'T')])
        slots = {pair('P', X[-1]), pair('R', X[0]),
                 pair('Q', Y[-1]), pair('T', Y[0])}
        jcharges = {'J'+X[0]: 'QR', 'J'+Y[-1]: 'RQ',
                    'K'+X[-1]: 'TP', 'K'+Y[0]: 'PT'}
        assert len(jcharges) == len(set(jcharges.values())) == 4
    else:
        Z, W, more = grid(marks, second, 'Z', 'W', 'R', 'Q', 'T', 'P')
        assert base.isdisjoint(more)
        base |= more
        slots = {pair(X[0], Z[-1]), pair(W[-1], Y[0]),
                 pair(X[-1], W[0]), pair(Z[0], Y[-1])}
    polygon = ['P']+X+['R']+Z+['Q']+Y+['T']+W
    candidates = mutual(marks, polygon)
    assert len(slots) == 4 and slots.isdisjoint(base)
    assert candidates == base | slots, (first, second, candidates ^ (base | slots))
    return len(candidates)


def arithmetic():
    assert F(7, 2)**2 > 4*3  # sqrt(3)-1 > 1/sqrt(2)
    assert F(1, 4)+F(1, 12) < 1
    rows = 0
    for q, i, j in product((1, 2), (1, 2), range(3)):
        if j > 4-2*q or j+q-i <= 0:
            continue
        for c1 in range(2, 35):
            for c2 in ([0] if q == 1 else range(2, 35)):
                for singles in range(32):
                    n = 4+c1+c2+singles+i+j
                    if n < 19:
                        continue
                    charges = max(2, c1-1)+(max(2, c2-1) if q == 2 else 0)
                    upper = charges+min(8, 4+singles)+(j == 2)+2*i
                    assert upper <= n
                    if q == i == j == 1:
                        assert min(4, charges)+min(8, 4+singles)+7 <= n
                    rows += 1
    return rows


if __name__ == "__main__":
    one = [inventory(u, None) for u in paths(11)]
    two = [inventory(u, v) for u in paths(6) for v in paths(6)]
    print("one staircase: polygons, mutual flanks:", len(one), sum(one))
    print("two staircases: polygons, mutual flanks:", len(two), sum(two))
    print("admissible n>=19 ledgers checked:", arithmetic())
