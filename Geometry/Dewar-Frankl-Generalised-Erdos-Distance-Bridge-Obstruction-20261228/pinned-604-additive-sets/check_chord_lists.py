"""Exact finite diagnostics for chord-lists.md, Python 3.10+."""

from collections import Counter, defaultdict
from fractions import Fraction as F
from functools import cmp_to_key
from itertools import permutations, product
from math import gcd, lcm

from check_unit_angles import axis, det, dot, f, ray_order, rotation, sub

if not __debug__:
    raise SystemExit("Run with assertions enabled.")


def parameter(x, y, z):
    (r, s), d = rotation(x, y, z)
    t = f((F(r, d), F(s, d)))
    p, q = t.as_integer_ratio()
    assert 2*(d-r)*(p*p+q*q) == 4*q*q*d
    return t


def chord_map(line, y, z):
    a, b, c = line
    direction = (-b, a)
    intercept = dot(direction, y)
    height = c-dot((a, b), y)
    assert intercept == dot(direction, z) and height and height == dot((a, b), z)-c
    # In the oriented similarity with real coordinate direction . site,
    # the ordinate of y is c - (a,b) . y.
    return F(-1, height), F(intercept, height)


def ratio(x, y, z):
    return F(x-y, x-z)


def check_grid():
    grid = list(product(range(7), repeat=2))
    n = len(grid)
    circles = defaultdict(list)
    for x, y in permutations(grid, 2):
        circles[x, dot(sub(y, x), sub(y, x))].append(y)
    records = {}
    lists = defaultdict(Counter)
    for (x, _), sites in circles.items():
        order = sorted(sites, key=cmp_to_key(
            lambda y, z: ray_order(sub(y, x), sub(z, x))))
        for i, y in enumerate(order):
            for step in range(1, len(order)):
                z = order[(i+step) % len(order)]
                line = axis(y, z)
                u = parameter(x, y, z)
                records[x, y, z] = line, u, len(order), step
                lists[x, line][u] += 1
    k = 6
    top = {key: set(sorted(freq, key=lambda t: (-freq[t], t))[:k])
           for key, freq in lists.items()}
    assert any(len(freq) > k for freq in lists.values())
    assert any(len({tuple(sorted(top[x, l])) for x, l in top if l == line}) > 1
               for _, line in top)

    maps = defaultdict(dict)
    direct = set()
    for (x, y, z), (line, u, _, _) in records.items():
        s, t = chord_map(line, y, z)
        assert maps[line].setdefault((s, t), (y, z)) == (y, z)
        assert u == s*det(line[:2], x)+t
        if u in top[x, line]:
            direct.add((x, y, z))
    via_maps = set()
    for (x, line), chosen in top.items():
        for (s, t), (y, z) in maps[line].items():
            if s*det(line[:2], x)+t in chosen:
                via_maps.add((x, y, z))
    assert via_maps == direct
    print("grid sites, circles, axes, all comparisons", n, len(circles),
          len(maps), len(records))
    print("list size, lists, hits, rich chords (>=4 hits)", k, len(top), len(direct),
          sum(s >= 4 for s in Counter((y, z) for _, y, z in direct).values()))

    # Diagonal choices are excluded from the list. Restore them for mass checks.
    mass = sum(F(1, size) for _, _, size, _ in records.values())
    assert mass+len(circles) == n*(n-1)
    sq_mass = sum(F(1, size**2) for _, _, size, _ in records.values())
    assert sq_mass+sum(F(1, len(sites)) for sites in circles.values()) == len(circles)
    uniform = sum(F(1, records[triple][2]) for triple in direct)
    assert uniform**2 <= len(direct)*len(circles)
    print("uniform hit probability", uniform/(n*(n-1)))
    for j in (1, 2, 3):
        hits = Counter()
        for triple in direct:
            line, _, size, step = records[triple]
            x, y, z = triple
            if size >= 2*j and j <= step < 2*j:
                hits[x, dot(sub(y, x), sub(y, x)), line, step] += 1
        assert max(hits.values()) <= 2
        if j == 1:
            print("consecutive hit probability", F(sum(hits.values()), n*(n-1)))
        print("step window, hits, maximum per pin-radius-axis-step",
              j, sum(hits.values()), max(hits.values()))


