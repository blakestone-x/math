"""Exact finite tests for shift-heights.md. Run with python3 -I."""

from collections import defaultdict
from dataclasses import dataclass
from fractions import Fraction as F
from itertools import combinations, product
from math import lcm

if not __debug__:
    raise SystemExit("Run with assertions enabled.")


def dot(a, b):
    return sum(x*y for x, y in zip(a, b, strict=True))


def scale(a, v):
    return tuple(a*x for x in v)


def sub(v, w):
    return tuple(x-y for x, y in zip(v, w, strict=True))


def rref(rows):
    """Over either Q or Q(i), tracking the indices of independent inputs."""
    rows = list(rows)
    indices = list(range(len(rows)))
    pivots = []
    for j in range(len(rows[0])):
        r = len(pivots)
        pivot = next((i for i in range(r, len(rows)) if rows[i][j]), None)
        if pivot is None:
            continue
        pivots.append(j)
        rows[pivot], rows[r] = rows[r], rows[pivot]
        indices[pivot], indices[r] = indices[r], indices[pivot]
        rows[r] = tuple(v / rows[r][j] for v in rows[r])
        for i, row in enumerate(rows):
            if i != r and row[j]:
                rows[i] = sub(row, scale(row[j], rows[r]))
    return rows[:len(pivots)], pivots, indices[:len(pivots)]


def check_affine():
    # Q(sqrt(-2)) in the stated basis. Coordinates are relative to the pin.
    G = (F(1), F(2))
    box = list(product(range(-6, 7), repeat=2))

    def act(C, v):
        return tuple(dot(row, v) for row in C)

    def norm(v):
        return dot(G, tuple(t*t for t in v))

    def linear(C, a):
        return tuple(2*dot(col, (a[0], 2*a[1])) for col in zip(*C))

    def points(C, a):
        values = defaultdict(list)
        for v in box:
            d = sub(act(C, v), scale(-1, a))
            values[norm(d)].append(v)
        return values

    def test(C, E, a, b, large):
        Y = points(C, a)
        Z = points(E, b)
        solutions = [(v, w) for r in Y.keys() & Z.keys() if r > 0
                     for v, w in product(Y[r], Z[r])]
        data = [tuple(map(F, v+w+(1,))) for v, w in solutions]
        rhs = [norm(act(E, w))-norm(act(C, v)) for v, w in solutions]
        true = linear(C, a) + scale(-1, linear(E, b)) + (norm(a)-norm(b),)
        assert all(dot(row, true) == val for row, val in zip(data, rhs))
        _, pivots, idx = rref(data)
        if not large:
            assert len(pivots) == 5
            system = [data[i]+(rhs[i],) for i in idx]
            reduced, cols, _ = rref(system)
            assert cols == list(range(5))
            recovered = tuple(row[-1] for row in reduced)
            assert recovered == true and true[-1] != 0
            # Recover a from the first two entries, using 2 C^T G.
            matrix = [(2*c[0], 4*c[1], f)
                      for c, f in zip(zip(*C), recovered[:2])]
            assert tuple(row[-1] for row in rref(matrix)[0]) == a
            print("small shift: independent rows", len(idx), "matches",
                  len(solutions), "coefficients", *recovered)
            return
        assert len(pivots) == 4
        assert all(v[0]-2*w[0] == 1 for v, w in solutions)
        direct = {(v, w) for v, w in solutions if v[1] == 1+3*w[1]}
        reflected = {(v, w) for v, w in solutions if v[1] == -1-3*w[1]}
        assert direct and reflected and not direct & reflected
        assert direct | reflected == set(solutions)
        # Also check the converse on the full boxes.
        for v, w in product(box, repeat=2):
            assert ((v, w) in direct) == (v == (1+2*w[0], 1+3*w[1]))
            assert ((v, w) in reflected) == (v == (1+2*w[0], -1-3*w[1]))
        print("large shift: independent rows", len(idx), "direct", len(direct),
              "reflected", len(reflected))

    h = F(1, 2)
    test(((1, h), (0, h)), ((h, h), (h, -h)), (h, F(1)), (3*h, F(-1)), False)
    T = F(10**70+11, 13)
    test(((1, 0), (0, 1)), ((2, 0), (0, 3)), (T, F(0)), (T+1, F(1)), True)


