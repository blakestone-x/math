"""Exact arithmetic for the three diagonal tests in dimension 8(d-1).

The finite checks concern coordinates, affine ranks, signs, barycentric
weights, and the open-tetrahedron approximation. The dimension-independent
code and perturbation arguments are in the proof.
"""
from fractions import Fraction as F


def point(row, denominator=1):
    return tuple(F(t, denominator) for t in row)


def orbit(a):
    return tuple(a[-i:]+a[:-i] for i in range(4))


def dot(x, y):
    assert len(x) == len(y)
    return sum(a*b for a, b in zip(x, y))


def combination(w, rows):
    return tuple(dot(w, col) for col in zip(*rows))


def det(rows):
    if not rows:
        return 1
    return sum((-1)**i * a * det([r[:i]+r[i+1:] for r in rows[1:]])
               for i, a in enumerate(rows[0]))


def barycentric(p, rows):
    d = det(rows)
    assert d
    ans = tuple(det(rows[:i]+[p]+rows[i+1:])/d for i in range(4))
    assert sum(ans) == 1 and combination(ans, rows) == p
    return ans


A = orbit(point((8, -7, 0, 0)))
B = orbit(point((6, -1, -3, -1)))
C = orbit(point((170, -33, -66, -38), 33))
p = point((0, 216, -53, -119), 44)
L = (56, 64, 61, 89)
H = (-1, 0, 0, 0)
assert all(sum(x) == 1 for x in A+B+C+(p,))
assert dot(L, p) == dot(H, p) == 0
assert tuple(dot(L, x) for x in A) == (0, 85, -135, 320)
assert tuple(dot(L, x) for x in B) == (0, 0, 45, 225)
assert tuple(dot(L, x) for x in C) == (0, F(865,33), F(435,11), F(6740,33))

P = [A[1], A[2]]
Q = [A[0], C[0], B[0], B[1]]
R = [A[3], B[2], B[3], C[1], C[2], C[3]]
assert set(P+Q+R) == set(A+B+C)
assert all(dot(H, x) == 0 for x in P)
assert all(dot(L, x) == 0 for x in Q)
assert min(dot(H, x) for x in R) > 0 and min(dot(L, x) for x in R) > 0
assert p == combination(point((27, 17), 44), P)
p1 = combination((F(999,1000), F(1,1000)), [p, A[1]])
assert dot(L, p1) > 0
for vertex, weights, determinant in [
    (A[0], point((1,5,38),44), 85),
    (C[0], point((33,15,260),308), F(595,33)),
]:
    triangle = [vertex, B[0], B[1]]
    assert combination(weights, triangle) == p and min(weights) > 0
    assert det(triangle+[A[1]]) == determinant
    w = barycentric(p1, triangle+[B[2]])
    assert min(w) > 0
    print('determinant', determinant, 'nearby weights', *(str(a) for a in w))
assert tuple(sum(t) for t in zip(*orbit(H))) == (-1, -1, -1, -1)
print('All exact geometric checks passed.')
