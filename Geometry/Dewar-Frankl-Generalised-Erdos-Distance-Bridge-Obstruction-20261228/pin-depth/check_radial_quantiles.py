"""Finite checks for radial-quantiles.md. Run with python3 -I and assertions."""

from collections import Counter, defaultdict
from fractions import Fraction
from itertools import combinations, permutations, product
from math import erfc, exp, factorial, isqrt, log, prod, sqrt

if not __debug__:
    raise RuntimeError("Enable assertions")


def sqnorm(x, y):
    return x * x + y * y


def norm2(u, v):
    return sqnorm(u[0] - v[0], u[1] - v[1])


def order(d, p):
    t = 0
    assert d
    while d % p == 0:
        t += 1
        d //= p
    return t


def check_ideals():
    radius = 30
    points = [(x, y) for x, y in product(range(-radius, radius + 1), repeat=2)
              if 0 < sqnorm(x, y) <= radius ** 2]
    counts = Counter(sqnorm(x, y) for x, y in points)
    split = [p for p in range(5, radius ** 2 + 1, 4)
             if all(p % j for j in range(2, isqrt(p) + 1))]
    roots = {p: next(t for t in range(p) if (t * t + 1) % p == 0) for p in split}
    tests = 0
    for s in range(4):
        def f(a, b):
            return (a + b + 1) ** s if min(a, b) >= 0 else 0

        def g(a, b):
            return f(a, b) - f(a - 1, b) - f(a, b - 1) + f(a - 1, b - 1)

        assert g(1, 0) + g(0, 1) == 2 * (2 ** s - 1)
        for x, y in points:
            d = sqnorm(x, y)
            local = {}
            for p in split:
                if d % p:
                    continue
                # Hensel lift a square root of -1 and count each side.
                e = order(d, p)
                mod, root = p, roots[p]
                a = b = 0
                for _ in range(e):
                    a += (x - root * y) % mod == 0
                    b += (x + root * y) % mod == 0
                    root -= ((root * root + 1) // mod * pow(2 * root, -1, p) % p) * mod
                    mod *= p
                    assert (root * root + 1) % mod == 0
                assert a + b == e
                local[p] = sum(g(i, j) for i in range(a + 1) for j in range(b + 1))
            assert counts[d] % 4 == 0
            value = (counts[d] // 4) ** s
            assert prod(local.values()) == value
            for p in local:
                assert prod(v for q, v in local.items() if q != p) * (order(d, p) + 1) ** s == value
            tests += 1 + len(local)
    print("Signed displacements", len(points), "squared radii", len(counts))
    print("Ideal expansions including omissions", tests)


def check_saddle():
    W = 100

    def equation(t):
        lam = exp(t)
        b = t * sqrt(lam * W)
        psi = exp(0.5 * b * b) * 0.5 * erfc(b / sqrt(2))
        return W * (1 - lam + lam * t) - log(psi)

    previous = 0
    print("Finite saddle with W = 100 (floating point)")
    for T in (1, 2, 5, 10, 20, 40, 80):
        lo, hi = 0, 1
        assert equation(lo) < T < equation(hi)
        for _ in range(60):
            mid = (lo + hi) / 2
            if equation(mid) < T:
                lo = mid
            else:
                hi = mid
        assert lo > previous and abs(equation(lo) - T) < 1e-10
        previous = lo
        print(f"T = {T:2d}   t = {lo:.8f}   center = {W * exp(lo):.8f}")


def check_grids():
    m = 3
    grid = list(product(range(m), repeat=2))
    tested = 0
    print("3 by 3 square. Columns give size, minimum edge, 2-star and endpoint path")
    for n in range(3, m ** 2 + 1):
        rows = []
        for a in grid:
            rest = [v for v in grid if v != a]
            counts = Counter(norm2(a, v) for v in rest)
            classes = sorted(counts.values(), reverse=True)
            optimum = next(j for j in range(1, len(classes) + 1)
                           if sum(classes[:j]) >= n - 1)
            for chosen in combinations(rest, n - 1):
                P = (a,) + chosen
                radii = {x: {norm2(x, y) for y in P if x != y} for x in P}
                total = len(set.union(*radii.values()))
                edge = len(radii[a])
                stars = {(norm2(a, y), norm2(a, z)) for y, z in permutations(chosen, 2)}
                paths = {(norm2(a, y), norm2(y, z)) for y, z in permutations(chosen, 2)}
                best = defaultdict(int)
                for y in chosen:
                    r = norm2(a, y)
                    best[r] = max(best[r], len(radii[y]) - 1)
                assert sum(best.values()) <= len(paths) <= edge * total
                assert edge * (edge - 1) <= len(stars) <= edge ** 2
                rows.append((edge, len(stars), len(paths)))
                tested += 1
            # Compare the largest-class prescription to all subsets at this pin.
            nr = factorial(m * m - 1) // (factorial(n - 1) * factorial(m * m - n))
            assert optimum == min(v[0] for v in rows[-nr:])
        print(n, *map(min, zip(*rows)))
    print("Prescribed sets tested", tested)


def check_sieve():
    sides = [(5, 2), (13, 5), (17, 4)]
    for p, r in sides:
        assert (r * r + 1) % p == 0
    side = prod(p for p, r in sides)
    # One complete tile. Categorize each location by its three split residues.
    hist = Counter(tuple((x - r * y) % p for p, r in sides)
                   for x, y in product(range(side), repeat=2))
    assert len(hist) == side and set(hist.values()) == {side}
    pins = [(0, 0), (2, 1), (5, 1), (4, 1), (65, 0), (65, 65)]
    residues = [tuple((x - r * y) % p for p, r in sides) for x, y in pins]
    assumed = prod(Fraction(p - 1, p) for p, r in sides)
    pair_sum = Fraction()
    for a, b in product(residues, repeat=2):
        joint = prod(Fraction(p - len({x, y}), p) for (p, r), x, y in zip(sides, a, b))
        count = sum(v for t, v in hist.items()
                    if all(z != x and z != y for z, x, y in zip(t, a, b)))
        assert Fraction(count, side * side) == joint
        paired = prod(Fraction(p, p - 1) for (p, r), x, y in zip(sides, a, b) if x == y)
        assert joint <= assumed ** 2 * paired
        pair_sum += joint
    variance = pair_sum / len(pins) ** 2 - assumed ** 2
    hits = {t: sum(all(z != x for z, x in zip(t, a)) for a in residues) for t in hist}
    assert variance == sum(v * (Fraction(hits[t], len(pins)) - assumed) ** 2
                           for t, v in hist.items()) / (side * side)
    print("Complete tile size", side * side, "avoidance", assumed, "variance", variance)


def dual_pairs(p, r):
    zero = (0, 0)
    lines = {zero}
    for t in range(1, p):
        lines.add((t, t * r % p))
        lines.add((t, -t * r % p))
    assert len(lines) == 2 * p - 1
    return lines


def check_fibers():
    zero = (0, 0)
    maps = 0
    for p, root in ((5, 2), (13, 5), (17, 4), (29, 12)):
        assert (root * root + 1) % p == 0
        lines = dual_pairs(p, root)
        for k, ell in product(range(1, 5), range(-3, 4)):
            if (k * k + ell * ell) % p == 0:
                continue
            fibers = [Counter() for _ in range(3)]
            zero_long = set()
            for xi, eta in product(lines, repeat=2):
                x, y = xi
                a, b = eta
                total = ((x + a) % p, (y + b) % p)
                short = (((2*x+a)*k + (2*y+b)*ell) % p, (a*ell-b*k) % p)
                long = ((2*k*x + k*a - ell*b) % p, (2*k*y + k*b + ell*a) % p)
                if short == zero:
                    assert xi == eta == zero
                if long == zero:
                    assert total not in zero_long
                    zero_long.add(total)
                    if total != zero:
                        assert xi != zero and eta != zero
                beta = p ** ((xi == zero) + (eta == zero))
                for f, value in zip(fibers, (total, short, long)):
                    f[value] += beta
            for f in fibers:
                assert f[zero] <= p*p + 4*p
                assert max(count for key, count in f.items() if key != zero) <= 8*p
            maps += 3
    print("Weighted dual-line maps tested", maps)


def check_chords():
    # One split prime. F_+ counts both side hits and w_+ excludes the first.
    p, r = 5, 2
    points = [(x, y) for x, y in product(range(-2, 3), repeat=2)
              if (x, y) != (0, 0) and (x, y) != (1, 1)]
    c = {v: 1 + (v == (0, 0)) for v in dual_pairs(p, r)}
    d = {(t, r * t % p): (p - 1 if t == 0 else -1) for t in range(p)}
    count = total = 0
    hist = Counter()
    for y, other in permutations(points, 2):
        if sqnorm(*y) != sqnorm(*other):
            continue
        count += 1
        u, v = other[0] - y[0], other[1] - y[1]
        for z in points:
            t1, t2 = z[0] + u, z[1] + v
            w1, w2 = z[0] - y[0], z[1] - y[1]
            hits = ((t1 + r*t2) % p == 0) + ((t1 - r*t2) % p == 0)
            total += hits * ((w1 + r*w2) % p != 0)
            for (x, j), ca in c.items():
                for (a, b), db in d.items():
                    phase = ((x+a)*z[0] + (j+b)*z[1]
                             + x*u + j*v - a*y[0] - b*y[1])
                    hist[phase % p] += ca * db
    # All nonconstant powers have equal coefficients and sum to minus one.
    assert len({hist[j] for j in range(1, p)}) == 1
    assert hist[0] - hist[1] == total * p*p
    print("Ordered chords", count, "weighted translation count", total)


if __name__ == "__main__":
    check_ideals()
    check_saddle()
    check_grids()
    check_sieve()
    check_fibers()
    check_chords()
    print("All finite checks passed.")