def check_cosets():
    tests = [
        ((F(1, 2), 0), (0, F(1, 3))),
        ((F(1, 5), 0), (0, F(-1, 5))),
        ((F(-1, 3), F(-4, 3)), (F(2, 3), F(-1, 3))),
        ((F(2, 3), F(1, 4)), (F(5, 6), F(1, 2))),
    ]
    results = []
    for R in tests:
        q = lcm(*(a.denominator for row in R for a in row))

        def residue(v):
            return tuple(dot(row, v) % 1 for row in R)

        cosets = defaultdict(set)
        for v in product(range(q), repeat=2):
            cosets[residue(v)].add(v)
        index = len(cosets)
        assert index % q == 0
        kernel = cosets[0, 0]
        for points in cosets.values():
            v = min(points)
            assert {tuple(a % q for a in sub(u, v)) for u in points} == kernel
        for N in (1, 5, 19, 38):
            counts = defaultdict(int)
            for v in product(range(N), repeat=2):
                counts[residue(v)] += 1
            assert max(counts.values()) <= 1+2*N+F(N*N, index)
        results.append((q, index))
    print("lattice (denominator, index)", results)


@dataclass(frozen=True)
class Gaussian:
    """One element of Q(i), in rational coordinates."""
    re: F = F(0)
    im: F = F(0)

    def __post_init__(self):
        object.__setattr__(self, "re", F(self.re))
        object.__setattr__(self, "im", F(self.im))

    def __bool__(self):
        return bool(self.re or self.im)

    def __neg__(self):
        return Gaussian(-self.re, -self.im)

    def __add__(self, other):
        if not isinstance(other, Gaussian):
            other = Gaussian(other)
        return Gaussian(self.re+other.re, self.im+other.im)

    __radd__ = __add__

    def __sub__(self, other):
        return self + (-other)

    def __mul__(self, other):
        if not isinstance(other, Gaussian):
            other = Gaussian(other)
        return Gaussian(self.re*other.re - self.im*other.im,
                        self.re*other.im + self.im*other.re)

    __rmul__ = __mul__

    def norm(self):
        return self.re**2 + self.im**2

    def __truediv__(self, other):
        q = other.norm()
        return self * Gaussian(other.re/q, -other.im/q)

    def height(self):
        d = lcm(self.re.denominator, self.im.denominator)
        return max(d, abs(int(d*self.re)), abs(int(d*self.im)))


ZERO, ONE = Gaussian(), Gaussian(1)


def clear(row):
    q = lcm(*(b for z in row for b in (z.re.denominator, z.im.denominator)))
    integer = scale(q, row)
    assert all(z.re.denominator == z.im.denominator == 1 for z in integer)
    return q, integer


def determinant(square):
    if not square:
        return ONE
    total = ZERO
    for j, a in enumerate(square[0]):
        if a:
            minor = [row[:j]+row[j+1:] for row in square[1:]]
            total += (-1)**j * a * determinant(minor)
    return total


