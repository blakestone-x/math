"""Exact finite tests for sampled-rotations.md, using Python 3.10+ only.

Q(w) with w^2+w+1=0 for linear propagation, and Q(w, real cube root
of 2) for an example where embeddings need not commute with conjugation.
"""

from collections import Counter, defaultdict
from dataclasses import dataclass
from fractions import Fraction as Q
from itertools import combinations, permutations, product


@dataclass(frozen=True)
class Eisenstein:
    r: Q
    s: Q

    def __add__(self, other):
        return Eisenstein(self.r + other.r, self.s + other.s)

    def __neg__(self):
        return Eisenstein(-self.r, -self.s)

    def __sub__(self, other):
        return self + (-other)

    def __mul__(self, other):
        a, b, c, d = self.r, self.s, other.r, other.s
        return Eisenstein(a * c - b * d, a * d + b * c - b * d)

    def conjugate(self):
        return Eisenstein(self.r - self.s, -self.s)

    def norm(self):
        return self.r ** 2 - self.r * self.s + self.s ** 2

    def __truediv__(self, other):
        a, d = self * other.conjugate(), other.norm()
        return Eisenstein(Q(a.r, d), Q(a.s, d))

    def __bool__(self):
        return bool(self.r or self.s)


Z, ONE, W = (Eisenstein(0, 0), Eisenstein(1, 0), Eisenstein(0, 1))


def dot(coeffs, values):
    return sum((a * b for a, b in zip(coeffs, values)), Z)


def circles(grid, x):
    groups = defaultdict(list)
    for y in grid:
        if x != y:
            groups[(y - x).norm()].append(y)
    return list(groups.values())


def relation(x, b, c):
    u = (c - x) / (b - x)
    assert u.norm() == 1 and b != c
    return {c: ONE, b: -u, x: u - ONE}


def propagation(grid, pins, y):
    """Return a row expressing y via pins, with sizes before the solve."""
    zero = [Z] * len(pins)
    forms = {y: (ONE, zero)}
    sizes = [1]
    universe = set(grid)
    for i, x in enumerate(pins):
        if x == y:
            row = zero.copy()
            row[i] = ONE
            return row, sizes
        compatible = 0
        for b, c in permutations(forms, 2):
            a, _ = forms[b]
            d, _ = forms[c]
            # There is at most one x compatible with this ordered pair.
            direct = {t for t in grid if (b - t).norm() == (c - t).norm()
                      and d * (b - t) == a * (c - t)}
            assert len(direct) <= 1
            if a != d:
                candidate = (a * c - d * b) / (a - d)
                if candidate in universe and (b - candidate).norm() == (c - candidate).norm():
                    assert direct == {candidate}
                    compatible += 1
                else:
                    assert not direct
            else:
                assert not direct
        assert compatible <= len(forms) * (len(forms) - 1)
        old = set(forms)
        for group in circles(grid, x):
            prior = [b for b in group if b in old]
            for b, c in combinations(prior, 2):
                u = (c - x) / (b - x)
                a, r = forms[b]
                d, s = forms[c]
                if d != u * a:
                    row = [u * p - q for p, q in zip(r, s)]
                    row[i] = row[i] + (ONE - u)
                    return [e / (d - u * a) for e in row], sizes
            if prior:
                b = prior[0]
                a, r = forms[b]
                for c in group:
                    if c not in old:
                        u = (c - x) / (b - x)
                        row = [u * v for v in r]
                        row[i] = row[i] + (ONE - u)
                        forms[c] = (u * a, row)
        for b, (a, r) in forms.items():
            assert a and a * y + dot(r, pins) == b
            assert a + sum(r, Z) == ONE
        sizes.append(len(forms))
    raise AssertionError(("unsolved", y, sizes))


def reduce_system(rows, cols):
    pivots = {}
    chosen = []
    for i, row in enumerate(rows):
        v = row.copy()
        for j in range(cols):
            if not v[j]:
                continue
            if j not in pivots:
                pivots[j] = [e / v[j] for e in v]
                chosen.append(i)
                break
            v = [a - v[j] * b for a, b in zip(v, pivots[j])]
        else:
            assert not any(v)
    return pivots, chosen


