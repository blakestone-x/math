"""Exact checks of the ingredients in the diagonal non-star-shaped examples."""
from itertools import combinations
from fractions import Fraction as F

X = [(-3, 3, 4), (-4, -1, -2), (2, -3, 3), (-1, -2, 4),
     (1, -2, 1), (0, 4, 3), (1, -4, 3)]
V = [(0, 1, 1), (-5, 5, -3), (0, -1, 0), (2, -3, -2)]
L = [(-35, -10, 38, -74), (38, 25, -23, 131),
     (-8, -1, -14, 46), (-13, -11, 1, -10)]
H = [(-2, -1, -1, 1), (18, -1, 12, -32),
     (32, 31, -26, 107), (-40, -5, 37, -91)]
cases = [
    ((1, 5), (1, 3), (2, 3, 6), (1, 2, 1)),
    ((4, 5), (96, 49), (1, 2, 7), (38, 8, 99)),
    ((1, 3), (9, 11), (4, 6, 7), (9, 7, 4)),
    ((6, 7), (8, 17), (1, 3, 5), (6, 16, 3)),
]


def dot(x, y):
    assert len(x) == len(y)
    return sum(a*b for a, b in zip(x, y))


def combine(points, weights):
    return tuple(dot(row, weights) for row in zip(*points))


def average(indices, weights):
    assert min(weights) > 0
    return combine([X[j-1] for j in indices], [F(w, sum(weights)) for w in weights])


def det(rows):
    if not rows:
        return 1
    return sum((-1)**i * a * det([r[:i]+r[i+1:] for r in rows[1:]])
               for i, a in enumerate(rows[0]))


def full_affine_rank(points):
    rows = [x+(1,) for x in points]
    return any(det([[row[i] for i in cols] for row in rows])
               for cols in combinations(range(4), len(points)))


assert combine(V, (16, 2, 11, 5)) == (0, 0, 0)
assert full_affine_rank(V)
assert combine(H, (1047, 99, 41, 25)) == (0, 0, 0, -9)
s = 1000
T = [tuple(s*t for t in v)+(1,) for v in V]
for x in X:
    assert all(det(T[:j]+[x+(1,)]+T[j+1:]) * det(T) > 0 for j in range(4))

for i, (P, w, Q, b) in enumerate(cases):
    assert not set(P) & set(Q)
    p = average(P, w)
    assert p == average(Q, b)
    a = [dot(L[i], x+(1,)) for x in X]
    h = [dot(H[i], x+(1,)) for x in X]
    assert {j for j in range(1, 8) if not a[j-1]} == set(Q)
    assert a[P[0]-1] * a[P[1]-1] < 0 and sum(t < 0 for t in a) == 1
    assert all(h[j-1] == 0 for j in P)
    assert all(h[j-1] >= 0 for j in range(1, 8) if j not in Q)
    for vals in (a, h):
        zeros = [x for x, z in zip(X, vals) if z == 0]
        assert len(zeros) == 3 and full_affine_rank(zeros)
    for row in (H[i], L[i]):
        rays = [dot(row[:3], v) for v in V]
        assert sum(t < 0 for t in rays) == 1 and 0 not in rays
        assert all(t*dot(row, v) > 0 for t, v in zip(rays, T))
    print(i+1, 'reading', p, 'L', a, 'H', h)
print('All checks passed, with explicit dilation s =', s)
