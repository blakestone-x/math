"""Exact diagnostics for few-progressions.md and rows-more.md, Python 3.10+.

These check finite identities, not asymptotic constants or distribution results.
"""
from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import combinations, product

if not __debug__:
    raise SystemExit("Assertions must be enabled.")


def rank(rows):
    rows = [list(map(F, row)) for row in rows]
    i = 0
    for j in range(len(rows[0])):
        k = next((k for k in range(i, len(rows)) if rows[k][j]), None)
        if k is None:
            continue
        rows[k], rows[i] = rows[i], rows[k]
        pivot = rows[i][j]
        rows[i] = [x/pivot for x in rows[i]]
        for k in range(i + 1, len(rows)):
            rows[k] = [x-rows[k][j]*y for x, y in zip(rows[k], rows[i])]
        i += 1
    return i


def check_conics():
    # Two unrelated conics. The Pell orbit tests the nonsquare case.
    pell = [(1, 0)]
    for _ in range(8):
        t, u = pell[-1]
        pell.append((3*t + 4*u, 2*t + 3*u))
    assert all(t*t - 2*u*u == 1 for t, u in pell)
    split = [(t, u) for t, u in product(range(401), repeat=2) if t*t-u*u == 720]
    assert len(split) >= 5
    nchecks = 0
    for points in (pell, split):
        # Independently translate both progression parameters.
        rows = [(t*t, u*u, t, u, 1) for x, y in points
                for t, u in [(x+11, y-3)]]
        for chosen in combinations(rows, 5):
            assert rank(chosen) == 4
            nchecks += 1
    print("five-solution rank checks", nchecks)


def normalize(line):
    a, b, c = line
    if not (a or b):
        return None
    divisor = a or b
    return tuple(x/divisor for x in line)


def crossing(first, second):
    a, b, c = first
    d, e, f = second
    det = a*e-b*d
    return ((b*f-e*c)/det, (d*c-a*f)/det) if det else None


def signed(line, point):
    a, b, c = line
    x, y = point
    return a*x+b*y+c


def check_bisectors():
    normals = [(1, 0), (0, 1), (F(3, 5), F(4, 5)), (F(-4, 5), F(3, 5))]
    lines = [tuple(map(F, (a, b, c))) for a, b in normals for c in (-1, 0, 1)]
    groups = []
    for i, (a, b, c) in enumerate(lines):
        assert a*a+b*b == 1
        pts = [(-a*c - b*t, -b*c + a*t) for t in range(40, 51+i % 4)]
        assert all(signed(lines[i], p) == 0 for p in pts)
        groups.append(pts)
    R, n = len(groups), sum(map(len, groups))
    assert n == len(set().union(*groups))
    weights = Counter()
    for i, j in combinations(range(R), 2):
        for sign in (-1, 1):
            bisector = normalize(tuple(a+sign*b for a, b in zip(lines[i], lines[j])))
            if bisector:
                weights[bisector] += min(len(groups[i]), len(groups[j]))
    assert weights.total() <= (R-1)*n and max(weights.values())*2 <= n
    candidates = set(crossing(l, r) for l, r in combinations(weights, 2)) - {None}
    exceptional, checked, charged = 0, 0, 0
    for point in candidates:
        incident = [w for l, w in weights.items() if signed(l, point) == 0]
        W = sum(incident)
        if W >= n:
            exceptional += 1
            paid = W*W - sum(w*w for w in incident)
            assert 2*paid >= n*n
            charged += paid
        heights = [abs(signed(l, point)) for l in lines]
        equal = [(i, j) for i, j in combinations(range(R), 2) if heights[i] == heights[j]]
        assert W >= sum(min(len(groups[i]), len(groups[j])) for i, j in equal)
        x, y = point
        counts = [Counter((a-x)**2+(b-y)**2 for a, b in pts) for pts in groups]
        assert all(max(c.values()) <= 2 for c in counts)
        repeated = sum(2*v*counts[j][r] for i, j in equal for r, v in counts[i].items())
        assert repeated <= 4*W
        checked += 1
    assert charged <= weights.total()**2 and 0 < exceptional <= 2*(R-1)**2
    print("supports", R, "points", n, "bisectors", len(weights),
          "crossings", checked, "exceptional", exceptional)


def valuation(x, p):
    assert x
    n, d = abs(x.numerator), x.denominator
    v = 0
    while n % p == 0:
        v += 1
        n //= p
    while d % p == 0:
        v -= 1
        d //= p
    return v


def gaussian_root(p):
    # One split prime of Q(i), to sufficient precision for this fixture.
    root = next(k for k in range(p) if (k*k+1) % p == 0)
    mod = p
    for _ in range(11):
        root = next(k for k in range(root, mod*p, mod) if (k*k+1) % (mod*p) == 0)
        mod *= p
    return root


def check_shifts():
    total = visible = ratios = changed = 0
    for p in (5, 13, 17):
        i = gaussian_root(p)
        solutions = defaultdict(list)
        choices = defaultdict(set)
        for num, den, j, k in product(range(1, p+1), [p], range(-5, 6), range(-3*p, 3*p+1)):
            if not k:
                continue
            a = F(num, den) + j
            b = F(k, p)
            r = a*a+b*b
            m = valuation(r, p)
            l, u = valuation(a+i*b, p), valuation(a-i*b, p)
            assert max(l, u) < 10 and l+u == m
            hit = int(a.denominator % p == 0)
            d0 = min(F(m, 2), 0)
            assert abs(l-d0) <= max(l, 0) + hit
            if l != u:
                assert min(l, u) >= -hit
            solutions[r].append((l, hit))
            # With no integral side ignore the padded deletion. This tests
            # a larger surviving family than the sieve needs to retain.
            selected = (l if not hit or l >= 0 else u)
            if selected < 1:
                choices[r].add((l, u))
                if m == -1:
                    assert hit and (l, u) in ((0, -1), (-1, 0))
                    visible += 1
                elif m < 0:
                    assert l == u
                else:
                    assert l == 0 and not hit
            total += 1
        for r, orders in choices.items():
            if len(orders) > 1:
                assert valuation(r, p) == -1 and len(orders) == 2
                changed += 1
        for group in solutions.values():
            for (l, h), (v, g) in product(group, repeat=2):
                assert max(0, l-v) <= max(0, l)+h+g
                ratios += 1
    assert visible and changed
    print("split-prime arms", total, "ratio checks", ratios,
          "visible arms", visible, "ambiguous radii", changed)


if __name__ == "__main__":
    check_conics()
    check_bisectors()
    check_shifts()
    print("PASS")