def test_grid():
    grid = [Eisenstein(a, b) for a, b in product(range(4), repeat=2)]
    pins = [grid[i] for i in (0, 1, 15, 14, 5)]
    forms = {}
    paths = Counter()
    for y in grid:
        row, sizes = propagation(grid, pins, y)
        assert dot(row, pins) == y and sum(row, Z) == ONE
        paths[tuple(sizes)] += 1
        if y in pins:
            row = [ONE if x == y else Z for x in pins]
        forms[y] = row
    print("first-batch target sizes and counts", sorted(paths.items()))
    equations = [relation(x, b, c) for x in pins for group in circles(grid, x)
                 for b, c in combinations(group, 2)]
    matrix = [[eq.get(b, Z) for b in grid] for eq in equations]
    pivots, chosen = reduce_system(matrix, len(grid))
    assert len(pivots) == len(grid) - 2
    reduced = [[sum((v * forms[b][j] for b, v in eq.items()), Z)
                for j in range(len(pins))] for eq in equations]
    p, q = pins[:2]
    normalized = [(x - p) / (q - p) for x in grid]
    assert all(not dot(row, normalized) for row in matrix)
    # Fix the first two columns to 0 and 1, solve the common system.
    solved, core = reduce_system([r[2:] + [-r[1]] for r in reduced], len(pins) - 2)
    assert len(solved) == len(pins) - 2
    coords = [Z, ONE] + [Z] * len(solved)
    for j in sorted(solved, reverse=True):
        coords[j + 2] = solved[j][-1] - dot(solved[j][:-1], coords[2:])
    lifted = [dot(forms[y], coords) for y in grid]
    assert lifted == normalized
    print("grid", len(grid), "sampled pins", len(pins), "equations", len(matrix),
          "rank", len(chosen), "common minor order", len(core))
    external = Eisenstein(-1, -1)
    group = next(g for g in circles(grid, external) if len(g) >= 3)
    a, b, c = [dot(forms[t], coords) for t in group[:3]]
    u, v = a - b, a - c
    det = u.conjugate() * v - v.conjugate() * u
    numer = Eisenstein(a.norm() - b.norm(), 0) * v - Eisenstein(a.norm() - c.norm(), 0) * u
    assert numer / det == (external - p) / (q - p)
    print("external circumcenter from", len(group), "equidistant targets")


# A number in E = Q(w,t), t^3 = 2 and t real, is stored in the basis 1,t,t^2
# over Q(w). An embedding is (j,k): t -> w^j t and w -> w^k.
CUBIC_ZERO = (Z, Z, Z)
POW = (ONE, W, W * W)
AUT = tuple(product(range(3), (1, 2)))


def emb(a, g):
    j, k = g
    return tuple((c if k == 1 else c.conjugate()) * POW[(i * j) % 3]
                 for i, c in enumerate(a))


def conjugate(a):
    return emb(a, (0, 2))


def difference(a, b):
    return tuple(c - d for c, d in zip(a, b))


def times(a, b):
    out = [Z, Z, Z]
    for i, c in enumerate(a):
        for j, d in enumerate(b):
            if c and d:
                e = c * d
                if i + j >= 3:
                    e = e + e
                out[(i + j) % 3] = out[(i + j) % 3] + e
    return tuple(out)


def norm(a):
    return times(a, conjugate(a))


def check_embeddings():
    grid = [(Eisenstein(i, j), Z, Z) for i, j in product(range(3), repeat=2)]
    grid += [(Eisenstein(i, 0), POW[j], Z) for i, j in product(range(3), repeat=2)]
    assert len(set(grid)) == len(grid) == 18
    assert CUBIC_ZERO in grid and (ONE, Z, Z) in grid
    assert (Z, ONE, Z) in grid and (W, Z, Z) in grid
    assert len({tuple(emb(y, g) for y in grid) for g in AUT}) == 6
    a = (Z, W, Z)
    assert emb(a, (0, 1)) == emb(a, (2, 2))
    assert emb(conjugate(a), (0, 1)) != emb(conjugate(a), (2, 2))
    # Pairwise equality of an embedded ratio by cross multiplication.
    ids = list(combinations(range(6), 2))

    def collinear(b, c, pair):
        i, j = pair
        return times(b[i], c[j]) == times(b[j], c[i])

    degree_counts = Counter()
    max_d = 0
    shared_pairs = Counter()
    for x in grid:
        circles_at_x = defaultdict(list)
        for y in grid:
            if y != x:
                b = difference(y, x)
                circles_at_x[norm(b)].append(b)
        max_d = max(max_d, len(circles_at_x))
        for arms in circles_at_x.values():
            for b, c in permutations(arms, 2):
                eb, ec = [tuple(emb(h, g) for g in AUT) for h in (b, c)]
                fb, fc = [tuple(emb(conjugate(h), g) for g in AUT) for h in (b, c)]
                agreement = {ij for ij in ids if collinear(eb, ec, ij)}
                assert agreement == {ij for ij in ids if collinear(fb, fc, ij)}
                shared_pairs.update(agreement)
                orbit = 6 // (1 + sum(i == 0 for i, j in agreement))
                assert 6 % orbit == 0
                degree_counts[orbit] += 1
                assert Q(len(agreement), len(ids)) == Q(6 // orbit - 1, 5)
                if orbit < 6:
                    assert Q(len(agreement), len(ids)) >= Q(1, 2 * orbit)
    assert set(degree_counts) == {1, 2, 6}
    print("degree-six field, noncommuting embeddings, max pin count", max_d)
    print("off-diagonal rotations by degree", sorted(degree_counts.items()))
    print("agreements per pair of distinct embeddings",
          sorted(Counter(shared_pairs[ij] for ij in ids).items()))


if __name__ == "__main__":
    test_grid()
    check_embeddings()
