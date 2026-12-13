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
    """Closed lists a X b and m Y n with one outer mark missing."""
    cells = [(0, 0)]
    for step in word:
        i, j = cells[-1]
        cells.append((i+(step == 0), j+(step == 1)))
    X = [x+str(z) for z in range(cells[-1][0]+1)]
    Y = [y+str(z) for z in range(cells[-1][1]+1)]
    marks.update(pair(X[i], Y[j]) for i, j in cells)
    marks.update([pair(X[-1], n),
                  pair(Y[0], a), pair(Y[-1], b)])
    base = set()
    if not word:
        base.add(pair(a, n))
    else:
        if word[0] == 1:
            base.add(pair(a, Y[1]))
        base.add(pair(n, X[-2]) if word[-1] == 0 else pair(b, Y[-2]))
        for (i, j), (k, l), (u, v) in zip(cells, cells[1:], cells[2:]):
            if u > i and v > j:
                base.add(pair(X[i+u-k], Y[j+v-l]))
    assert len(base) <= len(X)+len(Y)-1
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


def inventory(word):
    marks = {pair('P', 'Q'), pair('R', 'T'), pair('P', 'R'), pair('Q', 'T')}
    X, Y, base = grid(marks, word, 'X', 'Y', 'P', 'R', 'Q', 'T')
    assert pair('Q', X[0]) not in marks
    polygon = ['P']+X+['R', 'Q']+Y+['T']
    candidates = mutual(marks, polygon)
    slots = {pair('P', X[-1]), pair('Q', Y[-1]), pair('T', Y[0])}
    missing = pair('Q', X[0])
    assert len(slots) == 3 and slots.isdisjoint(base)
    assert candidates == base | slots | {missing}
    assert pair('R', X[0]) not in candidates and pair('R', 'Q') not in candidates
    assert len(base)+1 <= len(X)+len(Y)
    return len(candidates)


def ledgers():
    rows = 0
    for counts in product(range(9), repeat=4):
        for extra in range(2):
            x = counts[-1]  # Q singles
            if extra and not x:
                continue
            ordinary = sum(1+min(1, v) for v in counts[:3])
            q = min(2, 2*x)
            if x == extra == 1:
                q = 1
            assert q+extra <= 1+x
            assert ordinary+q+extra+1+2 <= 7+sum(counts)
            rows += 1
    return rows


if __name__ == '__main__':
    assert F(7, 2)**2 > 4*3
    tested = [inventory(w) for w in paths(13)]
    print('staircases checked:', len(tested))
    print('literal mutual candidate pairs:', sum(tested))
    print('single-contact ledgers:', ledgers())
