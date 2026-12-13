"""Literal cyclic-neighbor checks and arithmetic. Python 3 standard library."""
from itertools import product
from fractions import Fraction as F


def pair(a, b):
    assert a != b
    return tuple(sorted((a, b)))


def paths(limit):
    for size in range(limit+1):
        yield from product((0, 1), repeat=size)


def mutual(marks, polygon):
    limits = {}
    for j, pin in enumerate(polygon):
        line = polygon[j+1:]+polygon[:j]
        used = [h for h, v in enumerate(line) if pair(pin, v) in marks]
        lo, hi = min(used), max(used)
        assert used == list(range(lo, hi+1))
        limits[pin] = {line[k] for k in (lo-1, hi+1) if 0 <= k < len(line)}
    return {pair(a, b) for a in polygon for b in limits[a]
            if a in limits[b]}


def census(word):
    cells = [(0, 0)]
    for v in word:
        i, j = cells[-1]
        cells.append((i+1-v, j+v))
    X = ['X'+str(i) for i in range(cells[-1][0]+1)]
    Y = ['Y'+str(j) for j in range(cells[-1][1]+1)]
    polygon = ['P']+X+['Q', 'R']+Y
    marks = {pair('P', 'Q'), pair('P', 'R'),
             pair('R', X[0]), pair('P', X[-1]),
             pair('P', Y[0]), pair('Q', Y[-1])}
    marks.update(pair(X[i], Y[j]) for i, j in cells)
    assert len(marks) == len(polygon)+2
    tests = mutual(marks, polygon)
    base = set()
    if not word:
        base.add(pair('Q', 'R'))
    else:
        base.add(pair('R', X[1]) if word[0] == 0 else pair('P', Y[1]))
        base.add(pair('P', X[-2]) if word[-1] == 0 else pair('Q', Y[-2]))
        for (i, j), (k, l), (a, b) in zip(cells, cells[1:], cells[2:]):
            if a > i and b > j:
                base.add(pair(X[i+a-k], Y[j+b-l]))
    assert len(base) <= len(X)+len(Y)-1
    assert tests == base | {pair('Q', X[0]), pair('R', Y[-1])}
    if 1 in (len(X), len(Y)):
        assert all(a in 'PQR' or b in 'PQR' for a, b in tests)
    return len(tests)


def ledgers():
    cases = 0
    for total in range(17):
        for at_p in range(total+1):
            for jp, jx, jy in product(range(2), repeat=3):
                if jp+jx+jy == 3:
                    continue
                further = 2 + (2 if total > at_p else jx+jy)
                extra = further+jp+2*(at_p > 0)
                assert extra-1 <= 4+total
                cases += 1
    return cases


def small():
    assert F(3, 5)+F(3, 5)**2 < 1
    assert (2-F(3, 5)**2)**2 < 3
    assert F(3, 5)**2 > F(1, 3)
    for n in range(5, 101):
        assert (n*(n-1)//2-2)//(n+1) == (n-3)//2
    # Successful count constraints in the two-angle case.
    assert [60//k for k in [2, 3, 4] if 30*k < 120 < 60*k] == [20]
    a, b, c, d = F(34, 100), F(35, 100), F(2, 3), F(7, 10)
    assert 3*a-a**3 < 1 < 3*b-b**3
    assert c**2 < 4*a*a-a**4 < 4*b*b-b**4 < d**2
    assert 1+b*b+b < 2-b < 2-a < 1+2*c*c
    assert 1-b > d*d
    assert b*b < 1-d < 1-c < c*c
    print("small-order chord and counting bounds: OK")


if __name__ == '__main__':
    counts = [census(w) for w in paths(13)]
    print("polygon inventories:", len(counts))
    print("mutual flanks:", sum(counts))
    print("nonsingleton charge rows:", ledgers())
    small()
