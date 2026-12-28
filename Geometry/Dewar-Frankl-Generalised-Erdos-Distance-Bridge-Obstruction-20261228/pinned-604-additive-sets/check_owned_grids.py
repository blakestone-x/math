"""Exact diagnostics for ownership, progression sections and a shared minor."""
from collections import Counter, defaultdict
from fractions import Fraction
from itertools import product
from math import gcd


def image(x, y):
    # Rotate y about x by (3+4i)/5.
    a, b = y[0]-x[0], y[1]-x[1]
    c, d = 3*a-4*b, 4*a+3*b
    if c % 5 or d % 5:
        return None
    return x[0]+c//5, x[1]+d//5


def ownership(M):
    grids = []
    for a, b, u, v, w, z in [
        (0, 0, 1, 0, 0, 1), (-3, 0, 2, 0, 0, 1),
        (-2, -2, 1, 1, 0, 2), (1, -3, 1, 0, 1, 2)]:
        grids.append({(a+u*s+v*t, b+w*s+z*t): (s, t)
                      for s, t in product(range(M), repeat=2)})
    sites = set().union(*grids)
    earlier = [{x: sum(1 << r for r in range(i) if x in grids[r])
                for x in grid} for i, grid in enumerate(grids)]
    direct = {(x, y) for x, y in product(sites, repeat=2)
              if x != y and image(x, y) in sites}
    owned = set()
    total = sections = 0
    signed_hits, actual_hits = Counter(), Counter()
    for i, j, k in product(range(len(grids)), repeat=3):
        fibers = defaultdict(list)
        for x, (s0, s1) in grids[i].items():
            for y, t in grids[j].items():
                z = image(x, y)
                if z not in grids[k]:
                    continue
                # Keep diagonal in interval checks to avoid punctured sections.
                hit = (earlier[i][x] | (earlier[j][y] << i)
                       | (earlier[k][z] << (i+j)))
                total += 1
                if not hit:
                    actual_hits[s0 % 11] += 1
                    if x != y:
                        assert (x, y) not in owned
                        owned.add((x, y))
                term = hit
                while True:
                    fibers[s1, t, term].append(s0)
                    if not term:
                        break
                    term = (term-1) & hit

        for (_, _, term), indices in fibers.items():
            sections += 1
            step = 1 if len(indices) == 1 else indices[1]-indices[0]
            assert step > 0
            assert indices == list(range(indices[0], indices[-1]+1, step))
            for prime in (7, 11, 13):
                assert gcd(prime, step) == 1
                # Complete periods cancel and the residual classes are distinct.
                counts = Counter(x % prime for x in indices)
                hist = [counts[t] for t in range(prime)]
                assert max(hist)-min(hist) <= 1
            sign = (-1)**term.bit_count()
            for x in indices:
                signed_hits[x % 11] += sign
    assert signed_hits == actual_hits and owned == direct
    assert total > len(owned)+len(sites)
    print(f"M={M} union={len(sites)} labelled={total} "
          f"owned_including_diagonal={sum(actual_hits.values())} "
          f"off_diagonal={len(direct)} sections={sections}")


def determinant(matrix):
    if not matrix:
        return 1
    return sum((-1)**i * a * determinant([r[:i]+r[i+1:] for r in matrix[1:]])
               for i, a in enumerate(matrix[0]))


def shared_minor():
    # Rank-four system on five shifts with integral rows.
    rows = [[-3, 2, 1, 0, 0], [0, -5, 3, 2, 0],
            [1, 0, -7, 2, 4], [2, -4, 0, -3, 5]]
    reduced = [r[1:] for r in rows]
    delta = determinant(reduced)
    assert delta and all(sum(r) == 0 for r in rows)
    for M in (10, 10**50+1):
        offsets = [(M+2, M-5), (1-M, 2*M), (-13, 5*M), (2, 7)]
        solutions = [(0, 0)]
        for j in range(4):
            def replacement(axis):
                return [r[:j]+[h[axis]]+r[j+1:] for r, h in zip(reduced, offsets)]

            solutions.append(tuple(Fraction(determinant(replacement(t)), delta)
                                   for t in (0, 1)))
        for r, offset in zip(rows, offsets):
            assert tuple(sum(a*s[t] for a, s in zip(r, solutions))
                         for t in (0, 1)) == offset
        for y, z in product(solutions, repeat=2):
            assert all((delta*(a-b)).denominator == 1 for a, b in zip(y, z))
        print(f"M_digits={len(str(M))} common_minor={abs(delta)} "
              f"rational_differences={len(solutions)**2}")


if __name__ == "__main__":
    ownership(6)
    ownership(11)
    shared_minor()
