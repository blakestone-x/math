"""Small-integer checks of identities and the cycle contraction in core-root.md."""
from collections import defaultdict
from itertools import permutations, product


def norm(z):
    return z[0] ** 2 + z[1] ** 2


def sub(z, w):
    return z[0] - w[0], z[1] - w[1]


def dot(z, w):
    return z[0] * w[0] + z[1] * w[1]


def dist(z, w):
    return norm(sub(z, w))


def verify_chords(points):
    checks = 0
    candidates = defaultdict(list)
    for a, c, x in permutations(points, 3):
        candidates[dist(a, x), dist(c, x)].append((a, c, x))
    basis = [(1, 0), (0, 1), (1, 1)]
    for triples in candidates.values():
        for (a, c, x), (b, d, y) in product(triples, repeat=2):
            u, v, t, s = sub(c, a), sub(d, b), sub(x, a), sub(y, b)
            if norm(u) == norm(v):
                continue
            w2 = -4 * (s[1] * v[0] - s[0] * v[1]) ** 2

            def quadratic(z):
                return (2 * dot(z, u) + norm(v) - norm(u)) ** 2 - 4 * norm(v) * norm(z)

            assert w2 == quadratic(t)
            direction = next(e for e in basis if dot(e, u) ** 2 != norm(v) * norm(e))
            # Restrict to the line t + (j - 1) e and evaluate at j = 1.
            a0 = 4 * (dot(direction, u) ** 2 - norm(v) * norm(direction))
            a2 = quadratic(sub(t, direction))
            a1 = quadratic(t) - a0 - a2
            assert (2 * a0 + a1) ** 2 - 4 * a0 * w2 == a1**2 - 4 * a0 * a2
            checks += 1
    assert checks > 0
    return checks


def verify_contraction(points, root, k):
    short = {}
    full_chords = defaultdict(set)
    all_assignments = {}
    for free in permutations([x for x in points if x != root], k - 1):
        cycle = (root,) + free + (root,)
        full = tuple(dist(a, b) for a, b in zip(cycle, cycle[1:]))
        key = full[:1] + (dist(cycle[1], cycle[3]),) + full[3:]
        shorter = cycle[:2] + cycle[3:]
        short.setdefault(key, shorter)
        full_chords[full].add(key[1])
        all_assignments[free] = full, key, shorter
    good = defaultdict(int)
    changes = 0
    for full, key, shorter in all_assignments.values():
        if len(full_chords[full]) > 1:
            changes += 1
        elif short[key] == shorter:
            good[full] += 1
    assert good and max(good.values()) <= 2
    return len(all_assignments), changes, len(good), max(good.values())


if __name__ == "__main__":
    grid = list(product(range(3), repeat=2))
    print("unequal-chord comparisons checked", verify_chords(grid))
    print("root, cycle length, assignments, changed-chord assignments, retained records, max retained multiplicity")
    for pin, size in product([(0, 0), (1, 1), (4, -2)], [4, 5, 6]):
        print(pin, size, *verify_contraction(grid, pin, size))

