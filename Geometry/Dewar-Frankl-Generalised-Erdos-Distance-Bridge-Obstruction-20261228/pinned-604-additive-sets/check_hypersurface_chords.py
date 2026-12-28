"""Exact finite diagnostics for hypersurface-chords.md. Run with Python 3.10+."""

from collections import Counter, defaultdict
from fractions import Fraction as Q
from functools import cmp_to_key
from itertools import product
from math import comb


def rank(rows):
    pivots = {}
    for row in rows:
        w = list(map(Q, row))
        for j in range(len(w)):
            if w[j] == 0:
                continue
            if j not in pivots:
                pivots[j] = [v / w[j] for v in w]
                break
            w = [v - w[j] * q for v, q in zip(w, pivots[j])]
    return len(pivots)


def projection():
    # T=(a,b), U=a^2+b^2+ic, V=U+a, lying on V-U-a=0.
    # A special phase of the real projection has its own quadratic equation.
    e = 3
    data = list(product(range(e + 1), repeat=3))
    powers = [p for p in data if sum(p) <= e]
    assert len(powers) == comb(3 + e, 3)
    ranks = []
    for r, s in [(1, 0), (0, 1), (3, 4), (-4, 3)]:
        rows = []
        for a, b, c in data:
            u = r * (a * a + b * b) - s * c
            rows.append([a**i * b**j * u**k for i, j, k in powers])
        ranks.append(rank(rows))
    assert 0 < ranks[0] < len(powers) and ranks[1:] == [len(powers)] * 3
    print(f"Projection to three real coordinates, degree {e}, ranks {ranks}")


def exceptional():
    # The operator (U-u)d_U-(V-v)d_V on UV-1 gives vU-uV.
    # It vanishes identically on that factor precisely at u=v=0.
    sites = [(a, a**3) for a in range(-4, 5)]
    roots = [Q(i) for i in range(-10, 11) if i]
    zero_pins = [(u, v) for u, v in sites if all(v*w - u/w == 0 for w in roots)]
    assert zero_pins == [(0, 0)]

    # At pin 0 use F=p(T)+U(UV-1), with p(T)=T^2-1 or T_1.
    # D_0 F is U(UV-1) and is not a multiple of F. A product of
    # circles or just two vertical sections may still lie in the zero set.
    unit = [(Q(1-i*i, 1+i*i), Q(2*i, 1+i*i)) for i in range(-8, 9)]
    vertical = []
    for choice in (0, 1):
        count = 0
        for x, y in unit:
            p = x*x+y*y-1 if choice == 0 else x
            values = []
            for w in roots:
                u, v = w, 1/w
                f = p + u*(u*v-1)
                df = u*(2*u*v-1) - v*u*u
                assert df == u*(u*v-1)
                values.append((f, df))
            if all(f == 0 for f, _ in values):
                assert all(df == 0 for _, df in values)
                count += 1
        vertical.append(count)
    assert vertical == [len(unit), 2]
    print(f"Exceptional pins {zero_pins}, vertical samples {vertical} of {len(unit)}")


def sign(x):
    return int(x > 0) - int(x < 0)


def branches():
    # F=U+V-2T_1 and radii 1 at the origin. W=x-i*eta*y,
    # x=(1-a^2)/(1+a^2), y=2a/(1+a^2). The projection is -Im W.
    def factors(t, eta):
        x, y = (1-t*t)/(1+t*t), 2*t/(1+t*t)
        z = eta*y
        assert x*x + z*z == 1
        return x, 5*z - 3, 3*z - 4*x

    cuts = {}
    for eta in (-1, 1):
        roots = [(Q(-1), Q(1)), (Q(eta, 3), Q(3*eta)),
                 (Q(eta, 2), Q(-2*eta))]
        for j, rs in enumerate(roots):
            assert rs[0] != rs[1] and all(factors(t, eta)[j] == 0 for t in rs)
        # Each cleared factor has degree <=2. Split also at the branch
        # collision t=0 and omit the missing chart point t=infinity.
        cuts[eta] = sorted({Q(0)} | {t for rs in roots for t in rs})
        assert len(cuts[eta]) == 7
    lists = defaultdict(list)
    for k in range(-89, 90):
        eta = 1 if k % 2 else -1
        a = Q(k, 17)
        if a in cuts[eta]:
            continue
        key = eta, sum(a > t for t in cuts[eta])
        lists[key].append((k, tuple(map(sign, factors(a, eta)))))
    overlaps = Counter()
    for entries in lists.values():
        assert len({s for _, s in entries}) == 1
        for (k, _), (j, _) in zip(entries, entries[1:]):
            overlaps.update(range(k, j))
    assert max(overlaps.values()) == 2
    assert len(lists) <= 2 * 8
    print(f"Two circle branches, isolated cuts 12, lists {len(lists)}, "
          f"maximum angular overlap {max(overlaps.values())}")


