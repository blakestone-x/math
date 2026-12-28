"""Exact finite probes for tangent-rank.md. Standard library, Python 3.10+."""

from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import combinations, combinations_with_replacement, product
from math import comb, gcd, prod
from random import Random

if not __debug__:
    raise RuntimeError("Run with assertions")


def dot(a, b):
    return sum(x*y for x, y in zip(a, b))


def rank(rows):
    """Fraction-free elimination for integer rows."""
    basis = {}
    for vec in rows:
        row = list(vec)
        for j in range(len(row)):
            if not row[j]:
                continue
            if j not in basis:
                basis[j] = row
                break
            q = basis[j]
            row = [q[j]*x-row[j]*y for x, y in zip(row, q)]
            g = gcd(*row)
            if not g:
                break
            row = [x//g for x in row]
    return len(basis)


def binary(a, b, degree):
    return [a**i * b**(degree-i) for i in range(degree+1)]


def rank_mod(rows, prime=1000003):
    # A full column rank modulo a prime certifies full column rank over R.
    basis = {}
    for row in rows:
        for j in range(len(row)):
            coeff = row[j] % prime
            if not coeff:
                continue
            if j not in basis:
                inv = pow(coeff, -1, prime)
                basis[j] = [(inv*a) % prime for a in row[j:]]
                break
            old = basis[j]
            row[j:] = [(a-coeff*b) % prime for a, b in zip(row[j:], old)]
    return len(basis)


def symmetric_test(dirs, images, r, k):
    # A symmetric coefficient is stored once per sorted tuple of slots.
    slots = list(combinations_with_replacement(range(r), r))
    idx = {s: j for j, s in enumerate(slots)}
    for (a, b), v in zip(dirs, images):
        powers = binary(a, b, k)
        for rest in combinations_with_replacement(range(r), r-1):
            row = [0]*(len(slots)*(k+1))
            for i, w in enumerate(v):
                pos = idx[tuple(sorted((i,)+rest))]*(k+1)
                row[pos:pos+k+1] = [w*z for z in powers]
            yield row


def squarefree(vectors, r):
    # Products of distinct Vandermonde vectors in the symmetric power.
    slots = list(combinations_with_replacement(range(r), r))
    rows = []
    for chosen in combinations(vectors, r):
        coef = Counter()
        for indices in product(range(r), repeat=r):
            coef[tuple(sorted(indices))] += prod(v[i] for v, i in zip(chosen, indices))
        rows.append([coef[s] for s in slots])
    assert rank_mod(rows) == len(slots)


def simultaneous():
    rng = Random(5555)
    # Include one full 32-copy test and smaller examples at the root limit.
    for r, copies, k in ((2, 32, 30), (3, 3, 8), (4, 2, 7)):
        assert k < copies*r
        b = [[i**j for j in range(r)] for i in range(2*r)]
        assert all(rank(chosen) == r for chosen in combinations(b, r))
        squarefree(b, r)
        count = 2*r*copies
        needed = comb(2*r-1, r)*(k+1)
        T = [[rng.randrange(-200, 201) for _ in range(count+1)] for _ in range(r)]
        for x in range(2):
            dirs = [(0, 1)]+[(1, j+3*x) for j in range(count-1)]
            rng.shuffle(dirs)
            vs = [[int(i == j) if j <= i else rng.randrange(-3, 4)
                   for j in range(count+1)] for i in range(count)]
            assert rank(vs) == count
            images = [tuple(dot(row, v) for row in T) for v in vs]
            prescribed = [v for v in b for _ in range(copies)]
            for test in (prescribed, images):
                assert rank_mod(symmetric_test(dirs, test, r, k)) == needed
            # On a connector degree k requires k+1 distinct projective points.
            assert rank_mod([binary(*u, k) for u in dirs[:k+1]]) == k+1
            assert rank_mod([binary(*u, k) for u in dirs[:k]]) == k
        print("symmetric evaluations (4), R, copies, degree, rank", r, copies, k, needed)
    for n in (3, 17, 1024, 10**50):
        r = 10*(2*n-1).bit_length()
        assert comb(17*r-1, r-1) >= 17**(r-1) > n*(16*r+1)*4**r
        assert sum(comb(r+i-1, i) for i in range(r)) <= 4**r


def motions(x, extra):
    a, b = x
    fields = [(1, 0), (0, 1), (-b, a), x]
    if extra:
        fields.append((a, -b))
    return fields


def normal(x, u, extra):
    return tuple(dot(u, v) for v in motions(x, extra))


def cubic(v):
    a, b, z, r, w = v
    return (a*a+b*b)*w-(a*a-b*b)*r-2*a*b*z


def grad(v):
    a, b, z, r, w = v
    return (2*a*(w-r)-2*b*z, 2*b*(w+r)-2*a*z, -2*a*b, b*b-a*a, a*a+b*b)


def reflect(v, u, intercept=0):
    step = 2*(dot(u, v)-intercept)
    length = dot(u, u)
    assert step % length == 0
    return tuple(a-b*(step//length) for a, b in zip(v, u))


def sub(a, b):
    return tuple(x-y for x, y in zip(a, b))


def chain(y, z, w, vec):
    for a, b in ((y, z), (z, w), (w, y)):
        u = sub(a, b)
        c = F(2*dot(u, vec), dot(u, u))
        vec = tuple(x-c*t for x, t in zip(vec, u))
    return vec


def triangle():
    # Disjoint triples around each of two distinct centers, with common
    # first targets. The grid is only for the reflection identities.
    centers = ((0, 0), (1, 0))
    common = list(product(range(2, 7), range(1, 7)))
    radial = defaultdict(list)
    for x in centers:
        seen = set()
        for y in common:
            a, b = sub(y, x)
            z = x[0]-b, x[1]+a
            # Use the opposite of the rotated point, to test a diameter too.
            w = x[0]+b, x[1]-a
            assert not seen.intersection((y, z, w))
            seen.update((y, z, w))
            assert chain(y, z, w, (a, b)) == (a, b)
            assert chain(y, z, w, (-b, a)) == (b, -a)
            radial[y].append((a, b))
    assert all(rank(rays) == 2 for rays in radial.values())
    # An acute triangle with no antipodes.
    y, z, w = (5, 0), (-3, 4), (-3, -4)
    assert chain(y, z, w, y) == y
    assert chain(y, z, w, (0, 1)) == (0, -1)
    print("two pins with disjoint triangles, independent common targets", len(common))


def grid(oblique):
    # A restricted comparison system with at most two partners per pin-target.
    points = tuple(product(range(-3, 4), repeat=2))
    site = set(points)
    dirs = ((1, 0), (1, 1) if oblique else (0, 1))
    extra = not oblique
    D = 3
    lines = defaultdict(set)
    pairs = defaultdict(set)
    for u, x in product(dirs, points):
        key = u, dot(x, u)
        lines[key].add(x)
        for y in points:
            z = reflect(y, *key)
            if z in site and y < z:
                pairs[key].add((y, z))
    lines = {k: pins for k, pins in lines.items() if len(pins) >= 2*D and pairs[k]}
    assert lines
    fields = {x: motions(x, extra) for x in points}
    m = len(fields[points[0]])
    gram = [[sum(dot(field[i], field[j]) for field in fields.values())
             for j in range(m)] for i in range(m)]
    assert all(gram[i][i] > 0 and not gram[i][j] for i, j in combinations(range(m), 2))
    assert gram[-1][-1] > 0
    V = {}
    energy = {}
    tangents = 0
    load = Counter()
    for key, pins in lines.items():
        u = key[0]
        vals = [normal(x, u, extra) for x in sorted(pins)]
        assert rank(vals) == 2
        assert all(rank([v, w]) == 2 for v, w in combinations(vals, 2))
        V[key] = vals[:2]
        if extra:
            # This cubic vanishes on every A_x(R^2) for the five motions.
            for x in sorted(pins):
                assert all(cubic(normal(x, t, True)) == 0
                           for t in product(range(-2, 3), repeat=2))
            for v in vals:
                assert any(grad(v)) and all(dot(grad(v), w) == 0 for w in vals)
                tangents += 1
        en = F(0)
        for y, z in sorted(pairs[key]):
            C = []
            for fy, fz in zip(fields[y], fields[z]):
                C.append(tuple(a-b for a, b in zip(fz, reflect(fy, u))))
            assert rank(list(zip(*C))+V[key]) == 2
            for x in pins:
                load[x, y] += 1
                load[x, z] += 1
                xz = tuple(a-b for a, b in zip(x, z))
                yz = tuple(a-b for a, b in zip(y, z))
                assert tuple(dot(xz, col) for col in C) == normal(x, yz, extra)
            # Orthonormalize the motion columns by their norms in the sum.
            en += sum(F(dot(col, col), gram[i][i]) for i, col in enumerate(C))
        energy[key] = en
    assert max(load.values()) <= 2
    left = set(points)
    hits = Counter()
    cost = F(0)
    ranks = Counter()
    while left:
        active = {k for k in lines if len(left & lines[k]) > D}

        def joint_rank(x):
            return rank([row for k in active if x in lines[k] for row in V[k]])

        x = min(left, key=lambda x: (joint_rank(x), x))
        used = {k for k in active if x in lines[k]}
        dim = joint_rank(x)
        ranks[dim] += 1
        hits.update(used)
        local = sum(energy[k] for k in used)
        assert local <= 4*dim
        cost += local
        left.remove(x)
    assert all(hits[k] == len(lines[k])-D for k in lines)
    full = sum(len(lines[k])*energy[k] for k in lines)
    assert 0 < full <= 2*cost
    edges = sum(len(lines[k])*len(pairs[k]) for k in lines)
    print("axes", dirs, "edges", edges, "cubic tangents", tangents,
          "removal ranks", sorted(ranks.items()))
    print("  full and counted energy", full, cost)


if __name__ == "__main__":
    simultaneous()
    grid(False)
    grid(True)
    triangle()
