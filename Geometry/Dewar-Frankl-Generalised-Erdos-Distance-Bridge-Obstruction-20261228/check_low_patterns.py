"""Finite checks for low-patterns.md. These checks do not prove the asymptotics."""
from collections import Counter
from itertools import combinations, product
from math import gcd


def order_caps():
    tested = exceptional = 0
    for k in range(7):
        for total in range(24):
            for first, other_first in product(range(total + 1), repeat=2):
                v = (first, total - first)
                w = (other_first, total - other_first)
                if first == other_first:
                    continue
                s = int(first > other_first)
                r = w[s] - v[s]
                assert r > 0 and v[1 - s] >= r

                def passes(orders):
                    chosen = next((a for a in orders if a >= k), None)
                    return chosen is None or chosen == k

                if v[s] >= k:
                    exceptional += 1
                    assert w[s] - k >= r
                    assert not (passes(v) and passes(w))
                if passes(v) and passes(w):
                    tested += 1
                    assert v[s] < k and v[1 - s] >= 1
    print("Passing order changes", tested, "exceptional changes excluded", exceptional)


def local_digits():
    masks = units = changes = prefixes = proper = extra = 0
    for p, k in ((3, 2), (3, 3), (5, 1), (5, 2)):
        q = p**k
        for f in (0, 1):
            # Two surjective projections a, a+p^f b. For f=1 they agree mod p.
            alphabet = [sum(t * p**j for j, t in enumerate(ds))
                        for ds in product(range(2), repeat=k)]
            image = {(a, (a + p**f * b) % q)
                     for a, b in product(alphabet, repeat=2)
                     if (a + 2 * b) % 5 != 4}
            for s in (0, 1):
                masks += 1
                allowed = {(x[s], x[1 - s]) for x in image}
                for d in range(1, k + 2):
                    counts = Counter((a + (s * p**f) * b) % p**d
                                     for a, b in product(range(p**d), repeat=2))
                    assert len(counts) == p**d and set(counts.values()) == {p**d}
                for (a, b), (c, e) in product(allowed, repeat=2):
                    if a == c or (e - b) % p:
                        continue
                    j = next(j for j in range(k) if (c - a) % p**(j + 1))
                    residues = {((x - a) // p**j) * pow((c-a) // p**j, -1, p) % p
                                for x, y in allowed
                                if not (y - b) % p and not (x - a) % p**j}
                    for h in range(1, q):
                        if h % p == 0:
                            continue
                        out = ((a + h*(c-a)) % q, (b + pow(h, -1, q)*(e-b)) % q)
                        if out in allowed:
                            assert h % p in residues
                            units += 1
                    for r in range(1, k + 2):
                        for h in (1, 2):
                            changes += 1
                            zs = (a + h * p**r * (c - a)) % q
                            fiber = {y for x, y in allowed if x == zs}
                            good = set()
                            for v in range(p**r):
                                z = e - b + v*q
                                if z % p**r:
                                    continue
                                zt = (b + pow(h, -1, q) * (z // p**r)) % q
                                if zt in fiber:
                                    good.add(v)
                            extra += int(r > k and bool(good))
                            for d in range(1, r + 1):
                                prefixes += 1
                                possible = {v % p**d for v in good}
                                lo, hi = max(0, k-r), max(0, k-r+d)
                                levels = Counter(v % p**lo for v in {y % p**hi for y in fiber})
                                assert len(possible) <= max(levels.values(), default=0)
                                proper += int(0 < len(possible) < p**d)
    assert min(units, changes, prefixes, proper, extra) > 0
    print("Split-coordinate masks", masks, "unit witnesses", units,
          "changed multipliers", changes)
    print("Prefix bounds", prefixes, "nonempty proper", proper,
          "full witnesses with r > k", extra)


def larger_sieve():
    rotations = set()
    for a, b in product(range(-11, 12), repeat=2):
        if not (a or b):
            continue
        x, y, q = a*a - b*b, 2*a*b, a*a + b*b
        g = gcd(x, y, q)
        rotations.add((x//g, y//g, q//g))
    rows = sorted(rotations)
    primes = [p for p in range(5, 260, 4)
              if all(p % d for d in range(2, int(p**0.5)+1))]
    roots = {p: next(j for j in range(p) if (j*j + 1) % p == 0) for p in primes}
    table = [{p: (x + y*roots[p]) * pow(q, -1, p) % p
              for p in primes if q % p} for x, y, q in rows]
    coincidences = 0
    for i, j in combinations(range(len(rows)), 2):
        a, b, q = rows[i]
        x, y, r = rows[j]
        norm = (a*r - x*q)**2 + (b*r - y*q)**2
        hit = 1
        for p, val in table[i].items():
            if table[j].get(p) == val:
                hit *= p
                coincidences += 2
        assert norm and norm % hit == 0 and norm <= 4 * q**2 * r**2
    columns = [Counter(t[p] for t in table if p in t) for p in primes]
    cells = [v for col in columns for v in col.values()]
    assert sum(v * (v-1) for v in cells) == coincidences
    assert sum(v*v for v in cells) * len(cells) >= sum(cells)**2
    print("Gaussian rotations", len(rows), "split primes", len(primes),
          "ordered coincidences", coincidences)


if __name__ == "__main__":
    order_caps()
    local_digits()
    larger_sieve()
