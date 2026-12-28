"""Exact finite diagnostics for branching-shifts.md, Python 3.10+."""

from collections import Counter
from fractions import Fraction as Q
from itertools import combinations, combinations_with_replacement, permutations, product
from math import prod


def order(x, p=5):
    if not x:
        return 10**6  # larger than every finite order used here
    v = 0
    while x % p == 0:
        v += 1
        x //= p
    return v


def choose_center(pieces, p=5):
    # A piece is (step order, shift), in integral coordinates.
    c = 0
    for j in range(1, 1+max(r for r, _ in pieces)):
        a = p**(j-1)
        freq = Counter(s//a % p for r, s in pieces
                       if r >= j and (s-c) % a == 0)
        if not freq:
            break
        c += a*max(freq, key=freq.get)
    return c


def centers():
    types = list(product(range(1, 4), (0, 1, 5, 10, 25, 30, 55)))
    count = bad = dropped = 0
    for pieces in combinations_with_replacement(types, 4):
        c = choose_center(pieces)
        local_bad = local_dropped = 0
        for ri, a in pieces:
            d = min(ri, order(a-c))
            lost = conflict = 0
            for rj, b in pieces:
                t = min(ri, rj)
                lost += d < t
                conflict += order(a-b) < t
                local_dropped += min(d, order(b-c)) < t
            assert lost <= 2*conflict
            local_bad += conflict
        assert local_dropped <= 4*local_bad
        count += 1
        bad += local_bad
        dropped += local_dropped
    assert bad and dropped
    print("Greedy centers", count, "four-piece lists, ordered conflicts",
          bad, "ordered drops", dropped)


def classes():
    # (d, r) with fixed first entry, then actual order e or raw e=d.
    # The lifts of a nondefective small entry range over all local units.
    p = 5
    cases = tight = 0
    for e, f, k, l in product(range(3), range(3), range(3), range(3)):
        x0 = p**e if k else 0
        y0 = p**f if l else 0
        cx, cy = e+k, f+l
        gap = min(cx, cy)-min(e, f)
        assert gap >= 0
        for j in (1, 2):
            q = p**j
            xs = [x0+p**cx*t for t in range(q) if k or t % p]
            ys = [y0+p**cy*t for t in range(q) if l or t % p]
            bad = sum((x-y) % (q*p**min(cx, cy)) == 0 for x, y in product(xs, ys))
            density = Q(bad, len(xs)*len(ys))
            bound = Q(p, (p-1)*q)
            assert density <= bound
            tight += density == bound
            cases += 1
    assert tight
    print("Excess beyond the shared gap", cases, "unit/index tests, tight", tight)


def site(r, s, small):
    v = order(s)
    d = min(v, r)
    e = v if small else d
    return r, d, e, max(e, r), max(e-r, 0)


def pair(x, y):
    rx, dx, ex, cx, bx = x
    ry, dy, ey, cy, by = y
    shared = min(rx, ry)-min(dx, dy)
    local = min(cx, cy)-min(ex, ey)
    assert 0 <= local <= shared + bx*(dy < ry) + by*(dx < rx)
    return local


def precision():
    # Test a single split side. Shifting every order by -2 also exercises
    # negative orders, leaving both rotation orders and digit counts fixed.
    vals = (1, 2, 4, 5, 6, 11, 25, 26, 30, 31, 50, 75, 125, 130)
    for small in (False, True):
        table = {(r, a): tuple(i-2 for i in site(r, a, small)[:4])
                 + (site(r, a, small)[4],) for a in vals for r in range(5)}
        total = singular = saved = lost = collision = raised = 0
        for a, b, c in permutations(vals, 3):
            # u=(c-a)/(b-a), so v(1-u)=v(b-c)-v(b-a).
            d = order(b-a)-2
            s = order(c-a)-2-d
            w = order(b-c)-2-d
            assert w >= min(0, s)
            for rx, ry, rz in product(range(5), repeat=3):
                x, y, z = table[rx, a], table[ry, b], table[rz, c]
                ex, ey, ez = x[2], y[2], z[2]
                cx, cy, cz = x[3], y[3], z[3]
                jxy, jxz = pair(x, y), pair(x, z)
                old = min(x[0], y[0])-min(x[1], y[1])
                raised += jxy > old
                shared_digit = x[1] == y[1] < min(x[0], y[0]) and d > x[1]
                if jxy and not shared_digit:
                    assert d == min(ex, ey)
                collision += shared_digit
                if ez > ey:
                    lower = max(0, ez-ey-abs(s)-jxy)
                    actual = max(0, ez-min(cx+w, cy+s))
                    assert actual >= lower
                    if cy > ey:
                        assert w == ey-d
                        singular += w > 0
                        saved += w > 0 and lower > max(0, ez-cy-s)
                    lost += actual < max(0, ez-ey-abs(s))
                need = max(0, ex-max(ey, ez))
                loss = jxz if s >= 0 else jxy
                actual = max(0, ex+min(0, s)-min(cz, cy+s))
                assert actual >= need-loss
                total += 1
        assert lost and collision and singular and saved
        assert (raised > 0) == small
        print("Recorded" if small else "Clipped", "side triples", total,
              "matching defect digits", collision, "raised budgets", raised)
        print("  Singular defective inputs", singular, "rescued by pin coefficient",
              saved, "loss from naive forward depth", lost)


def colors():
    core = (5, 13, 17, 29)
    k = len(core)
    pair_primes = dict(zip(combinations(range(k), 2), (41, 53, 61, 73, 89, 97)))
    sites = []
    for color in range(k):
        # CRT with the color-dependent nonzero digits.
        a, mod = 0, prod(core)
        for (i, j), p in pair_primes.items():
            if color in (i, j):
                digit = 1 if i == color else 2
                a += mod*((digit-a)*pow(mod, -1, p) % p)
                mod *= p
        for mask in product((0, 1), repeat=k):
            step = mod//prod(core)*prod(q**e for q, e in zip(core, mask))
            sites.append((color, step, a))

    count = 0
    for (i, g, a), (j, h, b) in product(sites, repeat=2):
        if i == j:
            continue
        drop = failures = 0
        for p in (*core, *pair_primes.values()):
            t = min(order(g, p), order(h, p))
            gap = t-min(t, order(a, p), order(b, p))
            drop += 2*gap
            failures += order(a-b, p) < t
            if gap:
                assert order(a-b, p) == 0 and p == pair_primes[tuple(sorted((i, j)))]
        assert drop == 2 and failures == 1
        count += 1
    assert count == len(sites)**2*(k-1)//k
    print("Colors", k, "pieces", len(sites), "incompatible ordered pairs",
          count, "all with budget 2 and distinct defect digits")


if __name__ == "__main__":
    centers()
    classes()
    precision()
    colors()
