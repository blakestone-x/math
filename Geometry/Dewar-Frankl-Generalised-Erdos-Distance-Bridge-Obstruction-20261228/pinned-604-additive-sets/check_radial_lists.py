"""Exact small examples for radial-lists.md, Python 3.10+, standard library."""
from collections import Counter, defaultdict
from fractions import Fraction as Q
from functools import cmp_to_key
from itertools import combinations, permutations, product
from math import factorial, gcd, lcm, prod

from check_unit_angles import axis, det, dot, mul, ray_order, rotation, sub

if not __debug__:
    raise SystemExit("Run with assertions enabled.")


def line(x, y):
    a, b = sub(y, x)
    r, s = -b, a
    g = gcd(a, b)
    if (r, s) < (0, 0):
        g = -g
    return r//g, s//g, dot((r, s), x)//g


def on(l, x):
    return dot(l[:2], x) == l[2]


def unit(v):
    # v/conjugate(v) fixes a direction modulo sign.
    return tuple(Q(t, dot(v, v)) for t in mul(v, v))


def experiment(sites):
    n = len(sites)
    circles, pairs = defaultdict(list), Counter()
    for x, y in permutations(sites, 2):
        v = sub(y, x)
        circles[x, dot(v, v)].append(y)
        pairs[line(x, y)] += 1
    lines = {l: sum(on(l, a) for a in sites) for l in pairs}
    assert all(t == lines[l]*(lines[l]-1) for l, t in pairs.items())
    assert max(lines.values()) <= 1+2*Q(len(circles), n)
    rows, directions, signs = [], {}, defaultdict(set)
    for (x, _), targets in circles.items():
        ordered = sorted(targets, key=cmp_to_key(
            lambda y, z: ray_order(sub(y, x), sub(z, x))))
        for i, y in enumerate(ordered):
            arm = line(x, y)
            for step in range(1, len(ordered)):
                z = ordered[(i+step) % len(ordered)]
                l = axis(y, z)
                assert on(l, x)
                num, den = rotation(x, y, z)
                u = tuple(Q(t, den) for t in num)
                w = (-l[1], l[0])
                assert mul(u, unit(sub(y, x))) == unit(w)
                key = x, l, u
                assert directions.setdefault(key, arm) == arm
                signs[key].add(sub(y, x) > (0, 0))
                rows.append((x, y, z, l, u, len(ordered), step, lines[arm]))
    assert any(len(s) == 2 for s in signs.values())
    assert sum(Q(1, row[5]) for row in rows)+len(circles) == n*(n-1)
    assert sum(Q(1, row[5]**2) for row in rows)+sum(
        Q(1, len(t)) for t in circles.values()) == len(circles)
    h = {l: sum(on(l, x) for x in sites) for _, _, _, l, *_ in rows}
    print(f"sites={n}, pin-circles={len(circles)}, triples={len(rows)}, "
          f"opposite directions in {sum(len(s) == 2 for s in signs.values())} buckets")

    R, T, m = 4, 3, 5
    radial_cost = sum(t for l, t in pairs.items() if lines[l] > R)
    high_inc = sum(b for b in h.values() if b >= T)
    # Identity versus conjugation, with diagonal draws included.
    atoms = Counter({(1, 0): Q(len(circles))})
    for _, _, _, _, u, size, *_ in rows:
        v = (u[0], -u[1])
        atoms[mul(v, v)] += Q(1, size)
    assert sum(atoms.values()) == n*(n-1)
    assert max(atoms.values()) == atoms[1, 0]
    assert sum(a*a for a in atoms.values()) <= n*(n-1)*atoms[1, 0]
    for j in (0, 1, 2, 3):
        freq = defaultdict(Counter)
        active = {}
        for x, y, z, l, u, s, step, b in rows:
            if j and (s < 2*j or step < j or step >= 2*j):
                continue
            weight = Q(1, j or s)
            freq[x, l][u] += weight
            active[x, y, z] = (l, u, weight, b)
        top = {key: {u for u, _ in counts.most_common(m)}
               for key, counts in freq.items()}
        discarded = Q()
        hit = Q()
        high = Counter()
        low = Counter()
        for (x, y, z), (l, u, weight, b) in active.items():
            if u not in top[x, l]:
                continue
            hit += weight
            if b > R:
                discarded += weight
            elif h[l] >= T:
                high[x, l, u] += 1
            else:
                low[y, z] += 1
        assert discarded <= radial_cost
        assert max(high.values(), default=0) <= R
        assert sum(high.values()) <= m * R * high_inc
        assert max(low.values(), default=0) < T
        retained = sum(low.values())+sum(high.values())
        if j:
            assert (hit-discarded)*j == retained
        else:
            assert (hit-discarded)**2 <= retained * len(circles)
        print(f"  j={j} (0 is uniform), top {m} conditional hit mass={hit/(n*(n-1))}, "
              f"low={sum(low.values())}, high={sum(high.values())}")


