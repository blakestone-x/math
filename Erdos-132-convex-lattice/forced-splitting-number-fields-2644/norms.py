"""Real-quadratic instances of the forced-splitting test (2644).

Standard-library only.  Run with assertions enabled; no analytic bound
or local-to-global theorem is assumed for the positive witnesses.  Each
allowed t before the first success must have a proved obstruction; the
program stops, rather than treating a search miss as an obstruction.
"""
from collections import Counter
from hashlib import sha256
from itertools import product
from math import isqrt

LIMIT = 100000
TS = tuple(t for t in range(1, 43) if 42 % t == 0)


def prime_divisors(n):
    factors = [[] for _ in range(n + 1)]
    for p in range(2, n + 1):
        if not factors[p]:
            for j in range(p, n + 1, p):
                factors[j].append(p)
    return factors


# Primitive triples modulo 16, compressed to triples of squares.
triples = {(x*x % 16, y*y % 16, z*z % 16)
           for x, y, z in product(range(16), repeat=3) if (x | y | z) & 1}
bad2 = {(u, v) for u, v in product(range(16), repeat=2)
        if not any((x - u*y + v*z) % 16 == 0 for x, y, z in triples)}


def obstruction(d, t, divisors):
    if (d % 16, t % 16) in bad2:
        return 2
    for p in sorted(set(divisors[d] + divisors[t]) - {2}):
        if d % p == 0 and t % p == 0:
            unit = (d // p) * (t // p)
        elif d % p == 0:
            unit = -t
        else:
            unit = d
        assert unit % p
        if pow(unit, (p - 1) // 2, p) == p - 1:
            return p
    return None


def witness(d, t):
    for y in range(1, isqrt(t) + 1):
        for z in range(1, min(isqrt(d), isqrt(d*y*y // t)) + 1):
            x = isqrt(d*y*y - t*z*z)
            if x*x - d*y*y == -t*z*z:
                return x, y, z
    raise ArithmeticError(('unclassified; increase search', d, t))


def census():
    assert __debug__
    factors = prime_divisors(LIMIT)
    counts, ruled_out = Counter(), Counter()
    left, digest = [], sha256()
    for D in range(5, LIMIT + 2):
        if D - 1 in (100, 1000, 10000, LIMIT):
            print('through', D - 1, 'witnessed', sum(counts.values()),
                  'residual', len(left), 'total', sum(counts.values()) + len(left))
        if D > LIMIT:
            break
        if D % 4 == 1:
            d = D
        elif D % 4 == 0 and (D // 4) % 4 in (2, 3):
            d = D // 4
        else:
            continue
        if any(d % (p*p) == 0 for p in factors[d]):
            continue
        assert d > 1 and D == (d if d % 4 == 1 else 4*d)
        for t in TS:
            p = obstruction(d, t, factors)
            if p is not None:
                digest.update(f'{D} {d} {t} obstruction {p}\n'.encode('ascii'))
                ruled_out[t] += 1
                continue
            x, y, z = witness(d, t)
            assert z > 0 and x*x - d*y*y == -t*z*z
            counts[t] += 1
            digest.update(f'{D} {d} {t} witness {x} {y} {z}\n'.encode('ascii'))
            break
        else:
            left.append(D)
    print('first witnesses', [(t, counts[t]) for t in TS])
    print('earlier or residual obstructions', [(t, ruled_out[t]) for t in TS])
    print('first ten residual discriminants', left[:10])
    print('classification SHA256', digest.hexdigest())
    print('residual set SHA256', sha256(''.join(f'{D}\n' for D in left).encode('ascii')).hexdigest())
    return left


if __name__ == '__main__':
    census()
