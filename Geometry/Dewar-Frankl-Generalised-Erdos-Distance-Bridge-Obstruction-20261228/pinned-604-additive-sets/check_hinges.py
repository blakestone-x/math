"""Exact finite diagnostics for hinges.md. Run python3 check_hinges.py.

Only the standard library is used. Projective line intersections, including
translations at infinity, produce the dyadic arrays. Independent integer
dot-product and determinant signatures color the two arms of explicitly
enumerated equal-record hinge pairs by richness. We compare the full tables
before testing center-dependent relations and the sampling inequality.
These checks do not prove the asymptotic incidence bounds.
"""
from collections import Counter, defaultdict
from fractions import Fraction
from itertools import combinations, product
from math import gcd

if not __debug__:
    raise SystemExit("Assertions must be enabled")


def sub(a, b):
    return a[0]-b[0], a[1]-b[1]


def sq(a, b):
    x, y = sub(a, b)
    return x*x + y*y


def line(a, b, orientation):
    # Twice the horizontal coordinates in the Elekes-Sharir chart.
    x, y = a
    u, v = b[0], orientation*b[1]
    return (x+u, y+v), (y-v, u-x)


def meet(first, second):
    (a, u), (b, v) = first, second
    if u == v:
        assert a != b
        return u[0], u[1], 1, 0
    diff = sub(u, v)
    delta = sub(b, a)
    j = 0 if diff[0] else 1
    p, q = delta[j], diff[j]
    if any(q*delta[k] != p*diff[k] for k in (0, 1)):
        return None
    d = gcd(p, q) * (1 if q > 0 else -1)
    p, q = p//d, q//d
    return q*a[0]+p*u[0], q*a[1]+p*u[1], p, q


def scale(k):
    assert k >= 2
    return 1 << (k.bit_length()-1)


def projective(P, sign):
    lines = {(a, b): line(a, b, sign) for a, b in product(P, repeat=2)}
    matches = defaultdict(set)
    for z, w in combinations(lines, 2):
        x = meet(lines[z], lines[w])
        if x is not None:
            matches[x].update((z, w))
    arr, rich = Counter(), {}
    for x, entries in matches.items():
        k = len(entries)
        assert 2 <= k <= len(P)
        for z in entries:
            arr[z, scale(k)] += k-1
            for w in entries:
                if z != w:
                    assert (z, w) not in rich
                    rich[z, w] = k
    if sign == 1:
        assert any(x[-1] == 0 for x in matches)
    return arr, rich


def signatures(P, a, b, sign):
    # Coordinates in the directed arm frame. For opposite orientations
    # change the sign of the perpendicular coordinate only.
    u, v = sub(b, a)
    keys = set()
    for c in P:
        x, y = sub(c, a)
        keys.add((u*x+v*y, sign*(u*y-v*x)))
    assert len(keys) == len(P)
    return keys


def relations(P, levels):
    j = len(levels)
    rows = {}
    for a, b in product(range(len(P)), repeat=2):
        shift = (a + 2*b + a*b) % j
        rows[P[a], P[b]] = (
            {(h, h) for h in levels},
            {(h, levels[(i+shift) % j]) for i, h in enumerate(levels)},
            {(h, levels[(shift-i+t) % j]) for i, h in enumerate(levels)
             for t in range(2)} if (a + b) % 3 else set(),
        )
    assert len({frozenset(row[1]) for row in rows.values()}) > 1
    for row in rows.values():
        for relation, bound in zip(row, (1, 1, 2)):
            for axis in (0, 1):
                degrees = Counter(pair[axis] for pair in relation)
                assert max(degrees.values(), default=0) <= bound
    return rows


def check(P, name):
    n = len(P)
    assert len(set(P)) == n
    signs = (1, -1)
    levels = [1 << i for i in range(1, n.bit_length())]
    arrays = {}
    frames = {(a, b, s): signatures(P, a, b, s) for a, b in product(P, repeat=2)
              if a != b for s in signs}
    colors = {}
    for s in signs:
        arrays[s], actual = projective(P, s)
        signature_counts = {}
        for a, b, c, d in product(P, repeat=4):
            if a != b and sq(a, b) == sq(c, d):
                k = len(frames[a, b, 1] & frames[c, d, s])
                signature_counts[(a, c), (b, d)] = k
                colors[(a, c), (b, d), s] = scale(k)
        assert signature_counts == actual

    R = relations(P, levels)
    by_record = defaultdict(list)
    for a, b, c in product(P, repeat=3):
        if b != a and c != a:
            by_record[sq(a, b), sq(a, c)].append((a, b, c))

    energies = {s: sum(t*t for t in arrays[s].values()) for s in signs}
    total = sum(len(block)**2 for block in by_record.values())
    checks = 0
    for s, t in product(signs, repeat=2):
        dense = {(z, h, l): arrays[s][z, h]*arrays[t][z, l]
                 for z in R for h, l in product(levels, repeat=2)
                 if arrays[s][z, h]*arrays[t][z, l]}
        assert sum(dense.values()) == total
        for injective in (False, True):
            direct = Counter()
            weighted = [Fraction(0) for _ in range(3)]
            m = H = 0
            for block in by_record.values():
                family = [u for u in block if not injective or u[1] != u[2]]
                if not family:
                    continue
                m += len(family)
                H += 1
                table = Counter()
                for (a, b, c), (d, e, f) in product(family, repeat=2):
                    z = (a, d)
                    h, l = colors[z, (b, e), s], colors[z, (c, f), t]
                    table[z, h, l] += 1
                direct.update(table)
                for i in range(3):
                    hits = sum(v for (z, h, l), v in table.items() if (h, l) in R[z][i])
                    weighted[i] += Fraction(hits, len(family))
            assert m == n*(n-1)*(n-1-int(injective))
            assert all(v <= dense[key] for key, v in direct.items())
            if not injective:
                assert dict(direct) == dense
            for i, B in enumerate((1, 1, 2)):
                cap = sum(arrays[s][z, h]*arrays[t][z, l] for z in R for h, l in R[z][i])
                hits = sum(v for (z, h, l), v in direct.items() if (h, l) in R[z][i])
                assert hits <= cap
                if not injective:
                    assert hits == cap
                assert 2*cap <= B*(energies[s]+energies[t])
                q = weighted[i]/m
                assert 0 <= q <= 1 and (q*m)**2 <= H*hits
                checks += 1
    print(name, "points", n, "comparisons", total, "scale_energies",
          energies[1], energies[-1], "relation_checks", checks)
    return energies


if __name__ == "__main__":
    check(tuple(product(range(4), repeat=2)), "grid")
    check(tuple((i, 0) for i in range(8)), "line")
    P = ((0, 0), (1, 0), (0, 1), (1, 1), (2, 1), (3, 2),
         (-1, 2), (4, 0), (5, 3), (2, -2), (-2, -1))
    E = check(P, "irregular")
    assert E[1] != E[-1]
    print("PASS")
