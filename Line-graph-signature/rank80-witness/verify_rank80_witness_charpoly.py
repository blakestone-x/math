#!/usr/bin/env python3
"""Independent rank-80 exact characteristic polynomial witness (SymPy)."""
from itertools import accumulate
from hashlib import sha256
from sympy import Matrix


def main():
    # Form all 78 cyclic blocks at once as consecutive vertex intervals.
    # The bridges pair canonical port offsets on alternating block types.
    lengths = [5] + [v for unused in range(39) for v in (4, 5)] + [4]
    starts = [0, *accumulate(lengths)]
    polygons = [tuple(range(i, j)) for i, j in zip(starts, starts[1:])]
    cycles = [tuple(sorted(e)) for block in polygons
              for e in zip(block, block[1:] + block[:1])]
    bridges = [(polygons[i][0 if i == 0 else 1], polygons[i + 1][0])
               for i in range(len(polygons) - 1)]
    E = sorted(cycles + bridges)
    assert len(set(E)) == len(E) == 439 and all(a != b for a, b in E)
    # Independent connectivity and adjacency by an ordinary incidence index.
    at_vertex = [[] for unused in range(starts[-1])]
    for number, (a, b) in enumerate(E):
        at_vertex[a].append((number, b))
        at_vertex[b].append((number, a))
    seen = {0}
    front = [0]
    while front:
        nxt = []
        for a in front:
            for _, b in at_vertex[a]:
                if b not in seen:
                    seen.add(b)
                    nxt.append(b)
        front = nxt
    assert len(seen) == len(at_vertex) == 360
    rank = len(E) - len(at_vertex) + 1
    assert rank == 80
    A = Matrix.zeros(len(E))
    for incidences in at_vertex:
        for i, a in incidences:
            for j, b in incidences:
                if a != b:
                    A[i, j] = 1
    coefficients = list(map(int, A.charpoly().all_coeffs()))
    z = 0
    nonzero_factor = coefficients[:]
    while not nonzero_factor[-1]:
        z += 1
        nonzero_factor.pop()

    def changes(sequence):
        signs = [c > 0 for c in sequence if c]
        return sum(left != right for left, right in zip(signs, signs[1:]))

    p = changes(nonzero_factor)
    n = changes([(-1) ** i * c for i, c in enumerate(nonzero_factor)])
    # Descartes' two upper bounds exhaust every nonzero root, because A is
    # real symmetric. They are therefore exact, with multiplicity.
    assert p + n == len(nonzero_factor) - 1
    assert (p, z, n) == (239, 1, 199)
    graph_sha = sha256(''.join(f'{a},{b}\n' for a, b in E).encode('ascii'))
    poly_sha = sha256((','.join(map(str, coefficients)) + '\n').encode('ascii'))
    print(f'vertices={len(seen)} edges={len(E)} cyclomatic={rank} '
          f'inertia={(p, z, n)} signature={p - n}')
    print('Canonical edge SHA-256: ' + graph_sha.hexdigest())
    print('Characteristic polynomial SHA-256: ' + poly_sha.hexdigest())


if __name__ == '__main__':
    main()
