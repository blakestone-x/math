"""Exact tests for unit-angles.md. No floating point angle comparisons."""

from collections import Counter, defaultdict
from fractions import Fraction as F
from functools import cmp_to_key
from itertools import combinations, permutations, product
from math import gcd

if not __debug__:
    raise SystemExit("Run with assertions enabled.")


def sub(v, w):
    return tuple(a-b for a, b in zip(v, w, strict=True))


def dot(v, w):
    return sum(a*b for a, b in zip(v, w, strict=True))


def mul(z, w):
    a, b = z
    c, d = w
    return a*c-b*d, a*d+b*c


def det(a, b):
    return a[0]*b[1]-a[1]*b[0]


def det3(a, b, c):
    return a[0]*det(b[1:], c[1:])-b[0]*det(a[1:], c[1:])+c[0]*det(a[1:], b[1:])


def partitions(elements):
    if not elements:
        yield ()
        return
    for partition in partitions(elements[1:]):
        yield ((elements[0],),) + partition
        for i, block in enumerate(partition):
            yield partition[:i]+((elements[0],)+block,)+partition[i+1:]


def check_ranks():
    unit = [(1, 0, 0), (0, 1, 0), (0, 0, 1)]
    exponents = unit+[sub((1, 1, 1), e) for e in unit]
    counts = Counter()
    excluded = Counter()
    total = 0
    for part in partitions(tuple(range(6))):
        if min(map(len, part)) < 2:
            continue
        total += 1
        differences = [sub(exponents[j], exponents[B[0]])
                       for B in part for j in B[1:]]
        minors = [abs(det3(*rows)) for rows in combinations(differences, 3)]
        maximum = max(minors)
        if any(len(B) == 2 and B[0] % 3 != B[1] % 3 for B in part):
            excluded["unequal magnitudes"] += 1
            continue
        if any(len(B) == 3 and len({j % 3 for j in B}) == 3 for B in part):
            excluded["coincident rotations"] += 1
            continue
        assert maximum > 0
        counts[tuple(sorted(map(len, part))), maximum] += 1
    assert total == 41 and counts
    print("partitions without singletons", total, "excluded", dict(excluded))
    print("surviving (block sizes, largest absolute minor)", sorted(counts.items()))


def f(u):
    # i(1+u)/(1-u) on the unit circle, real valued.
    c, s = u
    assert c*c+s*s == 1 and c != 1
    return F(-s, 1-c)


def chords(pins, rotations):
    t0, t1, t2 = pins
    v0, v1, v2 = map(f, rotations)
    b = F(t1-t0, v0-v1)
    a = t0+b*v0
    assert b and a-t2 == b*v2
    for t, u in zip(pins, rotations):
        assert mul((a-t, b), u) == (a-t, -b)
    return a, b


def check_progressions():
    step = (F(3, 5), F(4, 5))
    u = step
    seen = set()
    for _ in range(40):
        v = mul(u, u)
        rotations = u, v, (-u[0], -u[1])
        assert len(set(rotations)) == 3
        assert f(rotations[0])+f(rotations[2]) == 2*f(rotations[1])
        seen.add(chords((-1, 0, 1), rotations))
        u = mul(u, step)
    assert len(seen) == 40
    assert chords((-1, 0, 1), ((0, 1), (-1, 0), (0, -1))) == (0, -1)
    print("progression chords from one multiplicative generator", len(seen),
          "and one torsion example")


def ray_order(u, v):
    def lower(w):
        return w[1] < 0 or (w[1] == 0 and w[0] < 0)
    return int(lower(u))-int(lower(v)) if lower(u) != lower(v) else det(v, u)


def axis(y, z):
    a, b = sub(z, y)
    c = dot(z, z)-dot(y, y)
    d = gcd(2*a, 2*b, c)
    if a < 0 or (not a and b < 0):
        d = -d
    return 2*a//d, 2*b//d, c//d


def rotation(x, y, z):
    v, w = sub(y, x), sub(z, x)
    h = dot(v, v)
    numerator = dot(v, w), det(v, w)
    assert h == dot(w, w) > 0 and dot(numerator, numerator) == h*h
    return numerator, h


