#!/usr/bin/env python3
"""Reproduce the five-class vertex census and the six-class obstruction in Python 3."""

from fractions import Fraction
from itertools import combinations, permutations
from math import comb, gcd


def solve(rows):
    """Exact row elimination with integer coefficients and rational back substitution."""
    matrix = [list(row) for row in rows]
    dimension = len(matrix)
    for column in range(dimension):
        pivot = next((i for i in range(column, dimension) if matrix[i][column]), None)
        if pivot is None:
            return None
        matrix[column], matrix[pivot] = matrix[pivot], matrix[column]
        top = matrix[column]
        for i in range(column + 1, dimension):
            entry = matrix[i][column]
            if entry:
                common = gcd(top[column], entry)
                scale, subtract = top[column] // common, entry // common
                matrix[i] = [scale * u - subtract * v for u, v in zip(matrix[i], top)]
    point = [Fraction(0)] * dimension
    for i in reversed(range(dimension)):
        row = matrix[i]
        rhs = row[-1] - sum(row[j] * point[j] for j in range(i + 1, dimension))
        point[i] = Fraction(rhs, row[i])
    return point


def five_class_vertices():
    vertices = tuple(range(5))
    pairs = list(combinations(vertices, 2))
    subsets = pairs + list(combinations(vertices, 3)) + [vertices]
    # Constraints are stored as [a_1,...,a_10,b] for a.x >= b.
    rows = [tuple(int(i in subset and j in subset) for i, j in pairs)
            + ({2: 0, 3: 1, 5: 4}[len(subset)],) for subset in subsets]
    actions = [[subsets.index(tuple(sorted(p[i] for i in s))) for s in subsets]
               for p in permutations(vertices)]
    unexamined = set(combinations(range(len(rows)), len(pairs)))
    assert len(unexamined) == comb(21, 10)
    representatives = set()
    basis_orbits = 0
    while unexamined:
        basis = unexamined.pop()
        for p in actions:
            unexamined.discard(tuple(sorted(p[i] for i in basis)))
        basis_orbits += 1
        point = solve([rows[i] for i in basis])
        if point is None:
            continue
        if any(sum(x * a for x, a in zip(point, row)) < row[-1] for row in rows):
            continue
        representative = min(tuple(point[i] for i in p[:10]) for p in actions)
        representatives.add(representative)
    expected = {
        tuple(map(int, pattern)) for pattern in
        ("0000111111", "0001110100", "0011101100")
    }
    assert basis_orbits == 3450
    assert representatives == expected
    print(f"{comb(21, 10)} active sets, {basis_orbits} orbits.")
    for point in sorted(representatives):
        zero_edges = [pair for pair, cost in zip(pairs, point) if cost == 0]
        degrees = sorted(sum(i in pair for pair in zero_edges) for i in vertices)
        assert all(any(edge not in zero_edges for edge in combinations(triple, 2))
                   for triple in combinations(vertices, 3))
        print("".join(str(x) for x in point), "zero-edge degrees", degrees)


def six_class_example():
    # Two vertices of class 0, one each of classes 1 through 5.
    classes = (0, 0, 1, 2, 3, 4, 5)

    def cost(i, j):
        if i == j:
            return 4
        return 1 if 0 in (i, j) else 2

    minima = []
    for size in range(2, 8):
        minimum = min(sum(cost(i, j) for i, j in combinations(sample, 2))
                      for sample in combinations(classes, size))
        minima.append(minimum)
    assert minima == [1, 4, 9, 16, 24, 34]
    assert all(value >= 4 * (k // 2) * ((k - 1) // 2)
               for k, value in zip(range(2, 7), minima))
    assert minima[-1] == 34 < 4 * 9
    print("Six classes, seven vertices. Minimum costs in quarter units:", minima)


if __name__ == "__main__":
    five_class_vertices()
    six_class_example()
