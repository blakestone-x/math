"""Exact diagnostics for chord-triangles.md. Run with assertions enabled."""

from collections import Counter, defaultdict
from fractions import Fraction as F
from functools import cmp_to_key
from itertools import permutations, product
from math import gcd

if not __debug__:
    raise SystemExit("Enable assertions")


def sub(p, q):
    return p[0]-q[0], p[1]-q[1]


def norm(p):
    return p[0]**2+p[1]**2


def bisector(y, z):
    u, v = sub(z, y)
    a, b, c = 2*u, 2*v, norm(z)-norm(y)
    g = gcd(a, b, c) * (1 if a > 0 or (a == 0 and b > 0) else -1)
    return a//g, b//g, c//g


def contains(line, x):
    a, b, c = line
    return a*x[0]+b*x[1] == c


def reduced(a, b, d):
    assert d > 0 and a*a+b*b == d*d
    g = gcd(a, b, d)
    return a//g, b//g, d//g


def phase(p):
    x, y = p
    return reduced(x*x-y*y, 2*x*y, norm(p))


def axis(line):
    a, b, _ = line
    return phase((-b, a))


def conjugate(t):
    return t[0], -t[1], t[2]


def multiply(t, s):
    a, b, c = t
    u, v, w = s
    return reduced(a*u-b*v, a*v+b*u, c*w)


def reflect(t, p):
    a, b, d = t
    x, y = p
    assert (a*x+b*y) % d == (b*x-a*y) % d == 0
    return (a*x+b*y)//d, (b*x-a*y)//d


def compare(p, q):
    lower_p = p[1] < 0 or (p[1] == 0 and p[0] < 0)
    lower_q = q[1] < 0 or (q[1] == 0 and q[0] < 0)
    if lower_p != lower_q:
        return 1 if lower_p else -1
    return q[0]*p[1]-q[1]*p[0]


def triangles(name, X, Y, select):
    circles = defaultdict(list)
    for x, y in product(X, Y):
        if x != y and select(x, y):
            circles[x, norm(sub(y, x))].append(y)
    counts, largest = Counter(), Counter()
    for (x, _), points in circles.items():
        points.sort(key=cmp_to_key(lambda p, q: compare(sub(p, x), sub(q, x))))
        k = len(points)
        for j in range(1, k//4+1):
            incidence = Counter()
            for i, y in enumerate(points):
                reps = set()
                for d, e in product(range(j, 2*j), repeat=2):
                    z, w = points[(i+d) % k], points[(i+d+e) % k]
                    assert len({y, z, w}) == 3
                    edges = ((y, z), (z, w), (y, w))
                    a, b, c = tuple(axis(bisector(*edge)) for edge in edges)
                    assert reflect(a, sub(y, x)) == sub(z, x)
                    assert reflect(b, sub(z, x)) == sub(w, x)
                    assert reflect(c, sub(w, x)) == sub(y, x)
                    result = multiply(multiply(a, conjugate(b)), c)
                    assert result == phase(sub(y, x))
                    assert (a, b, c) not in reps
                    reps.add((a, b, c))
                    incidence.update(edges)
                    counts[j] += 1
                assert len(reps) == j*j
            assert sum(incidence.values()) == 3*j*j*k
            assert max(incidence.values()) == 2*j
            largest[j] = max(largest[j], max(incidence.values()))
    assert counts
    print(name, "triangles by j", dict(sorted(counts.items())),
          "maximum uses", dict(sorted(largest.items())))


def directions(blocks):
    by_norm = []
    pin_directions = set()
    for block in blocks:
        differences = {sub(x, y) for x, y in product(block, repeat=2)}
        for u in differences - {(0, 0)}:
            pin_directions.add(phase(u))
        table = defaultdict(list)
        for u in differences:
            table[norm(u)].append(u)
        by_norm.append(table)
        energy = sum(len(pts)**2 for pts in table.values())
        # Check the perpendicular-difference count preceding (11).
        ds = {sub(x, y) for x, y in product(differences, repeat=2)}
        ds.discard((0, 0))
        upper = len(differences) + len(ds)
        upper += sum(a*c+b*d == 0 for (a, b), (c, d) in product(ds, repeat=2))
        assert energy <= upper
    reflection_directions = set()
    for g, h in product(by_norm, repeat=2):
        pairs = 0
        for radius in (g.keys() & h.keys()) - {0}:
            for (a, b), (u, v) in product(g[radius], h[radius]):
                direction = reduced(a*u-b*v, a*v+b*u, radius)
                assert reflect(direction, (a, b)) == (u, v)
                reflection_directions.add(direction)
                pairs += 1
        assert pairs*pairs <= (sum(len(w)**2 for w in g.values()) *
                               sum(len(w)**2 for w in h.values()))
    return pin_directions, reflection_directions


def partition(name, points, color):
    groups = defaultdict(list)
    for x in points:
        groups[color(x)].append(x)
    pin_dirs, base_dirs = directions(list(groups.values()))
    pairs = defaultdict(list)
    for y, z in permutations(points, 2):
        pairs[bisector(y, z)].append((y, z))
    repeated_pin, repeated_base, singletons = 0, 0, 0
    lam2 = 1
    for line, bases in pairs.items():
        pins = [x for x in points if contains(line, x)]
        if not pins:
            continue
        pm = Counter(map(color, pins))
        bm = Counter((color(y), color(z)) for y, z in bases)
        r = sum(a == 1 for a in pm.values())
        b = sum(a == 1 for a in bm.values())
        lam2 = max(lam2, min(r*r, b))
        good = []
        for x, (y, z) in product(pins, bases):
            assert norm(sub(y, x)) == norm(sub(z, x))
            if pm[color(x)] > 1:
                repeated_pin += 1
                assert axis(line) in pin_dirs
            if bm[color(y), color(z)] > 1:
                repeated_base += 1
                assert axis(line) in base_dirs
            if pm[color(x)] == bm[color(y), color(z)] == 1:
                good.append((x, y, z))
        assert len(good) == r*b
        assert all(t <= r for t in Counter((y, z) for x, y, z in good).values())
        assert len({(y, z) for x, y, z in good}) <= b
        singletons += len(good)
    assert lam2 <= len(groups)**2
    print(name, "pieces", len(groups), "pin/base repetition counts",
          repeated_pin, repeated_base, "both singleton", singletons,
          "Lambda^2", lam2)


def exponents():
    # Cost powers in the two directional sums and the union estimate.
    assert max(11, 6+8)+1+2 == 17
    assert 8+F(17+1-50, 2) == -8
    assert 12+F(9+2-50, 2) < -6
    assert 53*50 <= 2700 and 2*2700+1+2 == 5403
    assert 3-6 == -3 and F(9, 2700) < 1
    for k in range(3, 31):
        old = F(1, 2)+F(1, 3*(k-2))
        new = 1+F(2, 3*(k-2))
        assert new/2 == old
    print("direction counts, projection exponents and bridge thresholds passed")


if __name__ == "__main__":
    grid = list(product(range(8), repeat=2))
    ring = [(x, y) for x, y in product(range(-65, 66), repeat=2)
            if x*x+y*y == 65**2]
    triangles("grid", grid, grid, lambda x, y: True)
    triangles("masked grid", grid, grid,
              lambda x, y: (x[0]+2*x[1]+3*y[0]-y[1]) % 5 != 0)
    triangles("ring", [(0, 0)], ring, lambda x, y: True)
    partition("strips", grid, lambda x: x[0]//2)
    partition("tiles", grid, lambda x: (x[0]//2, x[1]//2))
    partition("residues", grid, lambda x: (2*x[0]+x[1]) % 7)
    exponents()
