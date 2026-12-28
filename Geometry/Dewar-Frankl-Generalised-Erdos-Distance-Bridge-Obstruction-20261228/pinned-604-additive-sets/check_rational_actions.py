"""Finite checks for rational-actions.md. Python 3.10+, standard library."""

from collections import defaultdict
from fractions import Fraction as F
from itertools import combinations, permutations, product


def multiply(a, b):
    out = defaultdict(int)
    for i, x in a.items():
        for j, y in b.items():
            out[i+j] += x*y
    return {i: x for i, x in out.items() if x}


def height(a, b):
    """Degree of a/b in Q(t), by sparse polynomial Euclidean algorithm."""
    hi = max(max(a), max(b))
    while b:
        d = max(b)
        while a and max(a) >= d:
            r = max(a)-d
            c = F(a[r+d], b[d])
            for i, x in b.items():
                a[r+i] = a.get(r+i, 0)-x*c
                if not a[r+i]:
                    del a[r+i]
        a, b = b, a
    return hi-max(a)


def heights():
    # Sites (t^j-i)/(t^j+i), real transcendental t, and external pin 0.
    exps = (1, 2, 4, 1024, 2048)
    discarded = 0
    for y in exps:
        hits = []
        for x in (None, *exps):
            if x == y:
                continue
            if x is None:
                center, radius = 0, 0
            else:
                center = x
                diff = {x: 1, y: -1}
                den = multiply({2*x: 1, 0: 1}, {2*y: 1, 0: 1})
                radius = height(multiply(diff, diff), den)
                assert radius == 2*(x+y)
            if y > 1000*max(center, radius):
                hits.append(x)
            elif y > 1000*center:
                assert y <= 1000*radius and radius <= 3*y
        assert hits == [None]
        discarded += len(hits)
    print("curve heights", exps, "unique discarded arms", discarded)


def linear_system():
    # The square grid has collisions giving the linear equations of section 5.
    p = 1009
    i = next(a for a in range(p) if (a*a+1) % p == 0)
    points = list(product(range(4), repeat=2))
    w = [(a+i*b) % p for a, b in points]
    v = [(a-i*b) % p for a, b in points]
    assert len(set(w)) == len(set(v)) == len(w)
    pivots = {}
    count = 0
    for x, (a, b) in enumerate(points):
        groups = defaultdict(list)
        for y, (c, d) in enumerate(points):
            groups[(c-a)**2+(d-b)**2].append(y)
        for g in groups.values():
            for y, z in combinations(g, 2):
                row = [0]*len(w)
                row[y], row[z], row[x] = w[y]-w[x], w[x]-w[z], w[z]-w[y]
                assert sum(row) == 0 and sum(r*t for r, t in zip(row, v)) % p == 0
                count += 1
                for j in range(len(w)):
                    if row[j] % p == 0:
                        continue
                    if j not in pivots:
                        pivots[j] = [a0*pow(row[j], -1, p) % p for a0 in row]
                        break
                    row = [(a0-row[j]*b0) % p for a0, b0 in zip(row, pivots[j])]
    assert len(pivots) == len(w)-2
    print("grid rows", count, "rank modulo", p, len(pivots))


def orbits(generators):
    unseen = set(range(len(generators[0])))
    while unseen:
        todo = [unseen.pop()]
        size = 0
        while todo:
            x = todo.pop()
            size += 1
            for g in generators:
                if g[x] in unseen:
                    unseen.remove(g[x])
                    todo.append(g[x])
        yield size


def branch_cost():
    tested = 0
    for m in range(1, 6):
        ram = {g: m-len(list(orbits([g]))) for g in permutations(range(m))}
        for g, h in product(ram, repeat=2):
            sizes = list(orbits([g, h]))
            assert sum(s-1 for s in sizes) <= ram[g]+ram[h]
            assert sum(s for s in sizes if s > 1) <= 2*(ram[g]+ram[h])
            tested += 1
    r = F(1, 16)
    assert r/(1-r)**2 < F(1, 4)
    assert 2*(F(9, 10)-F(5, 100)) > 1
    print("monodromy pairs", tested, "Koebe growth at 1/16", r/(1-r)**2)


