"""Finite exact checks for heterogeneous.md, sections 1 and 3.

Run with python3 gates_check.py. Only Python's standard library is needed.
This tests an explicit octonion model of the seven-dimensional algebra.
The general theorem and the classification of sphere actions require proofs.
"""
from itertools import combinations, product


def eye(n):
    return [[int(i == j) for j in range(n)] for i in range(n)]


def combine(a, b, s=1, t=1):
    return [[s*x + t*y for x, y in zip(ra, rb)] for ra, rb in zip(a, b)]


def mul(a, b):
    cols = list(zip(*b))
    return [[sum(x*y for x, y in zip(row, col)) for col in cols] for row in a]


def tensor(a, b):
    return [[x*y for x in row for y in line] for row in a for line in b]


def skew(n, i, j):
    f = [[0]*n for _ in range(n)]
    f[i][j], f[j][i] = 1, -1
    return f


def cross_matrices(n):
    # Positive cyclic products e_i e_j = e_k, using one-based labels.
    lines = [(1, 2, 3)]
    if n == 7:
        lines += [(1, 4, 5), (1, 7, 6), (2, 4, 6),
                  (2, 5, 7), (3, 4, 7), (3, 6, 5)]
    a = [[[0]*n for _ in range(n)] for _ in range(n)]
    for p, q, r in lines:
        for i, j, k in [(p, q, r), (q, r, p), (r, p, q)]:
            a[i-1][k-1][j-1] = 1
            a[j-1][k-1][i-1] = -1
    return a


def bracket_check(n):
    a = cross_matrices(n)
    pairs = list(combinations(range(n), 2))
    for i in range(n):
        square = mul(a[i], a[i])
        assert all(square[p][q] == int(p == q == i) - int(p == q)
                   for p, q in product(range(n), repeat=2))
    independent = 0
    matrix = []
    for i, j in pairs:
        ab, ba = mul(a[i], a[j]), mul(a[j], a[i])
        # Polarization of a_v^2 = vv^T - ||v||^2 I.
        sym = combine(ab, ba)
        assert all(sym[p][q] == int((p, q) in {(i, j), (j, i)})
                   for p, q in product(range(n), repeat=2))
        bracket = combine(ab, ba, 1, -1)
        f = skew(n, i, j)
        # Find an exact 2 x 2 minor of the two spatial coefficient columns.
        # The row (i,j) of F equals 1 and all other upper entries vanish.
        determinants = [bracket[i][j]*f[p][q] - bracket[p][q]*f[i][j]
                        for p, q in pairs if (p, q) != (i, j)]
        independent += int(any(determinants))
        matrix.append([bracket[p][q] for p, q in pairs])
        if n == 7:
            assert max(map(abs, determinants)) == 2
            # Check the geometric witness z in the proof of (3).
            h = next(k for k in range(n) if k not in (i, j) and not a[j][i][k])
            assert sum(row[h]**2 for row in bracket) == 4
            assert all(row[h] == 0 for row in f)
            # Additional identity used by the independent longer proof.
            a_s = [[sum(a[i][k][j]*a[k][p][q] for k in range(n))
                    for q in range(n)] for p in range(n)]
            assert bracket == combine(a_s, f, -2, -3)
        else:
            assert bracket == combine(f, f, -1, 0)
    factor = 9 if n == 7 else 1
    assert mul(matrix, matrix) == [[factor*v for v in row] for row in eye(len(pairs))]
    assert independent == (len(pairs) if n == 7 else 0)
    print(f'd = {n}: independent spatial coefficients for {independent}/{len(pairs)} pairs')


def tangent_basis(d):
    yield eye(d+1)
    for i in range(1, d+1):
        b = skew(d+1, 0, i)
        b[i][0] = 1
        yield b
    for i, j in combinations(range(1, d+1), 2):
        yield skew(d+1, i, j)


def trace_check():
    count = 0
    for d, h in [(2, 4), (3, 6), (4, 7)]:
        for a, b in product(tangent_basis(d), tangent_basis(h)):
            m = tensor(a, b)
            assert sum(row[i] for i, row in enumerate(m)) == len(m)*m[0][0]
            count += 1
    print(f'Trace identity verified for {count} tensor basis elements')


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit('Enable Python assertions to run these checks.')
    trace_check()
    bracket_check(3)
    bracket_check(7)
