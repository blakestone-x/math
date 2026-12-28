"""Uniform pin decoder on finite data. Exact arithmetic, Python 3.10+."""

from collections import defaultdict
from fractions import Fraction as Q
from itertools import product
from random import Random


def add_to_basis(row, basis):
    """Sparse forward elimination. Keep the original row if independent."""
    row = {j: Q(v) for j, v in row.items() if v}
    while row:
        p = min(row)
        c = row[p]
        if p not in basis:
            basis[p] = {j: a / c for j, a in row.items()}
            return True
        for j, a in basis[p].items():
            d = row.get(j, 0) - c * a
            if d:
                row[j] = d
            else:
                row.pop(j, None)
    return False


def kernel(basis, size):
    for col in range(size):
        if col in basis:
            continue
        v = [Q(0)] * size
        v[col] = Q(1)
        for p in sorted(basis, reverse=True):
            v[p] = -sum(a * v[j] for j, a in basis[p].items() if j != p)
        yield v


def lift(x):
    return (*x, x[0] ** 2 + x[1] ** 2)


def comparisons(points):
    rows = []
    for i, (a, b) in enumerate(points):
        classes = defaultdict(list)
        for j, (x, y) in enumerate(points):
            if i != j:
                classes[(a - x) ** 2 + (b - y) ** 2].append(j)
        for group in classes.values():
            if len(group) >= 3:
                for j, y in enumerate(group):
                    for z in (group[j - 1], group[(j + 1) % len(group)]):
                        rows.append((i, y, z))
    return rows


def equation(x, y, z):
    return {3 * b + j: s * v
            for b, s in ((y, 1), (z, -1))
            for j, v in enumerate((-2 * x[0], -2 * x[1], 1))}


def center(y, z, w, vectors):
    """Find q where both comparisons hold on every vector."""
    rows = []
    answer = None
    for v in vectors:
        for end in (z, w):
            a, b, c = (v[3 * y + j] - v[3 * end + j] for j in range(3))
            a, b = 2 * a, 2 * b
            if answer is not None:
                if a * answer[0] + b * answer[1] != c:
                    return None
            elif not a and not b:
                if c:
                    return None
            elif not rows:
                rows.append((a, b, c))
            else:
                d, e, f = rows[0]
                det = d * b - e * a
                if det:
                    answer = Q(f * b - c * e, det), Q(d * c - a * f, det)
                elif a * f != c * d or b * f != c * e:
                    return None
    return answer


def decode(n, triples, seeds):
    # This part cannot access the hidden coordinates.
    basis, certificate, choices = {}, [], defaultdict(list)
    for x, y, z in triples:
        if x in seeds and add_to_basis(equation(seeds[x], y, z), basis):
            certificate.append((x, y, z))
        choices[x, y].append(z)
    vectors = list(kernel(basis, 3 * n))
    recovered = {}
    for x, y in choices:
        if x in recovered or len(choices[x, y]) != 2:
            continue
        z, w = choices[x, y]
        q = center(y, z, w, vectors)
        if q is not None:
            recovered[x] = q
            certificate.extend(((x, y, z), (x, y, w)))
    first = len(recovered)
    known = [t for i in range(n) for t in lift(recovered.get(i, (0, 0)))]
    initial = set(recovered)
    for x, y in choices:
        if x in recovered or len(choices[x, y]) != 2:
            continue
        z, w = choices[x, y]
        if {y, z, w} <= initial:
            q = center(y, z, w, [known])
            assert q is not None
            recovered[x] = q
            certificate.extend(((x, y, z), (x, y, w)))
    return recovered, first, set(certificate), basis


def test(s, seed, positions=None):
    points = [(3 * x - 4 * y + 1, 4 * x + 3 * y - 7)
              for x, y in product(range(6), repeat=2)]
    n = len(points)
    rows = comparisons(points)
    picks = positions if positions else Random(seed).sample(range(n), s)
    seeds = {i: points[i] for i in picks}
    result, first, cert, basis = decode(n, rows, seeds)
    assert all(q == points[x] for x, q in result.items())
    assert len(cert) <= 5 * n
    missed = sum(add_to_basis(equation(points[x], y, z), dict(basis))
                 for x, y, z in rows)
    print("pins", picks, "missed", missed, "of", len(rows), "decoded", first,
          "then", len(result), "certificate", len(cert))
    if len(result) == n:
        # Differentiate just the recorded equalities and fix the named seeds.
        constraints = {}
        for x in picks:
            for h in range(2):
                add_to_basis({2 * x + h: 1}, constraints)
        for x, y, z in sorted(cert):
            row = {}
            for h in range(2):
                a, b, c = (points[t][h] for t in (x, y, z))
                row[2 * x + h] = c - b
                row[2 * y + h] = b - a
                row[2 * z + h] = a - c
            add_to_basis(row, constraints)
        assert len(constraints) == 2 * n
    return first, len(result)


def iterative(n, triples, seeds):
    basis, choices = {}, defaultdict(list)
    for x, y, z in triples:
        if x in seeds:
            add_to_basis(equation(seeds[x], y, z), basis)
        choices[x, y].append(z)
    fixed, counts = {}, []
    while True:
        # Columns 0,...,3n-1 are the target lifts. The last column
        # homogenizes the equalities fixing known lifts.
        rows = dict(basis)
        for i, p in fixed.items():
            for j, a in enumerate(lift(p)):
                add_to_basis({3 * i + j: 1, 3 * n: -a}, rows)
        assert 3 * n not in rows
        vectors = list(kernel(rows, 3 * n + 1))
        assert vectors[-1][-1] == 1  # This basis includes a particular solution.
        old = len(fixed)
        for x, y in choices:
            if x in fixed or len(choices[x, y]) != 2:
                continue
            q = center(y, *choices[x, y], vectors)
            if q is not None:
                fixed[x] = q
        if old == len(fixed):
            break
        counts.append(len(fixed))
    return counts, fixed


def iterate_example(s):
    pts = list(product(range(6), repeat=2))
    rows = comparisons(pts)
    indices = Random(604).sample(range(len(pts)), s)
    counts, fixed = iterative(len(pts), rows, {i: pts[i] for i in indices})
    assert all(pts[i] == q for i, q in fixed.items())
    print("iterated on", s, "pins, cumulative counts", counts)
    return counts


if __name__ == "__main__":
    assert test(4, 604)[1] < 36
    assert test(8, 604) == (35, 36)
    assert test(10, 604) == (36, 36)
    assert iterate_example(7) == [8, 32, 34, 36]
    for a in range(1, 100):
        for b in range(1, a // 4 + 1):
            pts = {(5 * a, 5 * b), (5 * b, 5 * a), (3 * a - 4 * b, 4 * a + 3 * b)}
            assert len(pts) == 3
            assert {x * x + y * y for x, y in pts} == {25 * (a * a + b * b)}
