"""Direct set computations, independent of the C++ backtrack and Lean."""
from itertools import product
from math import gcd
from random import Random


def test(p, a, half):
    n = 2*p-1
    f = [0] + list(half) + [(-x) % p for x in reversed(half)]
    k = (sum(range(p))-sum(f)) % p
    lost = diagonal = gaps = 0
    for s in range(1, n):
        row = [(f[s]+a) % p, (f[s]-a) % p]
        for i in range(1, n):
            j = (s-i) % n
            if j > i:
                row.append((f[i]+f[j]) % p)
        assert len(row) == p
        t = s*p % n
        assert (t+t) % n == s
        h = p-len(set(row))
        lost += h
        if not h:
            assert (f[s]-f[t]) % p == k
        assert row.count(k) <= 1+h
        d = 2*f[t] % p
        diagonal += d not in row
        gaps += p-len(set(row+[d]))
    assert n <= 5*lost+155 and lost == diagonal+gaps
    return lost, gaps


for p in range(2, 7):
    trials = hits = 0
    for a in range(1, p+1):
        if gcd(a, p) < a:
            continue
        for half in product(range(p), repeat=p-1):
            trials += 1
            hits += test(p, a, half)[1] == 0
    print('p', p, 'assignments', trials, 'hits', hits)

rng = Random(20261223)
for p in (80, 128, 158, 221, 473):
    # Includes n divisible by 3, 5, 7, 9, 15, and 63.
    row = [test(p, rng.randrange(p), [rng.randrange(p) for _ in range(p-1)])
           for _ in range(6)]
    print('p', p, 'n', 2*p-1, 'trials', len(row), 'min loss', min(row)[0],
          'min gaps with diagonal', min(x[1] for x in row))
