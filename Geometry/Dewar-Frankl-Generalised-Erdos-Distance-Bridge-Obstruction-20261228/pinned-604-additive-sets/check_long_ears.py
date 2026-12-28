"""Small exact checks for long-ears.md. Python 3.10+, standard library."""

from collections import Counter
from fractions import Fraction as F
from itertools import permutations, product
from math import prod

P = tuple(product(range(3), range(2)))
n = len(P)
pairs = tuple(product(P, repeat=2))
q = len(pairs)


def dist(x, y):
    return sum((a-b)**2 for a, b in zip(x, y))


K = Counter((x, dist(x, y)) for x, y in permutations(P, 2))


def weight(x, y):
    # Use D=1 on this small set so many comparisons change mass.
    d = dist(x, y)
    return F(1, max(1, K[x, d], K[y, d]))


def entry(i, j):
    x, a = i
    y, b = j
    return weight(x, y)*weight(a, b) if dist(x, y) == dist(a, b) > 0 else F(0)


matrix = [[(j, entry(x, y)) for j, y in enumerate(pairs) if entry(x, y)]
          for x in pairs]
assert all(sum(w for _, w in row) <= n for row in matrix)


def advance(v):
    return [sum((w*v[j] for j, w in row), F(0)) for row in matrix]


def add(v, w):
    return [a+b for a, b in zip(v, w)]


def inner(v, w):
    return sum(a*b for a, b in zip(v, w))


def energy(k, cycle, injective):
    pool = permutations(P, k) if injective else product(P, repeat=k)
    records = Counter()
    for path in pool:
        edges = list(zip(path, path[1:]))
        if cycle:
            edges.append((path[-1], path[0]))
        lengths = tuple(dist(x, y) for x, y in edges)
        if 0 in lengths:
            continue

        record = (path[0], None if cycle else path[-1], lengths)
        records[record] += prod(weight(x, y) for x, y in edges)
    return sum(z*z for z in records.values())


def vector(a):
    return [entry((a, a), y) for y in pairs]


for k in range(3, 6):
    for cycle in (False, True):
        inputs = ([vector(a) for a in P] if cycle else
                  [[F(x == y) for x, y in pairs]])
        steps = k-2 if cycle else k-1
        total = F(0)
        for v in inputs:
            out = v
            for _ in range(steps):
                out = advance(out)
            total += inner(v, out)
        direct = energy(k, cycle, False)
        restricted = energy(k, cycle, True)
        assert total == direct >= restricted > 0
        print(k, "cycle" if cycle else "path", "weighted squares",
              restricted, "on injections,", total, "on walks")


def split(v, cap):
    order = sorted(range(q), key=lambda i: -v[i])
    keep = set(order[:cap])
    g = [v[i] if i in keep else F(0) for i in range(q)]
    b = [v[i]-g[i] for i in range(q)]
    assert (cap+1)*inner(b, b) <= sum((i+1)*v[r]**2
                                      for i, r in enumerate(order)) <= sum(v)**2
    return g, b


tests = 0
for v in (vector(P[0]), vector(P[2]), list(map(F, range(q)))):
    for cap in (2, 5, 15, 27):
        full = v
        g, errors = split(v, cap)
        for j in range(8):
            full = advance(full)
            g, lost = split(advance(g), cap)
            errors = add(advance(errors), lost)
            assert full == add(g, errors)
            tests += 1
print(tests, "successive truncations with all previous errors propagated")


# For each ordered pair of different matching lines from the grid,
# recover the direct motion by its images on the two points.
def diff(p, q):
    return p[0]-q[0], p[1]-q[1]


def multiply(x, y):
    return x[0]*y[0]-x[1]*y[1], x[0]*y[1]+x[1]*y[0]


motions = set()
for i, (x, a) in enumerate(pairs):
    for j, _ in matrix[i]:
        y, b = pairs[j]
        # (v-a)(y-x) = (b-a)(u-x) in Gaussian integers.
        motions.add(tuple(h for h, (u, v) in enumerate(pairs)
                          if multiply(diff(v, a), diff(y, x))
                          == multiply(diff(b, a), diff(u, x))))

selected = tuple(i for i, (x, y) in enumerate(pairs) if x == y or i in (1, 8, 15, 22))
for t in (1, 2, 4):
    p = F(1, t)
    points = {m for m in motions if t <= len(set(m).intersection(selected)) < 2*t}
    total = sum(map(len, points))
    assert total > 0
    mean = F(0)
    for bits in product((0, 1), repeat=len(selected)):
        sub = {i for i, b in zip(selected, bits) if b}
        prob = p**len(sub)*(1-p)**(len(selected)-len(sub))
        mean += prob*sum(len(m) for m in points if sub.intersection(m))
    assert total >= mean >= (1-(1-p)**t)*total
    print("t", t, "incidences", total, "mean after selection", mean)