def check_templates(U, V):
    A = sorted({F(p, q) for p in range(-U, U+1) for q in range(1, V+1)})
    groups = defaultdict(list)
    t_A = Counter()
    for triple in permutations(A, 3):
        r = ratio(*triple)
        t_A[r] += 1
        groups[r, tuple(x.denominator for x in triple)].append(
            tuple(x.numerator for x in triple))
    branches = Counter()
    peak = 0
    for (r, q), rows in groups.items():
        a, b = r.as_integer_ratio()
        R = max(abs(a), b)
        assert R <= 2*U*V**2
        c = (b-a, -b, a)
        l = tuple(x//gcd(x, y) for x, y in zip(q, c, strict=True))
        L = lcm(*l)
        peak = max(peak, L)
        assert all(lcm(l[i], l[(i+1) % 3]) == L for i in range(3))
        assert l[0]*l[1]*l[2] % L**2 == 0 and L**2 <= V**3
        C = tuple(L*y//x for x, y in zip(q, c, strict=True))
        assert gcd(*C) == 1 and V*max(map(abs, C)) >= R*L
        assert all(dot(C, row) == 0 for row in rows)
        v = tuple(x//gcd(*rows[0]) for x in rows[0])
        W = max(map(abs, v))
        independent = next((p for p in rows if any(
            det((v[i], v[j]), (p[i], p[j])) for i, j in ((0, 1), (0, 2), (1, 2)))), None)
        if independent is not None:
            cross = tuple(det((v[i], v[j]), (independent[i], independent[j]))
                          for i, j in ((1, 2), (2, 0), (0, 1)))
            assert gcd(*cross) and cross in [tuple(sign*gcd(*cross)*x for x in C)
                                              for sign in (-1, 1)]
            # Any two-dimensional projection lies in a square of area 4 U^2.
            # Triangulating all points with the origin uses >= len(rows)-1 faces.
            assert (len(rows)-1)*max(map(abs, C)) <= 8*U*U
            branches["plane"] += 1
            continue
        assert len(rows)*W <= 2*U
        d = tuple(x*y for x, y in zip(c, v, strict=True))
        if W**6 > V:
            branches["large vector"] += 1
        elif 0 in d:
            assert q[d.index(0)] == 1
            branches["zero entry"] += 1
        else:
            assert (d[0]*q[1]+d[1]*q[0])*(d[0]*q[2]+d[2]*q[0]) == d[1]*d[2]*q[0]**2
            branches["factorization"] += 1
    assert len(branches) == 4
    print("numerator and denominator limits, fractions, triples, peak L",
          U, V, len(A), sum(t_A.values()), peak)
    print("ratio-denominator groups", sorted(branches.items()))

    X = (-5, -2, -1, 0, 1, 3, 5)
    t_X = Counter(ratio(*triple) for triple in permutations(X, 3))
    for Y, t_Y in ((A, t_A), (X, t_X)):
        affine = Counter()
        for x, y in permutations(X, 2):
            for a, b in permutations(Y, 2):
                slope = F(a-b, x-y)
                affine[slope, a-slope*x] += 1
        matches = 0
        rich = 0
        for (s, t), pairs in affine.items():
            count = sum(s*x+t in Y for x in X)
            assert count*(count-1) == pairs
            matches += pairs*(count-2)
            if count >= 4:
                rich += count
        assert matches == sum(t_X[r]*t_Y[r] for r in t_X)
        assert 6*rich <= matches
        print("affine grids", len(X), len(Y), "ordered matches, >=4-rich incidences",
              matches, rich)


def check_balanced_orders():
    # A denominator profile where L is larger than every q_i.
    q = 6, 10, 15
    r = ratio(*(F(1, x) for x in q))
    a, b = r.as_integer_ratio()
    c = (b-a, -b, a)
    l = tuple(x//gcd(x, y) for x, y in zip(q, c, strict=True))
    L = lcm(*l)
    C = tuple(L*y//x for x, y in zip(q, c, strict=True))
    assert sum(C) == 0 and gcd(*C) == 1
    assert L > max(q) and L**2 == l[0]*l[1]*l[2]
    print("balanced orders: denominators, ratio, L, normal", q, r, L, C)


def check_exponents():
    for j in (F(0), F(1, 3), F(1)):
        # Powers of N. In the window write j for the exponent of its step size.
        k = 2-j
        m = (3*k-2*j+1)/5
        assert (m+j-2)/3 == 2*k-j-3*m == (j+k-3)/5
        assert k-j-2*m <= 2*k-j-3*m
        assert k/2-j-(j+k-3)/5 == 3*m-3*k/2
        H = F(16, 7)-j
        V = H+j-1
        m = 2-j
        assert 2*H+V-j-3*m == F(-1, 7)
        assert H+4*V/3-j-2*m == 0
        assert 4*H-2*m-9-j < 0
        assert 2*H-18-j < 0
    print("critical height exponents (consecutive, uniform)", F(16, 7), F(9, 7))


if __name__ == "__main__":
    check_grid()
    check_templates(3, 6)
    check_balanced_orders()
    check_exponents()
