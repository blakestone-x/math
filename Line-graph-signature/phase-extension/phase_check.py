"""Exact edge-space census for the unit-incidence extension. Python 3.9+.

Each incidence column has entries 1, i**j in vertex order. Vertex switching
and column rephasing normalize a fixed spanning tree to all ones. Enumerate
every remaining fourth-root assignment, counting parallel slots separately.
"""
from itertools import combinations, combinations_with_replacement, product
from collections import Counter
from math import gcd


def signature(A):
    """Integer congruence, keeping a positive multiple of each Schur complement."""
    total = 0
    while A:
        # Use the last basis vector. Add another one if the pivot is zero.
        if not A[-1][-1]:
            j = next((j for j, x in enumerate(A[-1]) if x), None)
            if j is None:  # zero row
                A.pop()
                for row in A:
                    row.pop()
                continue
            # Swap in any nonzero neighboring diagonal or make a pivot 2*A[-1][j].
            if A[j][j]:
                A[-1], A[j] = A[j], A[-1]
                for row in A:
                    row[j], row[-1] = row[-1], row[j]
            else:
                A[-1] = [x + y for x, y in zip(A[-1], A[j])]
                for row in A:
                    row[-1] += row[j]
        v = A.pop()
        d = v.pop()
        if d == 0:
            raise ArithmeticError("missing pivot")
        sign = 1 if d > 0 else -1
        total += sign
        B = []
        g = 0
        for row in A:
            x = row.pop()
            r = [sign * (d * a - x * y) for a, y in zip(row, v)]
            g = gcd(g, *r)
            B.append(r)
        A = [[x // g for x in r] for r in B] if g > 1 else B
    return total


def gram_signature(edges, phases):
    """Realify B*B-2I, whose eigenvalues then occur with twice the multiplicity."""
    m = len(edges)
    A = [[0] * (2 * m) for _ in range(2 * m)]
    rows = {}
    for j, ((a, b), e) in enumerate(zip(edges, phases)):
        for v, z in ((a, 0), (b, e)):
            for k, w in rows.setdefault(v, []):
                r, t = ((1, 0), (0, 1), (-1, 0), (0, -1))[(w - z) % 4]
                A[j][k] += r
                A[k][j] += r
                A[j + m][k + m] += r
                A[k + m][j + m] += r
                A[j + m][k] += t
                A[k][j + m] += t
                A[j][k + m] -= t
                A[k + m][j] -= t
            rows[v].append((j, z))
    s = signature(A)
    if s % 2:
        raise ArithmeticError("realification has odd signature")
    return s // 2


def chords(n, edges):
    parts = list(range(n))
    free = []
    for j, (u, v) in enumerate(edges):
        a, b = parts[u], parts[v]
        if a == b:
            free.append(j)
        else:
            parts = [a if k == b else k for k in parts]
    return free if len(set(parts)) == 1 else None


def run():
    # Check the comparison on simple unweighted cycles first.
    for n in range(3, 10):
        cycle = [(j, (j + 1) % n) for j in range(n)]
        if gram_signature(cycle, [0] * n) != (0, 1, 0, -1)[n % 4]:
            raise AssertionError(n)
    counts = Counter()
    maxima = {}
    for n in range(2, 6):
        types = list(combinations(range(n), 2))
        for m in range(n - 1, 7):
            for E in combinations_with_replacement(types, m):
                J = chords(n, E)
                if J is None:
                    continue
                c = len(J)
                counts[n, "graphs"] += 1
                phases = [0] * m
                for vals in product(range(4), repeat=c):
                    for j, p in zip(J, vals):
                        phases[j] = p
                    s = gram_signature(E, phases)
                    if 2 * s > c + 1:
                        raise AssertionError((n, E, phases, s))
                    counts[n, "cases"] += 1
                    counts[n, "tight"] += int(s == (c + 1) // 2)
                    maxima[c] = max(maxima.get(c, s), s)
    print("order graphs assignments tight")
    for n in range(2, 6):
        print(n, *(counts[n, k] for k in ("graphs", "cases", "tight")))
    print("total", *(sum(counts[n, k] for n in range(2, 6))
                      for k in ("graphs", "cases", "tight")))
    print("maxima by cycle rank", dict(sorted(maxima.items())))
    print("no violations")


if __name__ == "__main__":
    run()