def check_six_terms(t, y, z):
    # Direct evaluation of (7) after clearing the three denominators.
    dx = sub(t[1], t[0])
    assert det(dx, sub(t[2], t[0])) == 0
    coords = [dot(dx, v) for v in t]
    c = [coords[(j+1) % 3]-coords[(j+2) % 3] for j in range(3)]
    values = [rotation(x, y, z) for x in t]
    linear = []
    quadratic = []
    for j, (num, den) in enumerate(values):
        (num1, d1), (num2, d2) = values[(j+1) % 3], values[(j+2) % 3]
        linear.append(tuple(c[j]*d1*d2*a for a in num))
        quadratic.append(tuple(c[j]*den*a for a in mul(num1, num2)))
    assert all(sum(v) == 0 for v in zip(*(linear+quadratic)))
    return len(set(map(abs, c))) == 3


def check_sampling_bounds(points, circles, masses, axes, consecutive):
    """Compare direct probabilities to the counts before using incidences."""
    n = len(points)
    w = Counter(axis(y, z) for y, z in permutations(points, 2))
    h = {line: len(pins) for line, pins in axes.items()}
    # Keep unordered tuples, and sum all orders in the draw weights below.
    count = {k: defaultdict(Counter) for k in (2, 3)}
    on_line = {}
    for (y, z), weights in masses.items():
        line = axis(y, z)
        for k in count:
            for pins in combinations(sorted(weights), k):
                assert on_line.setdefault(pins, line) == line
                count[k][pins][len(weights)] += 1
    for pins, sizes in count[3].items():
        for pair in combinations(pins, 2):
            assert sizes <= count[2][pair]
    print("distinct pairs and triples of pins with a common chord",
          *(len(count[k]) for k in (2, 3)))

    if not consecutive:
        for by_tuple in count.values():
            for pins, sizes in by_tuple.items():
                line = on_line[pins]
                assert sizes == Counter({h[line]: w[line]})
        assert sum(h[l]*w[l] for l in h) == sum(
            len(c)*(len(c)-1) for c in circles.values())
        for V in (2, 4, 8, 16, 32, n):
            Q = sum(h[l]*w[l] for l in h if w[l] <= V)
            mass = sum(sum(a.values()) for base, a in masses.items()
                       if w[axis(*base)] <= V)
            assert mass*mass <= len(circles)*Q
        return

    # Choose the dyadic populations before counting the draws. Each subset
    # of occupied ranges gives a separate, unconditioned probability bound.
    indices = sorted({a.bit_length()-1 for a in h.values()})
    checks = 0
    for mask in product((False, True), repeat=len(indices)):
        allowed = {i for i, yes in zip(indices, mask, strict=True) if yes}
        if not allowed:
            continue
        for D in (2, 3, 4):
            lines = {l for l, a in h.items() if D <= a and a*a <= n
                     and a.bit_length()-1 in allowed}
            for k, orders in ((2, 2), (3, 6)):
                for R in (1, 2, 5, 10, 20):
                    mass = sum(F(orders*num, d**(k-1))
                               for pins, sizes in count[k].items()
                               if on_line[pins] in lines and sum(sizes.values()) <= R
                               for d, num in sizes.items() if d >= D)
                    assert mass*D**(k-1) <= R*sum(h[l]**k for l in lines)
                    checks += 1
    print("dyadic pair and triple probability checks", checks)


