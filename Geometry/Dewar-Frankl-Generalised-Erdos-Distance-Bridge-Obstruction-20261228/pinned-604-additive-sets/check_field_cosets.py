"""Finite tests over K + sqrt(2) K, with K=Q(sqrt(-d)). Run with assertions."""
from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import combinations, product


def sub(a, b):
    return (a[0]-b[0], a[1]-b[1])


def norm(a, d):
    return a[0]*a[0]+d*a[1]*a[1]


def real_product(a, b, d):
    return a[0]*b[0]+d*a[1]*b[1]


def mul(a, b, d):
    return (a[0]*b[0]-d*a[1]*b[1], a[0]*b[1]+a[1]*b[0])


def quotient(a, b, d):
    return tuple(F(t, norm(b, d)) for t in mul(a, (b[0], -b[1]), d))


def coset_line(x, y, d):
    # The ordinary component equals a + u * (sqrt(2) component).
    u = quotient(sub(y[0], x[0]), sub(y[1], x[1]), d)
    return u, sub(x[0], mul(u, x[1], d))


def length(x, y, d):
    a, b = sub(y[0], x[0]), sub(y[1], x[1])
    return norm(a, d)+2*norm(b, d), 2*real_product(a, b, d)


def orbit(x, y, d):
    a, b = sub(y[0], x[0]), sub(y[1], x[1])
    return norm(a, d), norm(b, d), real_product(a, b, d)


def test(d):
    # Integer affine images in the rational part. The last two pieces repeat
    # a coset, including a rational change of basis with a large denominator.
    step_data = [
        ((0, 0), (1, 0), (1, 0), (0, 1)),
        ((0, 0), (0, 1), (1, 1), (-1, 1)),
        ((0, 0), (-1, 0), (0, 1), (1, -1)),
        ((1, 2), (2, 0), (2, -1), (1, 1)),
        ((15, 0), (1, 0), (1, 0), (1, 3)),
        ((31, 1), (1, 0), (10**18+3, 2), (0, 3)),
    ]
    targets = {}
    for index, (a, b, c, e) in enumerate(step_data):
        for i, j in product(range(-2, 3), repeat=2):
            h = tuple(a[s]+i*c[s]+j*e[s] for s in (0, 1))
            assert (h, b) not in targets
            targets[h, b] = index
    pins = set(targets) | {((i, -2), (i, 1)) for i in range(50)}
    pins |= {((0, 0), (0, 0)), ((-1, 0), (0, 0))}
    labels = {y[1] for y in targets}
    line_points = defaultdict(set)
    full = direct = outside = total = 0
    per_grid = Counter()
    for x in pins:
        circles = defaultdict(list)
        for y in targets:
            circles[length(x, y, d)].append(y)
        for circle in circles.values():
            crossing = [y for y in circle if y[1] != x[1]]
            lines = {y: coset_line(x, y, d) for y in crossing}
            blocks = defaultdict(Counter)
            for y in crossing:
                blocks[orbit(x, y, d)][lines[y]] += 1
                line_points[lines[y]].update((x, y))
            for block in blocks.values():
                assert len(block) <= 2
                assert sum(block.values())**2 <= 2*sum(t*t for t in block.values())
            for y, z in product(crossing, circle):
                total += 1
                if orbit(x, y, d) != orbit(x, z, d):
                    outside += 1
                    per_grid[x, targets[y], targets[z]] += 1
                    continue
                full += 1
                a, b = sub(y[0], x[0]), sub(y[1], x[1])
                c, e = sub(z[0], x[0]), sub(z[1], x[1])
                u = quotient(e, b, d)
                assert norm(u, d) == 1
                assert (lines[y] == lines[z]) == (mul(u, a, d) == c)
                if lines[y] == lines[z]:
                    direct += 1
                else:
                    t = quotient(e, (b[0], -b[1]), d)
                    assert norm(t, d) == 1
                    assert mul(t, (a[0], -a[1]), d) == c
    assert direct < full <= 2*direct and outside
    pairs = 0
    for line, sites in line_points.items():
        ys = [y for y in sites if y in targets]
        assert len({y[1] for y in ys}) == len(ys) <= len(labels)
        for x, y in combinations(sites, 2):
            assert coset_line(x, y, d) == line
            pairs += 1
    assert pairs <= len(pins)*(len(pins)-1)//2
    print("d", d, "targets", len(targets), "pins", len(pins), "cosets", len(labels))
    print("triples", total, "direct", direct, "full", full,
          "outside", outside, "max outside for one pin and grid pair", max(per_grid.values()))
    print("lines", len(line_points), "largest", max(map(len, line_points.values())),
          "line pair tests", pairs)


if __name__ == "__main__":
    for discriminant_parameter in (1, 2, 7):
        test(discriminant_parameter)
