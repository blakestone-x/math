#!/usr/bin/env python3
"""Rank-64 lower witness, certified by exact rational congruence."""
from fractions import Fraction
from hashlib import sha256


def ring(first, length):
    return [(first + i, first + (i + 1) % length) for i in range(length)]


def build_witness(module_count):
    edges = ring(0, 5)
    entrance = 0
    for module in range(module_count):
        square = 5 + 9 * module
        pentagon = square + 4
        edges += [(entrance, square)] + ring(square, 4)
        edges += [(square + 1, pentagon)] + ring(pentagon, 5)
        entrance = pentagon + 1
    return edges, entrance


def inertia(matrix):
    """Return (positive, zero, negative) using nonsingular Schur pivots."""
    work = [list(map(Fraction, row)) for row in matrix]
    p = n = 0
    while work:
        size = len(work)
        i = next((i for i in range(size) if work[i][i]), None)
        if i is not None:
            pivot = work[i][i]
            rest = [j for j in range(size) if j != i]
            p += pivot > 0
            n += pivot < 0
            work = [[work[a][b] - work[a][i] * work[i][b] / pivot
                     for b in rest] for a in rest]
            continue
        pair = next(((i, j) for i in range(size) for j in range(i + 1, size)
                     if work[i][j]), None)
        if pair is None:
            return p, size, n
        i, j = pair
        pivot = work[i][j]
        rest = [a for a in range(size) if a != i and a != j]
        # The pivot block is [[0, pivot], [pivot, 0]], with signs (+,-).
        work = [[work[a][b] - (work[a][i] * work[j][b] +
                              work[a][j] * work[i][b]) / pivot
                 for b in rest] for a in rest]
        p += 1
        n += 1
    return p, 0, n


def main():
    base, entrance = build_witness(31)
    base += [(entrance, 284)] + ring(284, 4)
    edges = [tuple(sorted(e)) for e in base]
    assert all(a < b for a, b in edges)
    assert len(edges) == len(set(edges)) == 351
    graph = {}
    for a, b in edges:
        graph.setdefault(a, set()).add(b)
        graph.setdefault(b, set()).add(a)
    seen, stack = {0}, [0]
    while stack:
        for v in graph[stack.pop()] - seen:
            seen.add(v)
            stack.append(v)
    assert seen == set(graph) == set(range(288))
    rank = len(edges) - len(graph) + 1
    assert rank == 64
    endpoints = [frozenset(e) for e in edges]
    A = [[int(i != j and bool(u & v)) for j, v in enumerate(endpoints)]
         for i, u in enumerate(endpoints)]
    ans = inertia(A)
    assert ans == (191, 1, 159)
    graph_sha = sha256(''.join(f'{a},{b}\n' for a, b in sorted(edges)).encode('ascii'))
    print(f'vertices={len(graph)} edges={len(edges)} cyclomatic={rank} '
          f'inertia={ans} signature={ans[0] - ans[2]}')
    print('Canonical edge SHA-256: ' + graph_sha.hexdigest())


if __name__ == '__main__':
    main()