def check_lift():
    # Real pieces t*T + j/7 and additional rotated copies about 5*T.
    # Treat T as an actual rational throughout, never as a formal symbol.
    T = Gaussian(F(10**70+11, 13))
    u = Gaussian(F(3, 5), F(4, 5))
    assert u.norm() == 1
    offsets = range(-2, 3)
    real = {(t, j): t*T+Gaussian(F(j, 7))
            for t in range(15) for j in offsets}
    center = real[5, 0]
    rotated = {(t, j): center+u*(real[t, j]-center)
               for t in range(0, 15, 2) for j in offsets}
    pieces = [[real[t, j] for j in offsets] for t in range(15)]
    pieces += [[rotated[t, j] for j in offsets] for t in range(0, 15, 2)]
    piece = {p: i for i, block in enumerate(pieces) for p in block}
    assert len(piece) == sum(map(len, pieces))

    # Constant, initial seed, three reflection seeds, one rotation seed.
    seeds = [ONE, real[0, -2], real[1, 0], real[3, 0], real[7, 0], center]
    basis = [tuple(ONE if i == j else ZERO for j in range(len(seeds)))
             for i in range(len(seeds))]
    e = basis[0]
    expr = {p: sub(basis[1], scale(seeds[1]-p, e)) for p in pieces[0]}
    groups = defaultdict(set)

    def record(x, y, z, r):
        assert x != y and y != z and z-x == r*(y-x) and r.norm() == 1
        assert piece[x] != piece[y] and piece[x] != piece[z]
        groups[x, (y-x).norm()].update((y, z))

    def expand(seed, r):
        x = seeds[seed]
        new = {}
        for y, v in expr.items():
            z = x+r*(y-x)
            assert z in piece and z not in expr and z not in new
            new[z] = sub(scale(ONE-r, basis[seed]), scale(-r, v))
            record(x, y, z, r)
        expr.update(new)

    sizes = [len(expr)]
    for i in range(2, 6):
        expand(i, -ONE if i < 5 else u)
        sizes.append(len(expr))
    assert sizes == [5, 10, 20, 40, 80]

    # Recover pins from adjacent expressed targets, including all four
    # expansion seeds. Use the original expressions for the target sites.
    recovered = 0
    for t in range(1, 15, 2):
        for j in offsets:
            x = real[t, j]
            y, z = real[t-1, j], real[t+1, j]
            r = (z-x)/(y-x)
            assert r == -ONE and x not in expr
            expr[x] = scale(ONE/(ONE-r), sub(expr[z], scale(r, expr[y])))
            record(x, y, z, r)
            recovered += 1
    for t in range(2, 14, 2):
        for j in offsets:
            record(real[t, j], real[t-2, j], real[t+2, j], -ONE)
    assert set(expr) == set(piece)
    assert all(dot(v, seeds) == x for x, v in expr.items())
    print("expressed targets by round", sizes, "recovered pins", recovered)

    def ordered(values):
        return sorted(values, key=lambda z: (z.re, z.im))

    relations = []
    for (x, _), targets in groups.items():
        for y, z in combinations(ordered(targets), 2):
            r = (z-x)/(y-x)
            assert r.norm() == 1 and r.height() <= 5
            relations.append(sub(sub(expr[z], scale(ONE-r, expr[x])),
                                 scale(r, expr[y])))
    group_rows = len(relations)
    for block in pieces:
        for x, y in combinations(block, 2):
            relations.append(sub(sub(expr[y], expr[x]), scale(y-x, e)))
    assert all(not dot(v, seeds) for v in relations)
    denominators = {clear(v)[0] for v in expr.values()}
    cleared = [clear(v) for v in relations]
    rows = [v for _, v in cleared]
    reduced, pivots, idx = rref(rows)
    assert len(idx) == 3
    print("group and piece rows", group_rows, len(rows)-group_rows,
          "independent relations", len(idx))
    print("expression denominators", sorted(denominators),
          "row denominators", sorted({q for q, _ in cleared}))

    def quotient(v):
        for j, row in zip(pivots, reduced):
            v = sub(v, scale(v[j], row))
        return v

    E = quotient(e)
    assert dot(E, seeds) == ONE
    points = {x: quotient(v) for x, v in expr.items()}
    assert len(set(points.values())) == len(points)
    assert all(dot(v, seeds) == x for x, v in points.items())
    for i in range(2, 6):
        assert points[seeds[i]] == quotient(basis[i])

    # Cramer's rule with separately cleared basis rows and difference row.
    basis_rows = [rows[i] for i in idx] + [e]
    _, columns, _ = rref(basis_rows)
    assert len(columns) == len(basis_rows)

    def restrict(v):
        return tuple(v[i] for i in columns)

    square = [restrict(v) for v in basis_rows]
    det = determinant(square)
    assert det
    e_col = next(i for i, a in enumerate(E) if a)
    small = large = 0
    for x, y in combinations(ordered(points), 2):
        v = sub(points[y], points[x])
        ratio = v[e_col]/E[e_col]
        in_constant = v == scale(ratio, E)
        assert in_constant == (piece[x] == piece[y])
        if in_constant:
            q, integral = clear(sub(expr[y], expr[x]))
            replaced = determinant(square[:-1]+[restrict(integral)])
            assert replaced/(det*q) == ratio == y-x
            assert ratio.height() <= 35
            small += 1
        else:
            assert (y-x).height() > 10**60
            large += 1
    print("Cramer constant differences", small, "separated large differences", large)

    def line(v, w):
        diff = sub(w, v)
        j = next(i for i, z in enumerate(diff) if z)
        direction = scale(ONE/diff[j], diff)
        return j, direction, sub(v, scale(v[j], direction))

    lines = {}
    comparisons = 0
    for (x, _), targets in groups.items():
        y = ordered(targets)[0]
        key = line(points[x], points[y])
        assert all(line(points[x], points[z]) == key for z in targets)
        if key not in lines:
            j, direction, intercept = key
            on_line = [z for z, v in points.items()
                       if sub(v, scale(v[j], direction)) == intercept]
            assert len(set(piece[z] for z in on_line)) == len(on_line)
            assert len(on_line) <= len(pieces)
            lines[key] = set(on_line)
        assert {x} | targets <= lines[key]
        comparisons += len(targets)**2
    print("retained groups", len(groups), "ordered comparisons", comparisons,
          "lifted lines", len(lines), "maximum sites on one line",
          max(map(len, lines.values())), "pieces", len(pieces))


if __name__ == "__main__":
    check_affine()
    check_cosets()
    check_lift()