def partition(values):
    left = [j for j, x in enumerate(values) if x]
    record = []
    while left:
        # First minimal vanishing subsum containing left[0].
        part = next((left[0], *s) for k in range(1, len(left))
                    for s in combinations(left[1:], k)
                    if values[left[0]] + sum(values[j] for j in s) == 0)
        record.append(tuple((j, values[j]/values[part[0]]) for j in part))
        left = [j for j in left if j not in part]
    return tuple(record)


def sparse_tests():
    sites = [(F(2)**a/F(5)**c, F(3)**b/F(5)**c)
             for a, b, c in product(range(-1, 2), range(-1, 2), range(2))]
    # Add the reflection and its axis, with first component zero on the axis.
    # Zero can also be represented by a cancelling pair of nonzero terms.
    sites += [(-x, y) for x, y in sites] + sorted({(F(0), y) for _, y in sites})
    assert len(set(sites)) == len(sites)
    def dist(x, y):
        return sum((a-b)**2 for a, b in zip(x, y))
    radii = {(x, y): dist(x, y) for x, y in product(sites, repeat=2)}
    covers = defaultdict(set)
    for x, y, z in product(sites, repeat=3):
        if radii[x, y] != radii[x, z]:
            continue
        terms = [term for a, b, c in zip(x, y, z)
                 for term in (b*b, -c*c, -2*a*b, 2*a*c)]
        covers[(x[0] == 0, y[0] == 0, z[0] == 0, partition(terms))].add((x, y, z))
    exchanges = 0
    for tuples in covers.values():
        assert len(tuples) <= 3*len(sites)**2
        for x, y, z in tuples:
            xs = [u for u in sites if (u, y, z) in tuples and u != x]
            ys = [v for v in sites if (x, v, z) in tuples and v != y]
            for u, v in product(xs, ys):
                assert (u, v, z) in tuples
                exchanges += 1
    assert exchanges
    print("sparse ratios", len(sites), "triples", sum(map(len, covers.values())),
          "classes", len(covers), "nontrivial exchanges", exchanges)


def finite_fibers():
    # Curve t -> (t^2, (t+1)^2) with two further free coordinates.
    p = 11
    curve = sorted({(t*t % p, (t+1)**2 % p) for t in range(p)})
    colored = defaultdict(set)
    for a, b in curve:
        index_a = [d for c, d in curve if c == a].index(b)
        index_b = [c for c, d in curve if d == b].index(a)
        for u, v in product(range(3), repeat=2):
            colored[index_a, index_b].add(((a, u), (b, v)))
    def misses(edges):
        return sum((a1, b1) not in edges for a, b in edges
                   for a1, d in edges if d == b for c, b1 in edges if c == a)
    assert all(misses(edges) == 0 for edges in colored.values())
    uncolored = misses(set.union(*colored.values()))
    assert uncolored > 0
    print("finite fibers", len(colored), "colors, uncolored exchange failures", uncolored)


def elliptic():
    # E: y^2=x^3-x over F_43. The field map here is the identity.
    p = 43
    points = [None] + [(x, y) for x, y in product(range(p), repeat=2)
                       if (y*y-x**3+x) % p == 0]
    def add(u, v):
        if u is None or v is None:
            return u or v
        x, y = u
        a, b = v
        if x == a and (y+b) % p == 0:
            return None
        if x == a:
            s = (3*x*x-1)*pow(2*y, -1, p) % p
        else:
            s = (y-b)*pow(x-a, -1, p) % p
        z = (s*s-x-a) % p
        return z, (s*(x-z)-y) % p
    def mult(m, u):
        v = None
        for _ in range(m):
            v = add(v, u)
        return v
    def theta(u):
        return u[0] if u is not None else None
    for u in points:
        assert mult(len(points), u) is None
    cycles = defaultdict(int)
    for m in range(2, 24):
        for x in set(map(theta, points)):
            fiber = [u for u in points if theta(u) == x]
            if theta(mult(m, fiber[0])) != x:
                continue
            assert all(mult(m, u) in fiber for u in fiber)
            u = fiber[0]
            cycle = 1 if mult(m, u) == u else 2
            assert mult(m**cycle, u) == u
            cycles[cycle] += 1
    assert cycles[1] and cycles[2]
    print("elliptic points", len(points), "lift cycles", sorted(cycles.items()))


if __name__ == "__main__":
    heights()
    linear_system()
    branch_cost()
    sparse_tests()
    finite_fibers()
    elliptic()
