"""Exact short reflection instructions on a labeled lattice and sparse pins."""

from collections import Counter, defaultdict
from fractions import Fraction as Q
from functools import cmp_to_key
from itertools import combinations, product
from random import Random


def add(a, b):
    return a[0] + b[0], a[1] + b[1]


def sub(a, b):
    return a[0] - b[0], a[1] - b[1]


def dot(a, b):
    return a[0] * b[0] + a[1] * b[1]


def det(a, b):
    return a[0] * b[1] - a[1] * b[0]


def norm(a):
    return dot(a, a)


def scale(t, a):
    return t * a[0], t * a[1]


def compare(a, b):
    def half(p):
        return int(p[1] < 0 or (p[1] == 0 and p[0] < 0))

    return half(a) - half(b) if half(a) != half(b) else -det(a, b)


def reflect(x, a, b):
    v = sub(b, a)
    d = sub(x, a)
    return add(a, sub(scale(Q(2 * dot(d, v), norm(v)), v), d))


def line(inputs):
    # No coordinates of the three circle targets are used.
    x, *ends = inputs

    def composite(p):
        for u in ends:
            p = reflect(p, x, u)
        return p

    assert composite(x) == x
    u, v = [sub(composite(add(x, e)), x) for e in ((1, 0), (0, 1))]
    assert det(u, v) == -1 and norm(u) == norm(v) == 1 and dot(u, v) == 0
    normal = (u[0] - 1, v[0])
    if normal == (0, 0):
        normal = (u[1], v[1] - 1)
    assert normal != (0, 0)
    return normal, dot(normal, x)


def meet(A, B):
    a, r = A
    b, s = B
    d = det(a, b)
    return Q(r * b[1] - s * a[1], d), Q(a[0] * s - b[0] * r, d)


def bis(a, b):
    return scale(2, sub(b, a)), norm(b) - norm(a)


def test(h, size, seed, collinear=False):
    P = [(3 * x + 4 * y + 1, -4 * x + 3 * y - 2)
         for x, y in product(range(h), repeat=2)]
    X = P[:h] if collinear else Random(seed).sample(P, size)
    n = len(P)
    axes = defaultdict(list)
    circles = {}
    for x in X:
        C = defaultdict(list)
        for y in P:
            if x != y:
                C[norm(sub(y, x))].append(y)
        for group in C.values():
            for y, z in combinations(group, 2):
                axes[y, z].append(x)
                axes[z, y].append(x)
        circles[x] = C
    lines = defaultdict(list)
    recovered = {}
    checked = 0
    for x in X:
        for group in circles[x].values():
            if len(group) < 3:
                continue
            group = sorted(group, key=cmp_to_key(lambda a, b: compare(sub(a, x), sub(b, x))))
            for i, y in enumerate(group):
                z, w = group[(i + 1) % len(group)], group[(i + 2) % len(group)]
                pairs = [(y, z), (z, w), (w, y)]
                if not all(len(axes[pair]) >= 2 for pair in pairs):
                    continue
                pins = [x] + [next(q for q in axes[pair] if x != q) for pair in pairs]
                for (a, b), p in zip(pairs, pins[1:]):
                    assert reflect(a, x, p) == b
                A = line(pins)
                checked += 1
                assert dot(A[0], y) == A[1]
                if lines[y] and det(A[0], lines[y][0][0][0]):
                    B, other = lines[y][0]
                    value = meet(B, A)
                    assert value == y
                    recovered[y] = value, set(other + pins)
                lines[y].append((A, pins))


    assert all(w <= set(X) and len(w) <= 8 for _, w in recovered.values())
    direct = len(recovered)
    initial = dict(recovered)
    for x in P:
        if x in initial:
            continue
        groups = defaultdict(list)
        for y in initial:
            groups[norm(sub(x, y))].append(y)
        for g in groups.values():
            if len(g) >= 3:
                (a, s), (b, t), (c, u) = (initial[y] for y in g[:3])
                p = meet(bis(a, b), bis(b, c))
                assert p == x and len(s | t | u) <= 24
                recovered[x] = p, s | t | u
                break

    # Separate count on precisely the circles used above, on all targets.
    # Retain for the line count just the arms giving at most one line per site.
    charges, pairs, arms, touched = Counter(), Counter(), Counter(), set()
    for x in X:
        for r, group in circles[x].items():
            if len(group) < 3:
                continue
            g = sorted(group, key=cmp_to_key(lambda a, b: compare(sub(a, x), sub(b, x))))
            for i, y in enumerate(g):
                z, w = g[(i + 1) % len(g)], g[(i + 2) % len(g)]
                bad = next((pair for pair in ((y, z), (z, w), (y, w))
                            if len(axes[pair]) == 1), None)
                if bad:
                    charges[bad] += 1
                    continue
                if y in initial:
                    continue
                A = lines[y][0][0]
                assert dot(A[0], x) == A[1]
                normal, t = A
                d = normal[0] or normal[1]
                key = tuple(Q(value, d) for value in (*normal, t))
                arms[x, key] += 1
                touched.add((key, y))
    assert max(charges.values(), default=0) <= 3
    for A, _ in touched:
        if A not in pairs:
            pairs[A] = sum(dot(A[:2], x) == A[2] for x in X)
    heavy = sum(v for (_, A), v in arms.items() if pairs[A] >= 2)
    assert heavy ** 2 <= 4 * len(touched) * len(X) * sum(map(len, circles.values()))
    assert len(touched) <= n - direct
    print("sites", n, "pins", len(X), "collinear", collinear, "triangles", checked,
          "direct", direct, "total", len(recovered), "arcs charged", len(charges),
          "heavy arms", heavy)
    return direct, len(recovered)


if __name__ == "__main__":
    assert test(7, 9, 604) == (13, 27)
    assert test(7, 13, 604) == (36, 49)
    test(7, 20, 604)
    test(8, 30, 604)
    test(9, 60, 123)
    assert test(7, 7, 604, True) == (0, 0)
