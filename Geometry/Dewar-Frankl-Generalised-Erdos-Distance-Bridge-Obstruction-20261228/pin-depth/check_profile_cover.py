"""Exact finite checks for profile-cover.md."""
from collections import Counter
from fractions import Fraction as F
from itertools import combinations, product
from math import ceil, log
from random import Random


def kernel():
    n = 25
    shifts = totals = 0
    for stride in (1, 5):
        for A in range(n):
            if A % 5 in (0, 1):
                continue
            B = (1-A) % n
            for h in range(stride):
                M = tuple(range(h, n, stride))
                rows = (Counter(), Counter(), Counter())
                for y, z in product(M, repeat=2):
                    x = ((z-B*y)*pow(A, -1, n)) % n
                    assert x in M
                    agree = (z-y) % (5*stride) == 0
                    assert agree == ((y-x) % (5*stride) == 0)
                    if agree:
                        for row, v in zip(rows, (x, y, z)):
                            row[v] += 1
                    totals += 1
                for row in rows:
                    assert all(5*row[v] == len(M) for v in M)
                shifts += 1
    print('Endpoint kernels', shifts, 'reverse relation checks', totals)


def assignments():
    rng = Random(5624)
    points = [frozenset(rng.sample(range(500), rng.randint(2, 10)))
              for _ in range(40)]
    points += [p ^ frozenset(rng.sample(range(500), 2)) for p in points]
    points += [p ^ frozenset(rng.sample(range(500), 1)) for p in points]
    points = list(dict.fromkeys(points))
    s = 1
    reps, center = [], {}
    for v in points:
        a = next((w for w in reps if len(v ^ w) <= 2*s), None)
        if a is None:
            reps.append(v)
            a = v
        center[v] = a
    assert all(len(a ^ b) > 2*s for a, b in combinations(reps, 2))
    r = 5*s
    k = ceil(4*log(2*len(reps)))
    worst = F(0)
    for a, b in combinations(reps, 2):
        if len(a ^ b) > r:
            continue
        failure = F(0)
        for j in range(1, k+1):
            x = {w for w in reps if len(a ^ w) <= 2*j*r}
            y = {w for w in reps if len(b ^ w) <= 2*j*r}
            fail = F(len(x ^ y), len(x | y))
            small = sum(len(a ^ w) <= (2*j-1)*r for w in reps)
            large = sum(len(a ^ w) <= (2*j+1)*r for w in reps)
            assert fail <= 1-F(small, large)
            failure += fail
        worst = max(worst, failure/k)
    assert worst <= F(1, 4)
    marked = {v: set(v ^ center[v]) for v in points}
    for _ in range(k):
        rng.shuffle(reps)
        j = rng.randint(1, k)
        label = {a: next(w for w in reps if len(a ^ w) <= 2*j*r)
                 for a in reps}
        for v in points:
            marked[v].update(center[v] ^ label[center[v]])
    close = 0
    for v, w in combinations(points, 2):
        if len(v ^ w) <= s:
            assert v ^ w <= marked[v] | marked[w]
            close += 1
    assert close
    print('Profiles', len(points), 'representatives', len(reps),
          'nearby pairs', close, 'worst separation probability', worst)


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Use assertions')
    kernel()
    assignments()
    assert 7*F(5, 100) < F(1, 2)
    print('PASS')
