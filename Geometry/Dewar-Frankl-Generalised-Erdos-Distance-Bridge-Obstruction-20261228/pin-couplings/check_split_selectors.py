"""Exact finite diagnostics for split-selectors.md. Run with assertions on."""

from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import combinations, product
from math import gcd, isqrt


def order_tests():
    checks = paid = tested = 0
    for k in range(1, 8):
        for total in range(25):
            for i, j in product(range(total+1), repeat=2):
                b = (i, total-i)
                c = (j, total-j)
                r = abs(i-j)
                s = max(abs(min(u, k)-min(v, k)) for u, v in zip(b, c))
                assert s <= r
                if r > s:
                    assert max(i, j) >= k+r-s
                    assert total-min(i, j) >= k+r-s
                    paid += 1
                if max(i, j) <= k:
                    assert s == r
                    tested += 1
                checks += 1
    print("order pairs", checks, "with extra agreement", paid, "passing", tested)


def lift_counts(p, k, r, unit, reverse):
    """Pin at zero by translation. Expand side 0, or 1 in reverse."""
    m, scale = p**k, p**r
    table = Counter()
    for value in range(m*scale):
        if value % scale:
            continue
        expanded = value // scale * unit % m
        for other in range(m):
            u = (value % m, other)
            v = (expanded, other * scale * pow(unit, -1, m) % m)
            if reverse:
                u, v = v[::-1], u[::-1]
            table[u, v] += 1
    return table


def lifts():
    count = many = extra = 0
    p = 5
    for k, r, unit in product((1, 2, 3), (1, 2, 3, 4), (1, 2)):
        m = p**k
        forward = lift_counts(p, k, r, unit, False)
        backward = lift_counts(p, k, r, unit, True)
        assert forward == backward
        orders = {v: sum(v % (p**j) == 0 for j in range(1, k+1))
                  for v in range(m)}
        weight = {a: 1+(3*a[0]+2*a[1]) % 13 for a in product(range(m), repeat=2)}
        mass = sum(w*weight[z] for (z, y), w in forward.items())
        changed = sum(w*weight[y]*F(weight[z], weight[y])
                      for (z, y), w in backward.items())
        assert mass == changed
        buckets = [Counter(), Counter()]
        for (z, y), w in forward.items():
            s = max(abs(orders[a]-orders[b]) for a, b in zip(z, y))
            for book, pair in zip(buckets, (z, y)):
                book[pair, s] += w
            extra += s < r
        for book in buckets:
            for (_, s), w in book.items():
                # Lift denominator p^r and upper bound p^{s-r}.
                assert w <= p**s
                many += w > 1
        count += len(forward)
    assert many and extra
    print("lifted label pairs", count, "multiple alternatives", many,
          "with extra agreement", extra)


def cuts():
    n = 5
    pairs = list(combinations(range(n), 2))
    subsets = [[i for i in range(n) if m >> i & 1] for m in range(1, 1 << n)]
    checked = 0
    for mask in range(1, 1 << len(pairs)):
        edges = {pair for i, pair in enumerate(pairs) if mask >> i & 1}
        if mask % 3 == 0:
            edges.add((0, 0))

        def e(a):
            return sum((min(i, j), max(i, j)) in edges for i, j in product(a, repeat=2))

        gamma = F(e(range(n)), 2*n*n)
        t = max(subsets, key=lambda a: F(e(a), len(a))-gamma*len(a))
        assert len(t) >= gamma*n
        for j in subsets:
            if len(j) < len(t) and set(j) <= set(t):
                other = set(t)-set(j)
                assert e(t)-e(j)-e(other) >= 2*gamma*len(j)*len(other)
                checked += 1
    print("graphs", (1 << len(pairs))-1, "maximizer cuts", checked)


def rotations(limit):
    for x in range(1, isqrt(limit)+1):
        for y in range(isqrt(limit-x*x)+1):
            q = x*x+y*y
            if q % 2 == 0 or gcd(x, y) != 1:
                continue
            a, b = x*x-y*y, -2*x*y
            for _ in range(4):
                yield q, a, b, x, y
                a, b = -b, a


def shifted_spacing():
    cases = peeled = tiny = 0
    for h, c, e in [(5, 3, 4), (25, -7, 24), (13, 5, -12)]:
        groups = defaultdict(list)
        for q, x, y, b, d in rotations(500):
            re, im = c*x-e*y, c*y+e*x
            if re == h*q or gcd(re, im, h*q) > 1:
                continue
            assert re**2 + im**2 == (h*q)**2
            D = 2*(h*q-re)
            for f in (5, 13, 17, 25, 29, 37):
                if D % (f*f):
                    continue
                assert f*f <= 4*h*q and (re-h*q) % f == im % f == 0
                tiny += f*f > 4*q
                groups[f, 1, 0].append((q, x, y))
                for p, root in ((5, 2), (13, 5), (17, 4), (29, 12)):
                    if q % p == 0 and h % p:
                        groups[f, p, (b+d*root) % p == 0].append((q, x, y))
        for (f, divisor, _), group in groups.items():
            for (q, x, y), (r, z, w) in combinations(group, 2):
                assert (f*divisor)**2*q*r <= (x*r-z*q)**2+(y*r-w*q)**2
                cases += 1
                peeled += divisor > 1
    assert peeled and tiny
    print("shifted spacings", cases, "also peeling tail", peeled,
          "singularities beyond unshifted cutoff", tiny)


def arithmetic():
    assert F(1, 1024)-F(2, 4096) == F(1, 2048)
    assert F(1, 100) + F(2, 409600) < F(9, 400)
    assert F(9, 20)-F(9, 50) > F(1, 10)
    assert F(9, 100)-F(3, 40) == F(3, 200)
    assert F(4, 5)-F(1, 4)-F(1, 40) > F(9, 20)
    strings = list(product((0, 1), repeat=6))
    shifts = Counter()
    for x in strings:
        for y in strings:
            count = sum(x[i:i+2] != y[i:i+2] for i in range(0, 6, 2))
            # At R >= 6 each selector prime is <= R^2.
            assert 2*count*4096 <= 2*8192*max(sum(x), sum(y))
            shifts[count] += 1
    print("selector triples up to bit flips", dict(sorted(shifts.items())))
    print("parameter margins positive")


if __name__ == "__main__":
    order_tests()
    lifts()
    cuts()
    shifted_spacing()
    arithmetic()