def sample(points, consecutive):
    n = len(points)
    circles = defaultdict(list)
    for x, y in permutations(points, 2):
        circles[x, dot(sub(y, x), sub(y, x))].append(y)
    masses = defaultdict(dict)
    diagonal = F(0)
    for (x, _), circle in circles.items():
        ordered = sorted(circle, key=cmp_to_key(
            lambda y, z: ray_order(sub(y, x), sub(z, x))))
        for i, y in enumerate(ordered):
            choices = [ordered[(i+1) % len(ordered)]] if consecutive else ordered
            for z in choices:
                if y == z:
                    diagonal += F(1, len(choices))
                else:
                    assert x not in masses[y, z]
                    masses[y, z][x] = F(1, len(choices))
    assert diagonal + sum(sum(d.values()) for d in masses.values()) == n*(n-1)

    # Sum over sorted triples, restoring all six orders and their distinct
    # first-pin probabilities. The two additional draws use replacement.
    common = Counter()
    weighted = defaultdict(F)
    unweighted = defaultdict(F)
    progression = F(0)
    collision = F(0)
    axes = {}
    hits = 0
    for (y, z), weights in masses.items():
        line = axis(y, z)
        if line not in axes:
            axes[line] = {x for x in points if dot(line[:2], x) == line[2]}
        assert weights.keys() <= axes[line]
        if not consecutive:
            assert weights.keys() == axes[line]
        d = len(weights)
        collision += sum(weights.values())*(1-F((d-1)*(d-2), d*d))
        torsion = {x for x in weights if 0 in rotation(x, y, z)[0]}
        hits += len(torsion)
        # In Q(i) the three nonidentity torsion rotations correspond to
        # f-values -1,0,1. Every three torsion hits form a progression.
        assert len(torsion) <= 3
        for t in combinations(sorted(weights), 3):
            probability = 2*sum(weights[x] for x in t)/(d*d)
            if check_six_terms(t, y, z):
                assert not torsion.issuperset(t)
                common[t] += 1
                weighted[t] += probability
                unweighted[t] += F(6, d*d)
            else:
                progression += probability
    assert diagonal+collision+progression+sum(weighted.values()) == n*(n-1)
    assert common and sum(common.values()) > len(common)
    for cutoff in (1, 2, 5):
        rare = {t for t in common if common[t] <= cutoff}
        assert sum(common[t] for t in rare) <= cutoff*sum(
            h*(h-1)*(h-2)//6 for h in map(len, axes.values()))
        Q = sum(unweighted[t] for t in rare)
        mass = sum(weighted[t] for t in rare)
        if consecutive:
            assert mass == Q
        else:
            assert mass*mass <= Q*len(circles)
    print("consecutive" if consecutive else "uniform",
          "bases", len(masses), "nonprogression pin triples", len(common),
          "max common ordered chords", max(common.values()),
          "torsion hits", hits, "nonprogression probability",
          sum(weighted.values())/(n*(n-1)))
    check_sampling_bounds(points, circles, masses, axes, consecutive)


def check_classes(points):
    def key(v):
        a, b = v
        return min((a, b), (-b, a), (-a, -b), (b, -a))

    circles = defaultdict(list)
    for x, y in permutations(points, 2):
        v = sub(y, x)
        circles[x, dot(v, v)].append(y)
    for k in (1, 2, 3):
        retained = arcs = 0
        for (x, r), targets in circles.items():
            groups = defaultdict(list)
            for y in targets:
                groups[key(sub(y, x))].append(y)
            chosen = sorted(groups.values(), key=len, reverse=True)[:k]
            mass = sum(map(len, chosen))
            retained += mass
            for y in targets:
                labels = Counter(key(rotation(x, y, z)[0]) for z in targets)
                assert mass == sum(sorted(labels.values(), reverse=True)[:k])
            for group in chosen:
                if len(group) < 2:
                    continue
                ordered = sorted(group, key=cmp_to_key(
                    lambda y, z: ray_order(sub(y, x), sub(z, x))))
                reflected = Counter()
                for y, z in zip(ordered, ordered[1:]+ordered[:1]):
                    assert 0 in rotation(x, y, z)[0]
                    reflected[axis(y, z)] += 1
                    arcs += 1
                assert max(reflected.values()) <= 2
        assert 0 <= retained-arcs <= k*len(circles)
        print("adaptive cosets", k, "retained targets", retained, "class arcs", arcs)


if __name__ == "__main__":
    check_ranks()
    check_progressions()
    grid = list(product(range(7), repeat=2))
    for mode in (True, False):
        sample(grid, mode)
    check_classes(grid)
