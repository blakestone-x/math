"""Exact finite checks for rich-motions.md. No asymptotic claim is tested."""

from collections import Counter
from fractions import Fraction as F
from itertools import product


def turn(z, k):
    x, y = z
    return ((x, y), (-y, x), (-x, -y), (y, -x))[k % 4]


def plus(x, y):
    return x[0] + y[0], x[1] + y[1]


def minus(x, y):
    return x[0] - y[0], x[1] - y[1]


# (k, sign, z) applies reflection in the x-axis for sign=-1,
# rotates by k quarter turns, then translates by z.
def linear(g, x):
    return turn((x[0], g[1] * x[1]), g[0])


def apply(g, x):
    return plus(linear(g, x), g[2])


def compose(g, h):
    return ((g[0] + g[1] * h[0]) % 4, g[1] * h[1], apply(g, h[2]))


def inverse(g):
    h = ((-g[1] * g[0]) % 4, g[1], (0, 0))
    return h[0], h[1], minus((0, 0), linear(h, g[2]))


def test_walks():
    cases = 0
    for m, n in ((2, 3), (3, 3), (3, 4), (4, 3)):
        for mask in range(1, 1 << (m*n)):
            rows = [(mask >> (i*n)) & ((1 << n)-1) for i in range(m)]
            common = [[(x & y).bit_count() for y in rows] for x in rows]
            edges = sum(x.bit_count() for x in rows)
            den = m*n
            bad = [[256*c*den**3 < edges**3*n for c in row]
                   for row in common]
            for j in range(n):
                v = [i for i in range(m) if rows[i] & (1 << j)]
                z = sum(bad[i][h] for i in v for h in v)
                if 2*edges*len(v)*n - 64*z*n*n >= edges**2:
                    break
            else:
                raise AssertionError("no neighborhood")
            core = [i for i in v if 4*sum(bad[i][h] for h in v) <= len(v)]
            assert 4*n*len(core) >= edges
            for i, k in product(core, repeat=2):
                count = sum(common[i][j]*common[k][j] for j in v)
                assert count * 4 * 256**2 * den**7 >= edges**7 * m * n**2
            cases += 1
    return cases


def test_actions():
    points = set(product(range(-2, 3), repeat=2)) - {(-2, -2), (2, 0)}
    acts = 0
    for sign in (1, -1):
        group = [(k, sign, v) for k in (0, 1) for v in ((0, 0), (1, 0), (0, 1))]
        rho = lambda g: sum(apply(g, x) in points for x in points)
        h = len(group)
        assert h*h * min(map(rho, group))**2 <= len(points)*sum(
            rho(compose(inverse(g), t)) for g, t in product(group, repeat=2))
        for g, t in product(group, repeat=2):
            for x in points:
                assert apply(compose(g, t), x) == apply(g, apply(t, x))
                assert apply(inverse(g), apply(g, x)) == x
        z = {(g, t): compose(inverse(g), t) for g, t in product(group, repeat=2)}
        k = F(len(set(z.values())), h)
        reps = Counter(compose(g, inverse(t)) for g, t in product(group, repeat=2))
        assert sum(c*c for c in reps.values()) == sum(
            c*c for c in Counter(z.values()).values())
        a = {u for u in reps if 2*k*reps[u] >= h}
        assert sum(reps[u] for u in a)*2*k >= h*h
        assert max(sum(compose(u, g) in group for u in a) for g in group)*2*k >= h
        for g in group:
            seen = set()
            for t, x, u, y in product(group, repeat=4):
                labels = z[g, t], z[x, t], z[x, u], z[y, u]
                assert labels not in seen
                seen.add(labels)
                val = compose(compose(labels[0], inverse(labels[1])),
                              compose(labels[2], inverse(labels[3])))
                assert val == z[g, y]
                acts += 1
        v = (1, sign, (0, 0))
        shifts = [(1, sign, t) for t in ((0, 0), (1, 0), (-1, 1))]
        for x in points:
            seen = set()
            for t, y, u, w in product(shifts, points, shifts, points):
                p = apply(t, x), apply(t, y), apply(u, y), apply(u, w)
                if not set(p) <= points:
                    continue
                assert p not in seen
                seen.add(p)
                assert plus(minus(p[0], p[1]), minus(p[2], p[3])) == linear(v, minus(x, w))
                acts += 1
    return acts, a, k, h


def test_translations(a, k, h):
    powers = [{(0, 1, (0, 0))}]
    for j in range(1, 16):
        powers.append({compose(x, y) for x in powers[-1] for y in a})
        assert len(powers[j]) <= 2**j * k**(2*j-1) * h
    comm = {compose(compose(g, t), compose(inverse(g), inverse(t)))
            for g, t in product(a, repeat=2)}
    assert comm <= powers[4] and len(comm) > 1
    assert all(g[:2] == (0, 1) for g in comm)
    t = {g[2] for g in powers[6] if g[:2] == (0, 1)}
    angles = {g[0] for g in a}
    assert len(angles) <= len(t)
    assert len(a) <= len(angles)*len(t)
    assert {turn(g[2], u) for g in comm for u in angles} <= t
    energy = 0
    for u in angles:
        sums = Counter(plus(x, turn(y, u)) for x, y in product(t, repeat=2))
        assert all((0, 1, z) in powers[14] for z in sums)
        assert len(sums)*len(angles) <= len(powers[15])
        eu = sum(c*c for c in sums.values())
        assert eu*len(sums) >= len(t)**4
        energy += eu-len(t)**2
    diffs = Counter(minus(x, y) for x, y in product(t, repeat=2) if x != y)
    lengths = Counter()
    for (x, y), count in diffs.items():
        lengths[x*x + y*y] += count
    q = sum(c*c for c in lengths.values())
    assert energy <= q
    return len(angles), len(t), energy, q


