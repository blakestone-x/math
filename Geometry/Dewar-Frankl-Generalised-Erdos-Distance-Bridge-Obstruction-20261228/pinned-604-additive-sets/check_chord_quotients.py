"""Exact finite diagnostics for chord-quotients.md. Python 3.10+ standard library."""

from collections import Counter, defaultdict
from fractions import Fraction as F
from functools import cmp_to_key
from itertools import permutations, product

from check_unit_angles import axis, det, dot, f, mul, ray_order, rotation, sub

if not __debug__:
    raise SystemExit("Run with assertions enabled.")


def turn(x, y, z):
    (a, b), d = rotation(x, y, z)
    return F(a, d), F(b, d)


def quotient(u, v):
    return mul(u, (v[0], -v[1]))


def circles(pins, targets):
    groups = defaultdict(list)
    for x in pins:
        for y in targets:
            if x != y:
                groups[x, dot(sub(y, x), sub(y, x))].append(y)
    for (x, _), points in groups.items():
        yield x, sorted(points, key=cmp_to_key(
            lambda y, z: ray_order(sub(y, x), sub(z, x))))


def collect(pins, targets, minimum):
    arms = 0
    all_pins = defaultdict(dict)
    arcs = defaultdict(dict)
    for x, points in circles(pins, targets):
        size = len(points)
        arms += size
        for y, z in permutations(points, 2):
            all_pins[y, z][x] = size
        if size >= minimum:
            for y, z in zip(points, points[1:]+points[:1]):
                arcs[y, z][x] = size
    return all_pins, arcs, arms


def check_chart(line, x, pivot, y, z, u):
    n = line[:2]
    a, c = det(n, y), line[2]-dot(n, y)
    t, t0 = det(n, x), det(n, pivot)
    assert c and dot(n, x) == dot(n, pivot) == line[2]
    slope, intercept = F((a-t0)**2+c*c, c), F(t0-a, c)
    assert slope/(1+intercept**2) == c and t0-c*intercept == a
    param = f(u)
    assert param == slope/(t-t0)+intercept
    return slope, intercept, F(1, t-t0), param


def test_sample():
    grid = list(product(range(7), repeat=2))
    full, arcs, arms = collect(grid, grid, 2)
    assert arms == len(grid)*(len(grid)-1)
    for successive, restricted in ((False, False), (True, False), (True, True)):
        base = arcs if successive else full
        freq = defaultdict(Counter)
        data = []
        represented = {}
        points = {}
        for (y, z), first in base.items():
            line = axis(y, z)
            pivots = first if restricted else full[y, z]
            for pivot in pivots:
                key = line, pivot
                pivot_turn = turn(pivot, y, z)
                for x, size in first.items():
                    u = quotient(turn(x, y, z), pivot_turn)
                    assert (u == (1, 0)) == (x == pivot)
                    if x == pivot:
                        continue
                    slope, intercept, coord, param = check_chart(line, x, pivot, y, z, u)
                    assert represented.setdefault((key, slope, intercept), (y, z)) == (y, z)
                    assert points.setdefault((key, coord, param), (x, u)) == (x, u)
                    freq[key][u] += 1
                    data.append(((y, z), key, u, len(pivots), 1 if successive else size))
        # Choose lists adaptively after fixing the set but use the same list for
        # every occurrence at each (axis, pivot), counting only nonidentity hits.
        lists = {key: {u for u, _ in count.most_common(3)} for key, count in freq.items()}
        mass = F(0)
        hits = Counter()
        for chord, key, u, denominator, size in data:
            if u in lists[key]:
                mass += F(1, denominator*size)
                hits[chord, key] += 1
        unweighted, low, high = F(0), F(0), F(0)
        for chord, first in base.items():
            pivots = first if restricted else full[chord]
            line = axis(*chord)
            counts = [hits[chord, (line, p)] for p in pivots]
            total = F(sum(counts), len(pivots))
            small = F(sum(d for d in counts if d < 3), len(pivots))
            unweighted += total
            low += small
            high += total-small
            assert small <= min(2, len(first))
            assert total <= len(first)
        assert unweighted == sum(F(1, count) for _, key, u, count, _ in data if u in lists[key])
        if successive:
            assert unweighted == mass
        else:
            assert mass*mass <= unweighted*sum(1 for _ in circles(grid, grid))
        print("next, restricted pivot", successive, restricted,
              "pivot charts, nonidentity comparisons", len(represented), len(data))
        print("three-entry hit probability, low and high expected counts", mass/arms, low, high)


def reduce3(w):
    return tuple((x.numerator*pow(x.denominator, -1, 3)) % 3 for x in w)


def test_inert_place():
    # Divide the whole integer square by 3. At the inert prime over 3 the
    # indicated pins have absolute value <= 1 and each target has value 3.
    grid = list(product(range(10), repeat=2))
    pins = [x for x in grid if not any(t % 3 for t in x)]
    targets = [y for y in grid if y not in pins]
    full, arcs, _ = collect(pins, targets, 3)
    cells = defaultdict(set)
    Q0, Qplus, pairs = set(), set(), set()
    for (y, z), first in arcs.items():
        for x in first:
            u = turn(x, y, z)
            cells[reduce3(u)].add(u)
            for pivot in full[y, z]:
                if pivot == x:
                    continue
                v = turn(pivot, y, z)
                q = quotient(u, v)
                assert u != v and reduce3(q) == (1, 0) and reduce3(u) == reduce3(v)
                assert mul(sub(u, v), sub(y, pivot)) == mul(sub(x, pivot), sub(u, (1, 0)))
                Qplus.add(q)
                if pivot in first:
                    Q0.add(q)
                    pairs.add((u, v))
    assert pairs and Q0 <= Qplus
    close = sum(len(group)*(len(group)-1) for group in cells.values())
    assert len(pairs) <= close
    print("inert place pins, targets, arcs, ordered chords", len(pins), len(targets),
          sum(map(len, arcs.values())), len(arcs))
    print("cell sizes, close pairs, witnessed pairs", sorted(map(len, cells.values())), close, len(pairs))
    print("distinct quotients with restricted and full pivots", len(Q0), len(Qplus))


def test_exponents():
    for step, exponents in ((F(1), (F(4, 3), F(5, 4), F(3, 2))),
                            (F(0), (F(2), F(11, 6), F(2)))):
        R = 2-step
        a, b, c = exponents
        assert 3*a-step-3*R == 0 and 3*b-step-11*R/4 == 0
        assert 2*c-step-2*R == 0 and max(a, b) <= c
        assert 4*max(exponents)-2*R-9-step < 0
    # Powers of n,k,s,t in (11), using m^2 >= (s/n) R^3.
    R = (1, 2, 3, -4)
    m = tuple(F(3*r+a, 2) for r, a in zip(R, (-1, 0, 1, 0), strict=True))
    assert m == (1, 3, 5, -6)
    assert F(2, 3)+F(1, 3) == 1 and 2*F(1, 3) == F(2, 3)
    print("powers of n,k,s,t for the rotation lower bound", tuple(map(int, m)))


if __name__ == "__main__":
    test_sample()
    test_inert_place()
    test_exponents()