def heights():
    # K=Q(i). The quotient height equals the reduced common denominator.
    def H(u):
        a, b = u
        q = lcm(a.denominator, b.denominator)
        assert a*a+b*b == 1 and q % 2 == 1
        assert gcd(q, 2*int(q*a)) == 1
        return q

    angles = []
    for p in range(-3, 4):
        for q in range(1, 4):
            if gcd(p, q) == 1:
                u = unit((p, q))
                assert H(u) <= p*p+q*q
                assert (2-2*u[0])*(p*p+q*q) == 4*q*q
                angles.append(u)
    divs, distances = {}, {}
    for u, v in combinations(angles, 2):
        quotient = mul(u, (v[0], -v[1]))
        distance = dot(sub(u, v), sub(u, v))
        assert H(quotient) <= H(u)*H(v)
        assert distance*H(quotient) >= 1
        divs[u, v] = H(quotient)
        distances[u, v] = distance
    tests = 0
    for r in (3, 4, 5):
        for members in combinations(angles, r):
            edges = list(combinations(members, 2))
            diameter2 = max(distances[e] for e in edges)
            height2 = max(divs[e] for e in edges)
            product = prod(distances[e] for e in edges)
            # One physical pair of embeddings and, in Q(i,sqrt(2)),
            # another pair bounded by the determinant estimate.
            assert product * prod(divs[e] for e in edges) >= 1
            assert product <= factorial(r)**2
            assert (diameter2*height2)**len(edges) >= 1
            tests += 1
    print(f"Gaussian rotations={len(angles)}, pair heights={len(divs)}, "
          f"Vandermonde checks={tests}")


def check_positive(matrix):
    """Exact positive semidefiniteness by Schur complements."""
    a = [row.copy() for row in matrix]
    assert all(a[i][j] == a[j][i] for i, j in combinations(range(len(a)), 2))
    for i in range(len(a)):
        pivot = a[i][i]
        assert pivot >= 0
        if pivot == 0:
            assert not any(a[i][i+1:])
            continue
        for j in range(i+1, len(a)):
            for k in range(i+1, len(a)):
                a[j][k] -= a[j][i]*a[i][k]/pivot


def kernels():
    angles = [unit((x, 2)) for x in range(-4, 5)]
    n = len(angles)
    ids = list(range(n))
    kernel = []
    for u in angles:
        row = []
        for v in angles:
            q = mul(u, (v[0], -v[1]))
            row.append(Q(1, lcm(q[0].denominator, q[1].denominator)))
        kernel.append(row)
    check_positive(kernel)
    # For another embedding use arbitrary moduli (1,...,n) and rational
    # cosine-sine pairs. Check the first three positive Fourier terms.
    phases = [(Q(1), Q()) for _ in ids]
    for k in (1, 2, 3):
        phases = [mul(u, v) for u, v in zip(phases, angles)]
        gram = [[Q(min(i, j)+1, max(i, j)+1)**k * dot(phases[i], phases[j])
                 for j in ids] for i in ids]
        check_positive(gram)
        check_positive([[gram[i][j]*kernel[i][j] for j in ids] for i in ids])

    def mass(p, block):
        return sum(p[i] for i in block)

    def energy(p, block):
        return sum(p[i]*p[j]*kernel[i][j] for i, j in product(block, repeat=2))

    # Two cosets (realized by rotating the second set into another coset)
    # and three angular bins. Convexity and diagonal charging use only the
    # membership pattern, so the partitions need not follow the arc order.
    bins = [ids[k::3] for k in range(3)]
    blocks = [ids[k::2] for k in range(2)]
    cells = [[x for x in b if x in I] for b in blocks for I in bins]
    laws = [[Q(i+1, 45) for i in ids], [Q(n-i, 45) for i in ids]]
    laws.append([(a+b)/2 for a, b in zip(*laws)])
    for p in laws:
        assert sum(p) == 1
        left = mid = diagonal = Q()
        for block in blocks:
            left += energy(p, block)
            for cell in cells:
                if cell[0] not in block:
                    continue
                factor = mass(p, block)/mass(p, cell)
                mid += factor*energy(p, cell)
                diagonal += factor*sum(p[i]**2 for i in cell)
        assert left <= mid
        assert diagonal <= sum(max(p[i] for i in I) for I in bins)
    assert sum(energy(laws[2], b)*2 for b in blocks) <= sum(
        energy(p, b) for p in laws[:2] for b in blocks)
    print("positive matrices=7, exact interval and coset mixtures=3")


if __name__ == "__main__":
    experiment(list(product(range(7), repeat=2)))
    experiment([(x, y) for x, y in product(range(9), repeat=2)
                if (2*x+y*y) % 5 in (0, 1, 3)])
    heights()
    kernels()
