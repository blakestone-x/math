"""Finite residue checks for spread-sieve.md. Standard library, integer counts."""
from collections import Counter
from itertools import product
from math import gcd, prod


def divisors(n):
    return [i for i in range(1, n + 1) if n % i == 0]


def obs(x, i):
    a, b = x
    return (a + 2 * b + 1, 3 * a + b - 1)[i]  # dependent mod 5


def extract():
    # T=2, all divisors of 60 available. Compare squared scores exactly.
    mod = 60
    powers = (4, 3, 5)
    primes = (2, 3, 5)
    sites = [(a, b) for a, b in product(range(mod), repeat=2)
             if (a % 3 == b % 3 == 0 or a % 5 == b % 5 == 1)
             and (a + b) % 4 != 3]
    left = sites
    classes = []
    checked = 0
    while left:
        best = max((l**3 * count**2, l, c)
                   for l in divisors(mod)
                   for c, count in Counter((a % l, b % l) for a, b in left).items())
        score, l, c = best
        group = [(a, b) for a, b in left if (a % l, b % l) == c]
        left = [(a, b) for a, b in left if (a % l, b % l) != c]
        assert score == l**3 * len(group)**2
        exposed = [p for p in primes if l % p == 0]
        for p in exposed:
            assert len({tuple(obs(y, i) % p for i in (0, 1)) for y in group}) == 1
        for s in divisors(mod):
            if gcd(s, l) != 1:
                continue
            counts = Counter((a % s, b % s) for a, b in group)
            assert max(counts.values())**2 * s**3 <= len(group)**2
            parts = [gcd(q, s) for q in powers if gcd(q, s) > 1]
            for sides in product((0, 1), repeat=len(parts)):
                def key(y):
                    return tuple(obs(y, i) % q for i, q in zip(sides, parts))
                assert set(Counter(map(key, product(range(s), repeat=2))).values()) == {s}
                assert max(Counter(map(key, group)).values())**2 * s <= len(group)**2
                checked += 1

        # Check W'=W_off * 1_{D^c} including a tested exposed prime.
        good = 0
        for x in product(range(12), repeat=2):
            excluded = any((obs(x, i) - obs(group[0], i)) % p == 0
                           for p in exposed for i in (0, 1))
            for y in group:
                agree = [obs(x, i) - obs(y, i) for i in (0, 1)]
                direct = (all(agree[0] % p for p in primes) and
                          all(t % p for t in agree for p in exposed))
                off = all(agree[0] % p for p in primes if p not in exposed)
                assert direct == (off and not excluded)
                good += direct
        classes.append((l, len(group), good))
    assert sum(size for _, size, _ in classes) == len(sites)
    assert len({l for l, _, _ in classes}) >= 2
    print("extracted (modulus, size, passing pairs)", classes)
    print("scalar comparison tests", checked)


def moments():
    # Centered expansion with an auxiliary congruence mod 4. Each term has
    # common denominator prod(primes)*len(targets) after averaging the shifts.
    primes = (3, 5, 7)
    targets = [(a, b) for a, b in product(range(13), repeat=2)
               if (a*a + b) % 5 in (0, 2, 3)]
    masks = range(1 << len(primes))
    terms = []
    for x in range(4 * prod(primes)):
        row = [0] * len(masks)
        hits = 0
        for y in targets:
            if (x - obs(y, 1)) % 4:
                continue
            diff = x - obs(y, 0)
            hits += all(diff % p for p in primes)
            for m in masks:
                row[m] += prod(1 - p * (diff % p == 0) if m >> i & 1 else p - 1
                               for i, p in enumerate(primes))
        assert sum(row) == hits * prod(primes)
        terms.append(row)
    for m in masks[1:]:
        for i, p in enumerate(primes):
            if m >> i & 1:
                step = len(terms) // p
                for r in range(step):
                    assert sum(terms[x][m] for x in range(r, len(terms), step)) == 0

    # Select only ordered tuples without singleton primes in the fourth moment.
    direct = sum(sum(row[1:])**4 for row in terms)
    restored = count = 0
    for ms in product(masks[1:], repeat=4):
        if all(sum((m >> i) & 1 for m in ms) != 1 for i in range(len(primes))):
            count += 1
            restored += sum(row[ms[0]] * row[ms[1]] * row[ms[2]] * row[ms[3]]
                            for row in terms)
    assert direct == restored and direct > 0
    print("fourth moment numerator", direct, "eligible tuples", count, "of", 7**4)


if __name__ == "__main__":
    extract()
    moments()