def test_rich_sums():
    """Compare exact sum multiplicities, motion matches and dyadic mass."""
    from math import ceil
    tests = 0
    heavy = 0
    for side in range(4, 10):
        cells = set(product(range(side), repeat=2))
        for t in (cells, cells - {(0, 0), (side - 1, side - 1)}):
            size = len(t)
            counts = [Counter(plus(x, turn(y, a)) for x, y in product(t, repeat=2))
                      for a in range(4)]
            b = F(max(map(len, counts)), size)
            if size < 4*b:
                assert len(counts) <= size
                continue
            k = ceil(size/(2*b))
            assert k >= 2
            motions = {}
            for a, sums in enumerate(counts):
                assert 2*sum(w for w in sums.values() if w >= k) >= size**2
                for z, val in sums.items():
                    if val >= k:
                        g = (a+2) % 4, 1, z
                        assert g not in motions
                        assert sum(apply(g, y) in t for y in t) == val
                        motions[g] = val
            mass = sum(motions.values())
            assert 2*mass >= len(counts)*size**2
            dyadic = 0
            threshold = k
            while threshold <= size:
                dyadic += 2*threshold*sum(val >= threshold for val in motions.values())
                threshold *= 2
            assert mass <= dyadic
            tests += 1
            heavy += len(motions)
    assert tests > 0
    return tests, heavy


def test_attachments():
    from itertools import combinations, permutations
    points = [(0, 0), (1, 0), (2, 0), (0, 1), (1, 1), (2, 1), (0, 2), (1, 2)]
    n = len(points)
    radius = lambda i, j: sum(a*a for a in minus(points[i], points[j]))
    wt = lambda i, j: 1 if (i+j) % 3 else 2*(i < j)
    degrees = []
    for i in range(n):
        row = Counter()
        for j in range(n):
            if i != j:
                row[radius(i, j)] += wt(i, j)
        degrees.append(row)
    d = {(i, j): sum(v * degrees[j][r] for r, v in degrees[i].items())
         for i, j in product(range(n), repeat=2)}
    cases = 0
    for w, attached in ((1, (0, 0, 0)), (3, (0, 0, 0)), (3, (0, 1, 1)), (3, (0, 1, 2))):
        core = {}
        records = Counter()
        for c in permutations(range(n), w):
            label = tuple(radius(i, j) for i, j in combinations(c, 2))
            core.setdefault(label, []).append(c)
            for leaves in permutations(sorted(set(range(n)) - set(c)), 3):
                mass = 1
                record = label
                for v, leaf in zip(attached, leaves):
                    mass *= wt(c[v], leaf)
                    record += (radius(c[v], leaf),)
                records[record] += mass
        multiplicity = max(max(Counter(c[i] for c in copies).values())
                           for copies in core.values() for i in attached)
        exact = sum(x*x for x in records.values())
        comparison = 0
        for copies in core.values():
            for c, cp in product(copies, repeat=2):
                f, g, h = [d[c[i], cp[i]] for i in attached]
                assert 3*f*g*h <= f**3+g**3+h**3
                comparison += f*g*h
        assert exact <= comparison <= multiplicity*n**(w-1)*sum(v**3 for v in d.values())
        assert sum(records.values())**2 <= exact*sum(bool(x) for x in records.values())
        cases += 1
    return cases


def test_margins():
    cases = 0
    for j in range(1, 151):
        b = F(j, 100)
        for denom in (2, 4, 10, 100, 10000):
            eps = F(1, denom)
            xi = min(eps/21, F(1, 101))
            r = F(3, 2) + b - eps/2
            assert max((4+5*xi)/3, r-b+xi, (r+3*xi)/2,
                       (5*r-12+xi)/2) < F(3, 2)
            cases += 1
    for denom in (5, 10, 100, 10000):
        eps = F(1, denom)
        b = F(1, 3) - eps/2
        r0 = F(5, 6) - eps/4
        assert F(11, 6) - eps < F(3, 2) + b
        assert F(1, 2) + b < r0 < F(5, 6)
        cases += 1
    return cases


if __name__ == "__main__":
    print("Bipartite graphs checked", test_walks())
    acts, a, k, h = test_actions()
    print("Walk label checks, including reversing maps", acts)
    angles, size, energy, q = test_translations(a, k, h)
    print("Linear parts", angles, "translation vectors", size)
    print("Nontrivial rotated sum collisions", energy, "equal positive lengths", q)
    rich_tests, heavy = test_rich_sums()
    print("Rich sum tests", rich_tests, "motion multiplicities verified", heavy)
    print("Attachment patterns", test_attachments())
    print("Rational exponent checks", test_margins())
    print("All finite checks passed.")