def quadratic_sign(a, b):
    # Exact sign of a + b*sqrt(2).
    if a == 0 or b == 0 or sign(a) == sign(b):
        return sign(a + b)
    return sign(a) * sign(a*a - 2*b*b)


def conjugate_grid():
    # T=(i+j*sqrt(2),k), S=(i-j*sqrt(2),k). All comparisons persist
    # and the hypersurface equation is S_2=T_2. Two branches are
    # distinguished by the sign of S_1-S_{x,1}. The three sign cuts
    # use i,j,k, all linear in T_1,T_2,S_1.
    h = 6
    points = list(product(range(h), repeat=3))
    n = len(points)
    cells = [tuple(v >= h//2 for v in p) for p in points]
    sizes = Counter(cells)
    assert len(sizes) == 8 and len(set(sizes.values())) == 1

    def diff(i, j):
        return tuple(a-b for a, b in zip(points[i], points[j]))

    def square(i, j):
        a, b, c = diff(i, j)
        return a*a+2*b*b+c*c, 2*a*b

    dist = [[square(i, j) for j in range(n)] for i in range(n)]
    counts, steps = Counter(), Counter()
    drops = arcs = circles = 0
    for x in range(n):
        rings = defaultdict(list)
        for y in range(n):
            if y != x:
                rings[dist[x][y]].append(y)

        def compare(y, z):
            a, b, c = diff(y, x)
            d, e, f = diff(z, x)
            lo_y = c < 0 or (c == 0 and quadratic_sign(a, b) < 0)
            lo_z = f < 0 or (f == 0 and quadratic_sign(d, e) < 0)
            if lo_y != lo_z:
                return int(lo_y)-int(lo_z)
            return -quadratic_sign(a*f-c*d, b*f-c*e)

        for radius, ring in rings.items():
            circles += 1
            order = sorted(ring, key=cmp_to_key(compare))
            indexed = defaultdict(list)
            for r, y in enumerate(order):
                a, b, c = diff(y, x)
                # Second squared length equals the conjugate radius.
                assert (a*a+2*b*b+c*c, -2*a*b) == (radius[0], -radius[1])
                branch = quadratic_sign(a, -b)
                if not branch:
                    drops += 1
                    continue
                indexed[branch].append((r, y))
            by_source = {}
            cover = Counter()
            for items in indexed.values():
                for (r, y), (s, z) in zip(items, items[1:]):
                    if cells[y] != cells[z]:
                        continue
                    assert y not in by_source and dist[x][y] == dist[x][z]
                    by_source[y] = z
                    cover.update(range(r, s))
                    steps[s-r] += 1
                    counts[y, z] += 1
                    arcs += 1
            assert max(cover.values(), default=0) <= 2

    assert sum(steps.values()) == sum(counts.values()) == arcs
    assert sum(k*v for k, v in steps.items()) <= 2*n*(n-1)
    assert len(counts) <= sum(v*(v-1) for v in sizes.values())
    heights = {}
    for (y, z), occ in counts.items():
        heights[y, z] = sum(row[y] == row[z] for row in dist)
        assert heights[y, z] >= occ
    threshold = 3
    lost = sum(v for v in counts.values() if v < threshold)
    assert 0 < lost < arcs and lost <= (threshold-1)*len(counts)
    print(f"Conjugate grid n={n}, circles {circles}, tangency discards {drops}")
    print(f"Same-cell comparisons {arcs}, steps {dict(sorted(steps.items()))}")
    print(f"Ordered pairs {len(counts)}, largest witness group {max(counts.values())}, "
          f"comparisons in groups of at least {threshold}: {arcs-lost}")


def powers():
    for d in (1, 3, 7):
        for delta in (Q(1), Q(1, 3), Q(2, 5)):
            rho = delta / (100*d**3)
            r = delta / (d**2*rho)
            H = delta**2 / (d**6*rho**3)
            assert r >= d and H == r**3 / delta
            assert H * (delta**2 / r**3) == delta
            assert (d**3+d**2*r)*rho <= 2*delta
            w = delta*H**2
            assert w**2/H == delta**2*H**3
    for e in range(1, 51):
        d = 1000*e**3
        assert comb(d+4, 4) > comb(4*e*d+3, 3)
    print("Threshold, moment and three-parameter dimension checks passed")


if __name__ == "__main__":
    projection()
    exceptional()
    branches()
    conjugate_grid()
    powers()
