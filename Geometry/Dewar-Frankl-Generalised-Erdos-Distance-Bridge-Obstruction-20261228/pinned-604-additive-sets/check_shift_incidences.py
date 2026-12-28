"""Exact tests for shift-incidences.md over Q(sqrt(2))."""
from collections import Counter, defaultdict
from itertools import combinations, product
from math import gcd


def norm(z):
    return sum(i*i for i in z)


def sub(a, b):
    return tuple(x-y for x, y in zip(a, b))


def conj(a):
    return (a[0], -a[1])


def mul(a, b):
    x, y = a
    v, w = b
    return (x*v-y*w, x*w+y*v)


def dot(a, b):
    return sum(i*j for i, j in zip(a, b))


def length(v, a):
    # Squared length of v + sqrt(2) a, in the basis 1, sqrt(2).
    return (norm(v)+2*norm(a), 2*dot(v, a))


def matrices(a, b):
    """All orientations mapping a to b for a nonzero."""
    if norm(a) != norm(b):
        return
    for reflected in (False, True):
        x = conj(a) if reflected else a
        q = norm(x)
        c, d = mul(b, conj(x))
        f = gcd(c, d, q)
        u = (c//f, d//f)
        q //= f
        assert norm(u) == q*q
        assert mul(u, x) == tuple(t*q for t in b)
        yield reflected, u, q


def matches(v, a, w, b):
    for reflected, u, q in matrices(a, b):
        x = conj(v) if reflected else v
        if mul(u, x) == tuple(t*q for t in w):
            yield reflected, u, q


def displacements():
    examples = [(1, 0), (0, 2), (0, 1), (2, 2), (1, 2), (2, -1), (0, 0)]
    box = list(product(range(-8, 9), repeat=2))
    good = bad = conics = lines = 0
    for a, b in product(examples[:-1], examples):
        by_norm = defaultdict(list)
        for w in box:
            by_norm[length(w, b)].append(w)
        for v in box:
            for w in by_norm[length(v, a)]:
                assert dot(a, v) == dot(b, w)
                m = list(matches(v, a, w, b))
                good += bool(m)
                bad += not m
                if norm(b) == 0:
                    lines += 1
                    continue
                s = dot((-b[1], b[0]), w)
                H = norm(b)*(norm(v)+2*norm(a)-2*norm(b))-dot(a, v)**2
                assert s*s == H
                # At equal shift norms the sliced quadratic is a square.
                if norm(a) == norm(b):
                    assert m
                conics += 1
    assert good and bad and lines and conics
    assert length((2, 2), (1, 0)) == length((1, 1), (0, 2))
    assert not list(matches((2, 2), (1, 0), (1, 1), (0, 2)))
    print("displacements rationally matched", good, "other", bad,
          "sliced identities", conics, "zero second shift", lines)


def grids():
    shifts = list(product(range(3), repeat=2))
    M = 6
    box = list(product(range(M), repeat=2))
    total = generic = 0
    spacing = defaultdict(set)
    incidences = set()
    for i, j in product(shifts, repeat=2):
        if i == j:
            continue
        a = sub(j, i)
        for k in shifts:
            b = sub(k, i)
            for reflected, u, q in matrices(a, b):
                slope = conj(a) if reflected else a
                assert mul(u, slope) == tuple(q*t for t in b)
                key = (reflected, u, q, k, i, slope)
                assert key not in incidences
                incidences.add(key)
    for i, x in product(shifts, box):
        targets = defaultdict(list)
        for k, z in product(shifts, box):
            targets[length(sub(z, x), sub(k, i))].append((k, z))
        for j, y in product(shifts, box):
            if i == j:
                continue
            a, v = sub(j, i), sub(y, x)
            for k, z in targets[length(v, a)]:
                total += 1
                b, w = sub(k, i), sub(z, x)
                ms = list(matches(v, a, w, b))
                generic += not ms
                for reflected, u, q in ms:
                    slope = conj(a) if reflected else a
                    assert (reflected, u, q, k, i, slope) in incidences
                    spacing[i, j, k, x, reflected, u, q].add(y)
    counts = Counter()
    for key, ys in spacing.items():
        q = key[-1]
        for y1, y2 in combinations(ys, 2):
            assert norm(sub(y1, y2)) % q == 0
            counts[q] += 1
    assert generic and any(q > 1 for q in counts)
    print("shift incidences", len(incidences), "external triples", total,
          "outside rational matches", generic)
    print("spacing comparisons by denominator", sorted(counts.items()))


def layers():
    shifts = list(product(range(3), repeat=2))
    weights = {c: 1 + (3*c[0]+c[1]) % 5 for c in shifts}
    copies = [c for c in shifts for _ in range(weights[c])]
    rows = [[c for c in shifts if weights[c] >= j]
            for j in range(1, max(weights.values())+1)]
    assert sum(map(len, rows)) == len(copies)

    def count(a, b, c):
        return Counter((reflected, q.bit_length()) for i, j, k in product(a, b, c)
                       if i != j for reflected, _, q in matrices(sub(j, i), sub(k, i)))

    direct = count(copies, copies, copies)
    layered = Counter()
    for triple in product(rows, repeat=3):
        layered.update(count(*triple))
    assert direct == layered
    print("weighted incidences", sum(direct.values()), "layer sizes", list(map(len, rows)))


if __name__ == '__main__':
    displacements()
    grids()
    layers()
